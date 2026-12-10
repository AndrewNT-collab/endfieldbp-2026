<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('items', function (Blueprint $table) {
            if (!Schema::hasColumn('items', 'external_id')) {
                $table->string('external_id')->nullable()->unique();
            }

            if (!Schema::hasColumn('items', 'slug')) {
                $table->string('slug')->nullable()->unique();
            }

            if (!Schema::hasColumn('items', 'external_category')) {
                $table->string('external_category')->nullable();
            }

            if (!Schema::hasColumn('items', 'rarity')) {
                $table->unsignedInteger('rarity')->nullable();
            }

            if (!Schema::hasColumn('items', 'external_url')) {
                $table->string('external_url')->nullable();
            }
        });
    }

    public function down(): void
    {
        Schema::table('items', function (Blueprint $table) {
            if (Schema::hasColumn('items', 'external_id')) {
                $table->dropUnique(['external_id']);
                $table->dropColumn('external_id');
            }

            if (Schema::hasColumn('items', 'slug')) {
                $table->dropUnique(['slug']);
                $table->dropColumn('slug');
            }

            $columns = [
                'external_category',
                'rarity',
                'external_url',
            ];

            foreach ($columns as $column) {
                if (Schema::hasColumn('items', $column)) {
                    $table->dropColumn($column);
                }
            }
        });
    }
};