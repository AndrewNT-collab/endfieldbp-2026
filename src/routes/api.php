<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\ItemApiController;
use App\Http\Controllers\Api\BlueprintApiController;
use App\Http\Controllers\Api\AreaApiController;
use App\Http\Controllers\Api\MachineApiController;
use App\Http\Controllers\Api\MobileAuthController;
use App\Http\Controllers\Api\HomeContentApiController;
use App\Http\Controllers\Api\MapApiController;

Route::get('/items', [ItemApiController::class, 'index']);
Route::get('/items/{item}', [ItemApiController::class, 'show']);
Route::get('/blueprints', [BlueprintApiController::class, 'index']);
Route::get('/areas', [AreaApiController::class, 'index']);
Route::get('/machines', [MachineApiController::class, 'index']);
Route::get('/home-content', [HomeContentApiController::class, 'index']);
Route::get('/maps', [MapApiController::class, 'index']);

// Mobile Discord Authentication
Route::get('/auth/discord', [MobileAuthController::class, 'redirect']);
Route::get('/auth/discord/callback', [MobileAuthController::class, 'callback']);
Route::post('/auth/exchange', [MobileAuthController::class, 'exchange']);

Route::middleware('auth:sanctum')->group(function () {
    Route::get('/me', [MobileAuthController::class, 'me']);
    Route::put('/me', [MobileAuthController::class, 'updateProfile']);
    Route::post('/logout', [MobileAuthController::class, 'logout']);
});
