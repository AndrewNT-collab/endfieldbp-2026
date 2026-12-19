<?php

namespace App\Filament\Admin\Resources\HomeContentResource\Pages;

use App\Filament\Admin\Resources\HomeContentResource;
use Filament\Actions;
use Filament\Resources\Pages\EditRecord;

class EditHomeContent extends EditRecord
{
    protected static string $resource = HomeContentResource::class;

    protected function getHeaderActions(): array
    {
        return [Actions\DeleteAction::make()];
    }
}
