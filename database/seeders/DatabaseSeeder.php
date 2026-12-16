<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    use WithoutModelEvents;

    /**
     * Seed the application's database.
     */
    public function run(): void
    {
        // User::factory(10)->create();

        User::factory()->create([
            'name' => 'Test User',
            'email' => 'test@example.com',
        ]);

        \App\Models\User::create(['name' => 'Admin', 'email' => 'admin@edutrack.test', 'password' => bcrypt('secret')]);
        for ($i = 1; $i <= 50; $i++) {
            $s = \App\Models\Student::create(['name' => "Student $i", 'matric' => "D2026" . str_pad($i, 3, '0', STR_PAD_LEFT), 'programme' => 'Software Engineering']);
            foreach (['SCM', 'Database', 'Networking'] as $sub) {
                $s->results()->create(['subject' => $sub, 'score' => rand(40, 100)]);
            }
        }
    }
}
