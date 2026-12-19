<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\HomeContent;

class HomeContentApiController extends Controller
{
    public function index()
    {
        return response()->json(
            HomeContent::query()
                ->where('is_active', true)
                ->orderBy('sort_order')
                ->orderBy('id')
                ->get()
        );
    }
}
