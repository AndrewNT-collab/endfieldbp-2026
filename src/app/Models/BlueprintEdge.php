<?php

namespace App\\Models;

use Illuminate\\Database\\Eloquent\\Model;

class BlueprintEdge extends Model
{
    protected $fillable = [
        'blueprint_id',
        'owner_item_id',
        'source_node_id',
        'target_node_id',
    ];

    public function blueprint() { return $this->belongsTo(Blueprint::class); }
    public function ownerItem() { return $this->belongsTo(Item::class, 'owner_item_id'); }
    public function source() { return $this->belongsTo(BlueprintNode::class, 'source_node_id'); }
    public function target() { return $this->belongsTo(BlueprintNode::class, 'target_node_id'); }
}
