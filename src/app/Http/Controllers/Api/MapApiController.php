<?php

namespace App\\Http\\Controllers\\Api;

use App\\Http\\Controllers\\Controller;
use App\\Models\\GameMap;

class MapApiController extends Controller
{
    public function index()
    {
        $maps = GameMap::query()
            ->where('is_active', true)
            ->orderBy('sort_order')
            ->orderBy('id')
            ->get()
            ->map(fn (GameMap $map) => [
                'id' => $map->id,
                'name' => $map->name,
                'slug' => $map->slug,
                'region' => $map->region,
                'description' => $map->description,
                // Keep this relative so clients resolve it against the API host
                // in local development and production environments.
                'image' => $map->image,
                'image_url' => $map->image ? '/storage/' . ltrim($map->image, '/') : null,
                'sort_order' => $map->sort_order,
            ]);

        return response()->json($maps);
    }
}
