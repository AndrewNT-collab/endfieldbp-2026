<?php

use Illuminate\Support\Facades\Route;
use Livewire\Livewire;
use App\Http\Controllers\WebItemController;
use App\Http\Controllers\WebBlueprintController;
use App\Http\Controllers\WebAreaController;
use App\Http\Controllers\ProfileController;
use App\Http\Controllers\WebTrackerController;
use App\Http\Controllers\DiscordAuthController;
use Illuminate\Support\Facades\Auth;

Route::post('/logout', function () {
    Auth::logout();

    request()->session()->invalidate();
    request()->session()->regenerateToken();

    return redirect('/');
})->name('logout');

Route::get('/tracker', [WebTrackerController::class, 'index'])
    ->name('tracker.index');

Route::get('/', function () {
    $areas = \App\Models\Area::with([
        'blueprints.resultItem',
        'blueprints.machines',
    ])->withCount('blueprints')->get();
    return view('dashboard', compact('areas'));
})->name('dashboard');

Route::get('/session-cookie-test', function () {
    return response()->json([
        'session_id' => session()->getId(),
        'session_driver' => config('session.driver'),
        'session_started' => session()->isStarted(),
    ]);
});

Route::get('/items', [WebItemController::class, 'index'])->name('items.index');

Route::get('/items/{item}', [WebItemController::class, 'show'])->name('items.show');

Route::get('/blueprints', [WebBlueprintController::class, 'index'])->name('blueprints.index');

Route::get('/blueprints/{blueprint}', [WebBlueprintController::class, 'show'])
    ->name('blueprints.show');

Route::get('/areas/{area:slug}', [WebAreaController::class, 'show'])
    ->name('areas.show');

Route::get('/areas/{area:slug}/blueprints/create', [WebBlueprintController::class, 'create'])
    ->name('blueprints.create');

Route::post('/areas/{area:slug}/blueprints', [WebBlueprintController::class, 'store'])
    ->name('blueprints.store');

Route::get('/map', function () {
    return view('map');
})->name('map');

Route::get('/map/valley-iv', function () {
    return view('maps.valley-iv');
})->name('maps.valley-iv');

Route::get('/map/wuling', function () {
    return view('maps.wuling');
})->name('maps.wuling');

Route::get('/profile', [ProfileController::class, 'edit'])
    ->name('profile.edit');

Route::post('/profile', [ProfileController::class, 'update'])
    ->name('profile.update');

Route::get('/auth/discord', [DiscordAuthController::class, 'redirect'])
    ->name('discord.login');

Route::get('/auth/discord/callback', [DiscordAuthController::class, 'callback']);
Route::get('/auth/discord/mobile', [DiscordAuthController::class, 'mobileRedirect']);
Route::get('/auth/discord/mobile/callback', [DiscordAuthController::class, 'mobileCallback']);

Livewire::setUpdateRoute(function ($handle) {
    return Route::post(config('app.asset_prefix') . '/livewire/update', $handle);
});

Livewire::setScriptRoute(function ($handle) {
    return Route::get(config('app.asset_prefix') . '/livewire/livewire.js', $handle);
});