<?php

namespace App\\Http\\Controllers\\Api;

use App\\Http\\Controllers\\Controller;
use App\\Models\\Item;

class ItemApiController extends Controller
{
    private function relations(): array
    {
        return [
            'producedBy.materials.item',
            'producedBy.machines',
            'producedBy.nodes.item',
            'producedBy.nodes.machine',
            'producedBy.edges',
            'treeNodes.item',
            'treeNodes.machine',
            'treeEdges',
        ];
    }

    public function index()
    {
        return response()->json(Item::with($this->relations())->get());
    }

    public function show(Item $item)
    {
        return response()->json($item->load($this->relations()));
    }
}
