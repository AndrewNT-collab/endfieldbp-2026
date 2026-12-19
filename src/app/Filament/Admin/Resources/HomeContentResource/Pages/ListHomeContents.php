<?php

namespace App\Filament\Admin\Resources\HomeContentResource\Pages;

use App\Filament\Admin\Resources\HomeContentResource;
use Filament\Actions;
use Filament\Resources\Pages\ListRecords;

class ListHomeContents extends ListRecords
{
    protected static string $resource = HomeContentResource::class;

    protected function getHeaderActions(): array
    {
        return [Actions\CreateAction::make()];
    }
}
