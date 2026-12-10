<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('items', function (Blueprint $table) {
            $table->string('external_id')->nullable()->unique();
            $table->string('slug')->nullable()->unique();
            $table->string('external_category')->nullable();
            $table->unsignedInteger('rarity')->nullable();
            $table->string('external_url')->nullable();
        });
    }

    public function down(): void
    {
        Schema::table('items', function (Blueprint $table) {
            $table->dropUnique(['external_id']);
            $table->dropUnique(['slug']);

            $table->dropColumn([
                'external_id',
                'slug',
                'external_category',
                'rarity',
                'external_url',
            ]);
        });
    }
};