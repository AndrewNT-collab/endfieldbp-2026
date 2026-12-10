<?php
namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Machine extends Model
{
    use HasFactory;

    protected $fillable = [
        'name',
        'description',
        'external_id',
        'slug',
        'tier',
        'power',
        'footprint',
        'ports',
        'recipes_count',
        'image',
    ];

    protected function casts(): array
    {
        return [
            'footprint' => 'array',
            'ports' => 'array',
        ];
    }

    public function blueprints()
    {
        return $this->belongsToMany(
            Blueprint::class,
            'blueprint_machine'
        );
    }
}
