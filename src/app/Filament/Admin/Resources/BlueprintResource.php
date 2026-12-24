<?php

namespace App\\Filament\\Admin\\Resources;

use App\\Filament\\Admin\\Resources\\BlueprintResource\\Pages;
use App\\Models\\Blueprint;\nuse App\\Models\\BlueprintNode;\nuse App\\Models\\BlueprintNode;
use App\\Models\\BlueprintNode;
use Filament\\Forms;
use Filament\\Forms\\Form;
use Filament\\Resources\\Resource;
use Filament\\Tables;
use Filament\\Tables\\Table;

class BlueprintResource extends Resource
{
    protected static ?string $model = Blueprint::class;
    protected static ?string $navigationIcon = 'heroicon-o-document-text';
    protected static ?string $navigationGroup = 'Factory Database';
    protected static ?string $recordTitleAttribute = 'name';
    protected static ?int $navigationSort = 4;

    public static function getNavigationBadge(): ?string
    {
        return static::getModel()::count();
    }

    public static function form(Form $form): Form
    {
        return $form->schema([
            Forms\\Components\\TextInput::make('name')->required()->maxLength(255),
            Forms\\Components\\Select::make('area_id')->relationship('area', 'name')->searchable()->preload()->label('Area'),
            Forms\\Components\\Select::make('result_item_id')->relationship('resultItem', 'name')->searchable()->preload()->label('Result Item'),
            Forms\\Components\\Select::make('machines')->relationship('machines', 'name')->multiple()->searchable()->preload()->label('Machines'),
            Forms\\Components\\TextInput::make('craft_time')->numeric()->label('Craft Time'),
            Forms\\Components\\FileUpload::make('image')->image()->imageEditor()->directory('blueprints'),
            Forms\\Components\\Textarea::make('notes')->rows(4)->columnSpanFull(),
            Forms\\Components\\Repeater::make('materials')->relationship()->schema([
                Forms\\Components\\Select::make('item_id')->relationship('item', 'name')->searchable()->preload()->required()->label('Material Item'),
                Forms\\Components\\TextInput::make('amount')->numeric()->required()->minValue(1)->label('Amount'),
            ])->columns(2)->defaultItems(1)->addActionLabel('Add Material')->columnSpanFull(),

            Forms\\Components\\Section::make('Blueprint Tree Nodes')
                ->description('Add product and machine nodes. Positions are saved so the mobile tree keeps the same layout. X/Y are canvas coordinates.')
                ->schema([
                    Forms\\Components\\Repeater::make('nodes')->relationship()->orderColumn('sort_order')
                        ->schema([
                            Forms\\Components\\Select::make('type')->options(['item' => 'Item / Material', 'machine' => 'Machine'])->required()->live(),
                            Forms\\Components\\TextInput::make('label')->required()->maxLength(255),
                            Forms\\Components\\Select::make('item_id')->relationship('item', 'name')->searchable()->preload()->visible(fn (Forms\\Get $get) => $get('type') === 'item'),
                            Forms\\Components\\Select::make('machine_id')->relationship('machine', 'name')->searchable()->preload()->visible(fn (Forms\\Get $get) => $get('type') === 'machine'),
                            Forms\\Components\\TextInput::make('amount')->numeric()->minValue(1)->default(1)->required(),
                            Forms\\Components\\TextInput::make('position_x')->numeric()->default(0)->required(),
                            Forms\\Components\\TextInput::make('position_y')->numeric()->default(0)->required(),
                        ])->columns(3)->defaultItems(0)->addActionLabel('Add Tree Node')->columnSpanFull(),
                ])->columnSpanFull(),

            Forms\\Components\\Section::make('Blueprint Tree Connections')
                ->description('Connect saved nodes to describe the production flow. Save the blueprint and its nodes first, then add connections.')
                ->schema([
                    Forms\\Components\\Repeater::make('edges')->relationship()
                        ->schema([
                            Forms\\Components\\Select::make('source_node_id')->label('From Node')
                                ->options(fn (?Blueprint $record) => $record ? BlueprintNode::where('blueprint_id', $record->id)->orderBy('sort_order')->pluck('label', 'id')->all() : [])
                                ->searchable()->required(),
                            Forms\\Components\\Select::make('target_node_id')->label('To Node')
                                ->options(fn (?Blueprint $record) => $record ? BlueprintNode::where('blueprint_id', $record->id)->orderBy('sort_order')->pluck('label', 'id')->all() : [])
                                ->searchable()->required(),
                        ])->columns(2)->defaultItems(0)->addActionLabel('Add Connection')->columnSpanFull(),
                ])->columnSpanFull(),

        ]);
    }

    public static function table(Table $table): Table
    {
        return $table->columns([
            Tables\\Columns\\TextColumn::make('id')->sortable(),
            Tables\\Columns\\TextColumn::make('name')->searchable()->sortable(),
            Tables\\Columns\\TextColumn::make('area.name')->label('Area')->searchable(),
            Tables\\Columns\\TextColumn::make('resultItem.name')->label('Result Item')->searchable(),
            Tables\\Columns\\TextColumn::make('machines.name')->label('Machines')->searchable()->badge(),
            Tables\\Columns\\TextColumn::make('craft_time')->label('Time')->sortable(),
            Tables\\Columns\\ImageColumn::make('image'),
            Tables\\Columns\\TextColumn::make('created_at')->dateTime()->sortable(),
        ])->actions([
            Tables\\Actions\\EditAction::make(),
            Tables\\Actions\\DeleteAction::make(),
        ])->emptyStateActions([Tables\\Actions\\CreateAction::make()]);
    }

    public static function getPages(): array
    {
        return [
            'index' => Pages\\ListBlueprints::route('/'),
            'create' => Pages\\CreateBlueprint::route('/create'),
            'edit' => Pages\\EditBlueprint::route('/{record}/edit'),
        ];
    }
}
