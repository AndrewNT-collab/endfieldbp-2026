<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('game_maps', function (Blueprint $table) {
            $table->string('image')->nullable()->change();
        });

        $now = now();

        DB::table('game_maps')->insertOrIgnore([
            [
                'name' => 'Wuling',
                'slug' => 'wuling',
                'region' => 'Wuling',
                'description' => 'Wuling Exploration Map',
                'image' => null,
                'sort_order' => 1,
                'is_active' => true,
                'created_at' => $now,
                'updated_at' => $now,
            ],
            [
                'name' => 'Valley - IV',
                'slug' => 'valley-iv',
                'region' => 'Valley - IV',
                'description' => 'Valley IV Exploration Map',
                'image' => null,
                'sort_order' => 2,
                'is_active' => true,
                'created_at' => $now,
                'updated_at' => $now,
            ],
        ]);
    }

    public function down(): void
    {
        DB::table('game_maps')
            ->whereIn('slug', ['wuling', 'valley-iv'])
            ->whereNull('image')
            ->delete();
    }
};
