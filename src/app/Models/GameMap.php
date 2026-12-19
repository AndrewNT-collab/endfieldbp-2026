<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class GameMap extends Model
{
    protected $table = 'game_maps';

    protected $fillable = [
        'name', 'slug', 'region', 'description', 'image',
        'sort_order', 'is_active',
    ];

    protected function casts(): array
    {
        return [
            'sort_order' => 'integer',
            'is_active' => 'boolean',
        ];
    }
}
