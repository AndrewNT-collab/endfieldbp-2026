<?php

namespace App\\Filament\\Admin\\Resources;

use App\\Filament\\Admin\\Resources\\MapResource\\Pages;
use App\\Models\\GameMap;
use Filament\\Forms;
use Filament\\Forms\\Form;
use Filament\\Forms\\Set;
use Filament\\Resources\\Resource;
use Filament\\Tables;
use Filament\\Tables\\Table;
use Illuminate\\Support\\Str;

class MapResource extends Resource
{
    protected static ?string $model = GameMap::class;
    protected static ?string $navigationIcon = 'heroicon-o-map';
    protected static ?string $navigationGroup = 'Mobile Content';
    protected static ?string $navigationLabel = 'Maps';
    protected static ?int $navigationSort = 2;
    protected static ?string $recordTitleAttribute = 'name';

    public static function getNavigationBadge(): ?string
    {
        return (string) static::getModel()::count();
    }

    public static function form(Form $form): Form
    {
        return $form->schema([
            Forms\\Components\\Section::make('Map Details')->schema([
                Forms\\Components\\TextInput::make('name')
                    ->label('Map Name')
                    ->placeholder('e.g. Wuling')
                    ->required()
                    ->maxLength(255)
                    ->live(onBlur: true)
                    ->afterStateUpdated(function (Set $set, ?string $state): void {
                        $set('slug', Str::slug($state ?? ''));
                        $set('region', trim($state ?? ''));
                    }),
                Forms\\Components\\FileUpload::make('image')
                    ->label('Map Image')
                    ->image()
                    ->imageEditor()
                    ->disk('public')
                    ->directory('maps')
                    ->imagePreviewHeight('220')
                    ->columnSpanFull(),
                Forms\\Components\\Textarea::make('description')
                    ->label('Description / Subtitle')
                    ->placeholder('e.g. Wuling Exploration Map')
                    ->rows(3)
                    ->columnSpanFull(),
                Forms\\Components\\Hidden::make('slug')
                    ->dehydrated()
                    ->required(),
                Forms\\Components\\Hidden::make('region')
                    ->dehydrated()
                    ->required(),
                Forms\\Components\\Hidden::make('sort_order')->default(3)->required(),
                Forms\\Components\\Hidden::make('is_active')->default(true)->required(),
            ])->columns(2),
        ]);
    }

    public static function table(Table $table): Table
    {
        return $table->defaultSort('sort_order')->columns([
            Tables\\Columns\\ImageColumn::make('image')->square(),
            Tables\\Columns\\TextColumn::make('name')->searchable()->sortable(),
            Tables\\Columns\\TextColumn::make('description')->label('Description')->limit(45),
            Tables\\Columns\\IconColumn::make('is_active')->boolean(),
        ])->actions([
            Tables\\Actions\\EditAction::make(),
            Tables\\Actions\\DeleteAction::make(),
        ])->emptyStateActions([
            Tables\\Actions\\CreateAction::make(),
        ]);
    }

    public static function getPages(): array
    {
        return [
            'index' => Pages\\ListMaps::route('/'),
            'create' => Pages\\CreateMap::route('/create'),
            'edit' => Pages\\EditMap::route('/{record}/edit'),
        ];
    }
}
