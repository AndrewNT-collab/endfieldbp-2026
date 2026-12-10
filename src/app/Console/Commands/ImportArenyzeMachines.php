<?php

namespace App\Console\Commands;

use App\Models\Machine;
use App\Services\ArenyzeService;
use Illuminate\Console\Command;

class ImportArenyzeMachines extends Command
{
    protected $signature = 'arenyze:import-machines';

    protected $description = 'Import factory machines from Arenyze API';

    public function handle(ArenyzeService $arenyze): int
    {
        $machines = $arenyze->getMachines();

        $imported = 0;

        foreach ($machines as $data) {
            Machine::updateOrCreate(
                ['external_id' => $data['id']],
                [
                    'name' => $data['name'],
                    'description' => null,
                    'slug' => $data['slug'],
                    'tier' => $data['tier'],
                    'power' => $data['power'],
                    'footprint' => $data['footprint'],
                    'ports' => $data['ports'],
                    'recipes_count' => $data['recipes'],
                    'image' => $data['icon']['url'] ?? null,
                ]
            );

            $imported++;
        }

        $this->info("Successfully imported {$imported} machines.");

        return self::SUCCESS;
    }
}
