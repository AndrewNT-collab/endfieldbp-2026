<?php

namespace App\Filament\Admin\Resources\MapResource\Pages;

use App\Filament\Admin\Resources\MapResource;
use Filament\Resources\Pages\ListRecords;

class ListMaps extends ListRecords
{
    protected static string $resource = MapResource::class;

    protected function getHeaderActions(): array
    {
        return [];
    }
}
