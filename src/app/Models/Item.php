<?php

namespace App\\Models;

use Illuminate\\Database\\Eloquent\\Factories\\HasFactory;
use Illuminate\\Database\\Eloquent\\Model;

class Item extends Model
{
    use HasFactory;

    protected $fillable = [
        'name',
        'image',
        'description',
        'category',
        'source',
        'location',
        'external_id',
        'slug',
        'external_category',
        'rarity',
        'external_url',
    ];

    public function producedBy()
    {
        return $this->hasOne(Blueprint::class, 'result_item_id');
    }

    public function treeNodes()
    {
        return $this->hasMany(BlueprintNode::class, 'owner_item_id')->orderBy('sort_order');
    }

    public function treeEdges()
    {
        return $this->hasMany(BlueprintEdge::class, 'owner_item_id');
    }
}
