<?php

use Illuminate\\Database\\Migrations\\Migration;
use Illuminate\\Database\\Schema\\Blueprint;
use Illuminate\\Support\\Facades\\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('blueprint_nodes', function (Blueprint $table) {
            $table->foreignId('owner_item_id')
                ->nullable()
                ->after('blueprint_id')
                ->constrained('items')
                ->cascadeOnDelete();

            $table->foreignId('blueprint_id')
                ->nullable()
                ->change();
        });

        Schema::table('blueprint_edges', function (Blueprint $table) {
            $table->foreignId('owner_item_id')
                ->nullable()
                ->after('blueprint_id')
                ->constrained('items')
                ->cascadeOnDelete();

            $table->foreignId('blueprint_id')
                ->nullable()
                ->change();
        });
    }

    public function down(): void
    {
        Schema::table('blueprint_edges', function (Blueprint $table) {
            $table->dropConstrainedForeignId('owner_item_id');
            $table->foreignId('blueprint_id')->nullable(false)->change();
        });

        Schema::table('blueprint_nodes', function (Blueprint $table) {
            $table->dropConstrainedForeignId('owner_item_id');
            $table->foreignId('blueprint_id')->nullable(false)->change();
        });
    }
};
