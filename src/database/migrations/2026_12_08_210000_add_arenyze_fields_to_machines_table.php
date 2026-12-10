
<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('machines', function (Blueprint $table) {
            $table->string('external_id')->nullable()->unique();
            $table->string('slug')->nullable()->unique();
            $table->unsignedInteger('tier')->nullable();
            $table->integer('power')->nullable();
            $table->json('footprint')->nullable();
            $table->json('ports')->nullable();
            $table->unsignedInteger('recipes_count')->nullable();
            $table->string('image')->nullable();
        });
    }

    public function down(): void
    {
        Schema::table('machines', function (Blueprint $table) {
            $table->dropUnique(['external_id']);
            $table->dropUnique(['slug']);

            $table->dropColumn([
                'external_id',
                'slug',
                'tier',
                'power',
                'footprint',
                'ports',
                'recipes_count',
                'image',
            ]);
        });
    }
};
