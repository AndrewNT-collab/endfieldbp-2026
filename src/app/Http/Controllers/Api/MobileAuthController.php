<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Str;
use Laravel\Socialite\Facades\Socialite;
use Spatie\Permission\Models\Role;

class MobileAuthController extends Controller
{
    /**
     * Build Discord provider with the dedicated mobile callback URL.
     */
    private function discordProvider()
    {
        return Socialite::buildProvider(
            \SocialiteProviders\Discord\Provider::class,
            [
                'client_id' => config('services.discord.client_id'),
                'client_secret' => config('services.discord.client_secret'),
                'redirect' => config('services.discord.mobile_redirect'),
            ]
        );
    }

    /**
     * Redirect user to Discord OAuth.
     */
    public function redirect()
    {
        return $this->discordProvider()
            ->stateless()
            ->redirect();
    }

    /**
     * Handle Discord OAuth callback and issue a temporary mobile login code.
     */
    public function callback()
    {
        $discord = $this->discordProvider()
            ->stateless()
            ->user();

        $user = User::updateOrCreate(
            [
                'discord_id' => $discord->getId(),
            ],
            [
                'discord_username' => $discord->getNickname() ?: $discord->getName(),
                'name' => $discord->getName(),
                'email' => $discord->getEmail() ?? $discord->getId() . '@discord.local',
                'password' => bcrypt(Str::random(32)),
                'discord_avatar' => $discord->getAvatar(),
            ]
        );

        if (empty($user->display_name)) {
            $user->display_name = $discord->getNickname() ?: $discord->getName() ?: 'Operator';
            $user->save();
        }

        if (empty($user->uid)) {
            $user->uid = 'EF-' . random_int(10000000, 99999999);
            $user->save();
        }

        Role::firstOrCreate([
            'name' => 'user',
            'guard_name' => 'web',
        ]);

        Role::firstOrCreate([
            'name' => 'super_admin',
            'guard_name' => 'web',
        ]);

        if (
            (string) $user->discord_id ===
            (string) config('services.discord.super_admin_id')
        ) {
            $user->syncRoles('super_admin');
        } else {
            $user->syncRoles('user');
        }

        $code = Str::random(64);

        Cache::put(
            'mobile_login:' . hash('sha256', $code),
            $user->id,
            now()->addMinutes(2)
        );

        return redirect()->away(
            'efbs://auth?code=' . urlencode($code)
        );
    }

    /**
     * Exchange temporary login code for a Sanctum API token.
     */
    public function exchange(Request $request)
    {
        $validated = $request->validate([
            'code' => ['required', 'string', 'size:64'],
        ]);

        $key = 'mobile_login:' . hash('sha256', $validated['code']);

        $userId = Cache::pull($key);

        if (!$userId) {
            return response()->json([
                'message' => 'Login code invalid or expired.',
            ], 401);
        }

        $user = User::find($userId);

        if (!$user) {
            return response()->json([
                'message' => 'User not found.',
            ], 404);
        }

        $token = $user->createToken('efbs-mobile')->plainTextToken;

        return response()->json([
            'token' => $token,
            'user' => $this->userData($user),
        ]);
    }

    /**
     * Return authenticated user data.
     */
    public function me(Request $request)
    {
        return response()->json([
            'user' => $this->userData($request->user()),
        ]);
    }

    /**
     * Update authenticated user's profile.
     */
    public function updateProfile(Request $request)
    {
        $validated = $request->validate([
            'display_name' => ['sometimes', 'string', 'min:2', 'max:50'],
            'avatar' => ['sometimes', 'nullable', 'image', 'mimes:jpg,jpeg,png,webp', 'max:5120'],
            'remove_avatar' => ['sometimes', 'boolean'],
            'server' => ['sometimes', 'nullable', 'string', 'max:50'],
            'bio' => ['sometimes', 'nullable', 'string', 'max:500'],
        ]);

        $user = $request->user();

        if (array_key_exists('display_name', $validated)) {
            $user->display_name = $validated['display_name'];
        }
        if (array_key_exists('server', $validated)) {
            $user->server = $validated['server'];
        }
        if (array_key_exists('bio', $validated)) {
            $user->bio = $validated['bio'];
        }

        if ($request->boolean('remove_avatar')) {
            if ($user->avatar_url) {
                Storage::disk('public')->delete($user->avatar_url);
            }
            $user->avatar_url = null;
        } elseif ($request->hasFile('avatar')) {
            if ($user->avatar_url) {
                Storage::disk('public')->delete($user->avatar_url);
            }
            $user->avatar_url = $request->file('avatar')->store('avatars', 'public');
        }

        $user->save();

        return response()->json([
            'user' => $this->userData($user),
        ]);
    }

    /**
     * Revoke current mobile access token.
     */
    public function logout(Request $request)
    {
        $request->user()->currentAccessToken()?->delete();

        return response()->json([
            'message' => 'Logged out successfully.',
        ]);
    }

    /**
     * Format user data for the mobile application.
     */
    private function userData(User $user): array
    {
        return [
            'id' => $user->id,
            'uid' => $user->uid,
            'name' => $user->name,
            'display_name' => $user->display_name,
            'discord_id' => $user->discord_id,
            'discord_username' => $user->discord_username,
            'avatar_url' => $user->avatar_url ? Storage::disk('public')->url($user->avatar_url) : $user->discord_avatar,
            'custom_avatar' => (bool) $user->avatar_url,
            'server' => $user->server,
            'bio' => $user->bio,
            'role' => $user->getRoleNames()->first() ?? 'user',
        ];
    }
}
