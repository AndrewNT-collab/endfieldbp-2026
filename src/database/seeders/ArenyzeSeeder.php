<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Artisan;

class ArenyzeSeeder extends Seeder
{
    public function run(): void
    {
        Artisan::call('arenyze:import-items');
        $this->command->info(Artisan::output());

        Artisan::call('arenyze:import-machines');
        $this->command->info(Artisan::output());
    }
}