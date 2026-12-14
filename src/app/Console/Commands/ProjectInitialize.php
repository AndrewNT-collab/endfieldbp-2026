<?php

namespace App\\Console\\Commands;

use Illuminate\\Console\\Command;

class ProjectInitialize extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'project:init';

    /**
     * The console command description.
     *
     * @var string
     */
    protected $description = 'Project Initialization (development only)';

    /**
     * Execute the console command.
     */
    public function handle(): int
    {
        if (app()->environment('production')) {
            $this->error('The project:init command is disabled in production because it resets the database.');

            return self::FAILURE;
        }

        $this->warn('Initializing the project will drop all existing database tables.');

        $migrationStatus = $this->call('migrate:fresh');

        if ($migrationStatus !== self::SUCCESS) {
            $this->error('Database reset failed. Project initialization was stopped.');

            return $migrationStatus;
        }

        $this->call('shield:generate', [
            '--all' => true,
            '--panel' => 'admin',
        ]);

        $this->call('db:seed');

        $this->call('filament:optimize-clear');
        $this->call('optimize:clear');

        return self::SUCCESS;
    }
}
