<?php

namespace App\Filament\Admin\Resources;

use App\Filament\Admin\Resources\ItemResource\Pages;
use App\Models\BlueprintNode;
use App\Models\Item;
use Illuminate\Support\HtmlString;
use Illuminate\Support\Facades\Storage;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Resources\Resource;
use Filament\Tables;
use Filament\Tables\Table;

class ItemResource extends Resource
{
    protected static ?string $model = Item::class;
    protected static ?string $navigationIcon = 'heroicon-o-cube';
    protected static ?string $navigationGroup = 'Factory Database';
    protected static ?string $recordTitleAttribute = 'name';
    protected static ?int $navigationSort = 2;

    public static function getNavigationBadge(): ?string
    {
        return (string) static::getModel()::count();
    }

    public static function form(Form $form): Form
    {
        return $form->schema([
            Forms\Components\Section::make('Item Information')->schema([
                Forms\Components\TextInput::make('name')->required()->maxLength(255),
                Forms\Components\FileUpload::make('image')
                    ->label('Item Image')->image()->imageEditor()
                    ->directory('items')->disk('public')
                    ->helperText('Upload an image or keep the existing imported image URL.'),
                Forms\Components\TextInput::make('category')->maxLength(255),
                Forms\Components\TextInput::make('source')->maxLength(255),
                Forms\Components\TextInput::make('location')->maxLength(255),
                Forms\Components\TextInput::make('rarity')->numeric()->minValue(0),
                Forms\Components\TextInput::make('slug')->maxLength(255),
                Forms\Components\TextInput::make('external_category')
                    ->label('Arenyze Category')->maxLength(255)->disabled()->dehydrated(false),
                Forms\Components\TextInput::make('external_id')
                    ->label('Arenyze ID')->disabled()->dehydrated(false),
                Forms\Components\TextInput::make('external_url')
                    ->label('Arenyze URL')->maxLength(2048)->disabled()->dehydrated(false),
                Forms\Components\Textarea::make('description')->rows(4)->columnSpanFull(),
            ])->columns(2),

            Forms\Components\Section::make('Blueprint Tree Nodes')
                ->description('Add existing items and materials from the catalog. Each selected item is displayed with its catalog image; machines are not crafting nodes.')
                ->schema([
                    Forms\Components\Repeater::make('treeNodes')
                        ->relationship()
                        ->orderColumn('sort_order')
                        ->schema([
                            Forms\Components\Select::make('type')
                                ->options(['item' => 'Item / Material'])
                                ->required()
                                ->live(),
                            Forms\Components\Hidden::make('label')->required(),
                            Forms\Components\Select::make('item_id')
                                ->label('Select Item / Material')
                                ->relationship('item', 'name')
                                ->getOptionLabelFromRecordUsing(fn (Item $record) => new HtmlString(
                                    '<div style="display:flex;align-items:center;gap:10px;">'
                                    . ($record->image
                                        ? '<img src="' . e(str_starts_with($record->image, 'http')
                                            ? $record->image
                                            : Storage::disk('public')->url($record->image)) . '" style="width:36px;height:36px;object-fit:contain;border-radius:6px;">'
                                        : '<div style="width:36px;height:36px;border-radius:6px;background:#27272a;"></div>')
                                    . '<span>' . e($record->name) . '</span></div>'
                                ))
                                ->allowHtml()
                                ->searchable(['name'])
                                ->optionsLimit(50)
                                ->required()
                                ->live()
                                ->afterStateUpdated(function ($state, Forms\Set $set): void {
                                    $set('label', $state ? (Item::find($state)?->name ?? '') : '');
                                }),
                            Forms\Components\TextInput::make('amount')
                                ->numeric()->minValue(1)->default(1)->required(),
                            Forms\Components\TextInput::make('position_x')
                                ->numeric()->default(0)->required(),
                            Forms\Components\TextInput::make('position_y')
                                ->numeric()->default(0)->required(),
                        ])
                        ->columns(3)
                        ->defaultItems(0)
                        ->addActionLabel('Add Tree Node')
                        ->columnSpanFull(),
                ])
                ->columnSpanFull(),

            Forms\Components\Section::make('Blueprint Tree Connections')
                ->description('Save the item and its nodes first. Then edit it again to connect the saved nodes.')
                ->schema([
                    Forms\Components\Repeater::make('treeEdges')
                        ->relationship()
                        ->schema([
                            Forms\Components\Select::make('source_node_id')
                                ->label('From Node')
                                ->options(fn ($livewire) => BlueprintNode::where(
                                    'owner_item_id',
                                    $livewire->record->getKey()
                                )
                                    ->orderBy('sort_order')
                                    ->pluck('label', 'id')
                                    ->all())
                                ->searchable()
                                ->required(),
                            Forms\Components\Select::make('target_node_id')
                                ->label('To Node')
                                ->options(fn ($livewire) => BlueprintNode::where(
                                    'owner_item_id',
                                    $livewire->record->getKey()
                                )
                                    ->orderBy('sort_order')
                                    ->pluck('label', 'id')
                                    ->all())
                                ->searchable()
                                ->required(),
                        ])
                        ->columns(2)
                        ->defaultItems(0)
                        ->addActionLabel('Add Connection')
                        ->columnSpanFull(),
                ])
                ->columnSpanFull(),
        ]);
    }

    public static function table(Table $table): Table
    {
        return $table->columns([
            Tables\Columns\TextColumn::make('id')->sortable(),
            Tables\Columns\ImageColumn::make('image')->label('Image')->square()->checkFileExistence(false)
                ->getStateUsing(fn (Item $record) => $record->image),
            Tables\Columns\TextColumn::make('name')->searchable()->sortable(),
            Tables\Columns\TextColumn::make('category')->searchable(),
            Tables\Columns\TextColumn::make('rarity')->sortable(),
            Tables\Columns\TextColumn::make('source')->searchable()->toggleable(),
            Tables\Columns\TextColumn::make('location')->searchable()->toggleable(),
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
            'index' => Pages\ListItems::route('/'),
            'create' => Pages\CreateItem::route('/create'),
            'edit' => Pages\EditItem::route('/{record}/edit'),
        ];
    }
}
