<?php

namespace App\\Models;

use Illuminate\\Database\\Eloquent\\Model;

class BlueprintNode extends Model
{
    protected $fillable = [
        'blueprint_id',
        'owner_item_id',
        'item_id',
        'machine_id',
        'type',
        'label',
        'amount',
        'position_x',
        'position_y',
        'sort_order',
    ];

    public function blueprint() { return $this->belongsTo(Blueprint::class); }
    public function ownerItem() { return $this->belongsTo(Item::class, 'owner_item_id'); }
    public function item() { return $this->belongsTo(Item::class); }
    public function machine() { return $this->belongsTo(Machine::class); }
    public function outgoingEdges() { return $this->hasMany(BlueprintEdge::class, 'source_node_id'); }
    public function incomingEdges() { return $this->hasMany(BlueprintEdge::class, 'target_node_id'); }
}
