<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        $this->call([
            RoleSeeder::class,
            UserSeeder::class,
            AreaSeeder::class,
            ItemSeeder::class,
            MachineSeeder::class,
            BlueprintSeeder::class,
            BlueprintMaterialSeeder::class,
            ArenyzeSeeder::class,
        ]);
    }
}
