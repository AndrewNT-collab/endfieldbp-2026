<?php

namespace App\\Http\\Controllers\\Api;

use App\\Http\\Controllers\\Controller;
use App\\Models\\GameMap;
use Illuminate\\Support\\Facades\\Storage;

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
                'image' => $map->image,
                'image_url' => $map->image ? Storage::disk('public')->url($map->image) : null,
                'sort_order' => $map->sort_order,
            ]);

        return response()->json($maps);
    }
}
