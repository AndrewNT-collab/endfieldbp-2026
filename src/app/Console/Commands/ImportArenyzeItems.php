<?php

namespace App\Console\Commands;

use App\Models\Item;
use App\Services\ArenyzeService;
use Illuminate\Console\Command;

class ImportArenyzeItems extends Command
{
    protected $signature = 'arenyze:import-items';

    protected $description = 'Import items from Arenyze API';

    public function handle(ArenyzeService $arenyze): int
    {
        $firstPage = $arenyze->get('items', [
            'locale' => 'en',
            'page' => 1,
        ]);

        $totalPages = $firstPage['pages'] ?? 1;
        $imported = 0;

        for ($page = 1; $page <= $totalPages; $page++) {
            $response = $page === 1
                ? $firstPage
                : $arenyze->get('items', [
                    'locale' => 'en',
                    'page' => $page,
                ]);

            foreach ($response['items'] ?? [] as $data) {
                Item::updateOrCreate(
                    ['external_id' => $data['id']],
                    [
                        'name' => $data['name'],
                        'image' => $data['icon']['url'] ?? null,
                        'external_category' => $data['category'] ?? null,
                        'rarity' => $data['rarity'] ?? null,
                        'slug' => $data['slug'] ?? null,
                        'external_url' => $data['url'] ?? null,
                    ]
                );

                $imported++;
            }

            $this->info("Processed page {$page}/{$totalPages}");
            sleep(2);
        }

        $this->info("Successfully imported {$imported} items.");

        return self::SUCCESS;
    }
}