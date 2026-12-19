<?php

namespace App\Filament\Admin\Resources;

use App\Filament\Admin\Resources\HomeContentResource\Pages;
use App\Models\HomeContent;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Resources\Resource;
use Filament\Tables;
use Filament\Tables\Table;

class HomeContentResource extends Resource
{
    protected static ?string $model = HomeContent::class;
    protected static ?string $navigationIcon = 'heroicon-o-home';
    protected static ?string $navigationGroup = 'Mobile Content';
    protected static ?string $navigationLabel = 'Home Content';
    protected static ?int $navigationSort = 1;
    protected static ?string $recordTitleAttribute = 'title';

    public static function getNavigationBadge(): ?string
    {
        return (string) static::getModel()::count();
    }

    public static function form(Form $form): Form
    {
        return $form->schema([
            Forms\Components\Section::make('Content')->schema([
                Forms\Components\TextInput::make('title')->required()->maxLength(255),
                Forms\Components\TextInput::make('subtitle')->maxLength(255),
                Forms\Components\Select::make('content_type')
                    ->options([
                        'announcement' => 'Announcement',
                        'banner' => 'Banner',
                        'feature' => 'Feature',
                        'link' => 'Link',
                    ])->required()->default('announcement'),
                Forms\Components\TextInput::make('target')
                    ->label('Action Target / URL')->maxLength(2048),
                Forms\Components\FileUpload::make('image')
                    ->image()->imageEditor()->disk('public')->directory('home')
                    ->columnSpanFull(),
                Forms\Components\Textarea::make('body')->rows(5)->columnSpanFull(),
            ])->columns(2),
            Forms\Components\Section::make('Publishing')->schema([
                Forms\Components\TextInput::make('sort_order')->numeric()->default(0)->required(),
                Forms\Components\Toggle::make('is_active')->default(true),
            ])->columns(2),
        ]);
    }

    public static function table(Table $table): Table
    {
        return $table->defaultSort('sort_order')->columns([
            Tables\Columns\ImageColumn::make('image')->square(),
            Tables\Columns\TextColumn::make('title')->searchable()->sortable(),
            Tables\Columns\TextColumn::make('content_type')->badge(),
            Tables\Columns\TextColumn::make('sort_order')->sortable(),
            Tables\Columns\IconColumn::make('is_active')->boolean(),
            Tables\Columns\TextColumn::make('updated_at')->dateTime()->sortable(),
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
            'index' => Pages\ListHomeContents::route('/'),
            'create' => Pages\CreateHomeContent::route('/create'),
            'edit' => Pages\EditHomeContent::route('/{record}/edit'),
        ];
    }
}
