<?php

namespace App\\Models;

use Illuminate\\Database\\Eloquent\\Factories\\HasFactory;
use Illuminate\\Database\\Eloquent\\Model;

class Blueprint extends Model
{
    use HasFactory;

    protected $fillable = ['area_id', 'name', 'image', 'notes', 'result_item_id', 'craft_time'];

    public function area() { return $this->belongsTo(Area::class); }
    public function resultItem() { return $this->belongsTo(Item::class, 'result_item_id'); }
    public function machines() { return $this->belongsToMany(Machine::class, 'blueprint_machine'); }
    public function materials() { return $this->hasMany(BlueprintMaterial::class); }
    public function nodes() { return $this->hasMany(BlueprintNode::class)->orderBy('sort_order'); }
    public function edges() { return $this->hasMany(BlueprintEdge::class); }
}
