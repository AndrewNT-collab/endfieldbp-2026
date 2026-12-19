<?php

namespace App\Filament\Admin\Resources;

use App\Filament\Admin\Resources\MachineResource\Pages;
use App\Models\Machine;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Resources\Resource;
use Filament\Tables;
use Filament\Tables\Table;

class MachineResource extends Resource
{
    protected static ?string $model = Machine::class;
    protected static ?string $navigationIcon = 'heroicon-o-cog-6-tooth';
    protected static ?string $navigationGroup = 'Factory Database';
    protected static ?string $recordTitleAttribute = 'name';
    protected static ?int $navigationSort = 3;

    public static function getNavigationBadge(): ?string
    {
        return (string) static::getModel()::count();
    }

    public static function form(Form $form): Form
    {
        return $form->schema([
            Forms\Components\Section::make('Machine Information')->schema([
                Forms\Components\TextInput::make('name')->required()->maxLength(255),
                Forms\Components\FileUpload::make('image')->image()->imageEditor()
                    ->directory('machines')->disk('public'),
                Forms\Components\Textarea::make('description')->rows(3)->columnSpanFull(),
            ])->columns(2),
            Forms\Components\Section::make('Factory Specifications')->schema([
                Forms\Components\TextInput::make('tier')->numeric()->minValue(0),
                Forms\Components\TextInput::make('power')->numeric()->minValue(0),
                Forms\Components\TextInput::make('recipes_count')->label('Recipes Count')->numeric()->minValue(0),
                Forms\Components\KeyValue::make('footprint')
                    ->keyLabel('Dimension')->valueLabel('Value')
                    ->helperText('Edit footprint properties imported from Arenyze.'),
                Forms\Components\KeyValue::make('ports')
                    ->keyLabel('Port')->valueLabel('Configuration')
                    ->helperText('Edit machine port properties imported from Arenyze.'),
                Forms\Components\TextInput::make('slug')->maxLength(255),
                Forms\Components\TextInput::make('external_id')->label('Arenyze ID')
                    ->disabled()->dehydrated(false),
            ])->columns(2),
        ]);
    }

    public static function table(Table $table): Table
    {
        return $table->columns([
            Tables\Columns\TextColumn::make('id')->sortable(),
            Tables\Columns\ImageColumn::make('image')->square()->checkFileExistence(false),
            Tables\Columns\TextColumn::make('name')->searchable()->sortable(),
            Tables\Columns\TextColumn::make('tier')->sortable(),
            Tables\Columns\TextColumn::make('power')->sortable(),
            Tables\Columns\TextColumn::make('recipes_count')->label('Recipes')->sortable(),
            Tables\Columns\TextColumn::make('created_at')->dateTime()->sortable(),
        ])->actions([
            Tables\Actions\EditAction::make(),
            Tables\Actions\DeleteAction::make(),
        ])->emptyStateActions([
            Tables\Actions\CreateAction::make(),
        ]);
    }

    public static function getPages(): array
    {
        return [
            'index' => Pages\ListMachines::route('/'),
            'create' => Pages\CreateMachine::route('/create'),
            'edit' => Pages\EditMachine::route('/{record}/edit'),
        ];
    }
}
