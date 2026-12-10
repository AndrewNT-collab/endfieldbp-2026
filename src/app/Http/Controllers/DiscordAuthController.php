<?php

namespace App\Http\Controllers;

use App\Models\User;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Str;
use Laravel\Socialite\Facades\Socialite;
use Spatie\Permission\Models\Role;

class DiscordAuthController extends Controller
{
    public function redirect()
    {
        return Socialite::driver('discord')->stateless()->redirect();
    }

    public function callback()
    {
        $discord = Socialite::driver('discord')->stateless()->user();

        $user = User::updateOrCreate(
            [
                'discord_id' => $discord->getId(),
            ],
            [
                'discord_username' => $discord->getNickname() ?: $discord->getName(),
                'display_name'      => $discord->getNickname() ?: $discord->getName(),
                'name'              => $discord->getName(),
                'email'             => $discord->getEmail() ?? $discord->getId() . '@discord.local',
                'password'          => bcrypt(Str::random(32)),
                'discord_avatar'    => $discord->getAvatar(),
            ]
        );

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

        if ((string) $user->discord_id === env('SUPER_ADMIN_DISCORD_ID')) {
            $user->syncRoles('super_admin');
        } else {
            $user->syncRoles('user');
        }

        Auth::login($user, true);

        session()->regenerate();

        return redirect()->route('profile.edit');
    }

    /**
     * Start OAuth for the mobile app. Uses a dedicated callback URI so the
     * existing website OAuth redirect remains untouched.
     */
    public function mobileRedirect()
    {
        $provider = Socialite::buildProvider(DiscordProvider::class, [
            'client_id' => config('services.discord.client_id'),
            'client_secret' => config('services.discord.client_secret'),
            'redirect' => config('services.discord.mobile_redirect'),
        ]);

        return $provider->stateless()->redirect();
    }

    public function mobileCallback()
    {
        $provider = Socialite::buildProvider(DiscordProvider::class, [
            'client_id' => config('services.discord.client_id'),
            'client_secret' => config('services.discord.client_secret'),
            'redirect' => config('services.discord.mobile_redirect'),
        ]);
        $discord = $provider->stateless()->user();

        $user = User::updateOrCreate(
            ['discord_id' => $discord->getId()],
            [
                'discord_username' => $discord->getNickname() ?: $discord->getName(),
                'display_name' => $discord->getNickname() ?: $discord->getName(),
                'name' => $discord->getName(),
                'email' => $discord->getEmail() ?? $discord->getId() . '@discord.local',
                'password' => bcrypt(Str::random(32)),
                'discord_avatar' => $discord->getAvatar(),
            ]
        );

        if (empty($user->uid)) {
            $user->uid = 'EF-' . random_int(10000000, 99999999);
            $user->save();
        }

        Role::firstOrCreate(['name' => 'user', 'guard_name' => 'web']);
        Role::firstOrCreate(['name' => 'super_admin', 'guard_name' => 'web']);
        $user->syncRoles((string) $user->discord_id === (string) config('services.discord.super_admin_id')
            ? 'super_admin' : 'user');

        $code = Str::random(64);
        Cache::put('mobile_oauth:' . hash('sha256', $code), $user->id, now()->addMinutes(2));

        return redirect()->away('efbs://auth/callback?code=' . urlencode($code));
    }

    public function exchange(Request $request)
    {
        $request->validate(['code' => ['required', 'string', 'max:128']]);
        $key = 'mobile_oauth:' . hash('sha256', $request->string('code')->toString());
        $userId = Cache::pull($key);

        if (!$userId || !$user = User::find($userId)) {
            return response()->json(['message' => 'Kode login tidak valid atau kedaluwarsa.'], 422);
        }

        return response()->json([
            'token' => $user->createToken('efbs-mobile')->plainTextToken,
            'user' => $this->mobileUserData($user),
        ]);
    }

    public function mobileMe(Request $request)
    {
        return response()->json(['user' => $this->mobileUserData($request->user())]);
    }

    public function mobileLogout(Request $request)
    {
        $request->user()->currentAccessToken()?->delete();
        return response()->json(['message' => 'Logged out.']);
    }

    private function mobileUserData(User $user): array
    {
        return [
            'uid' => $user->uid,
            'name' => $user->name,
            'display_name' => $user->display_name ?: $user->discord_username ?: $user->name,
            'discord_username' => $user->discord_username,
            'avatar_url' => $user->avatar_url ?: $user->discord_avatar,
            'discord_avatar' => $user->discord_avatar,
            'role' => $user->hasRole('super_admin') ? 'super_admin' : 'user',
        ];
    }

}
