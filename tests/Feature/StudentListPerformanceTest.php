<?php

namespace Tests\Feature;

use App\Models\Student;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\DB;
use Tests\TestCase;

class StudentListPerformanceTest extends TestCase
{
    use RefreshDatabase;

    public function test_student_list_uses_a_constant_number_of_queries(): void
    {
        $user = User::factory()->create();

        for ($i = 1; $i <= 20; $i++) {
            $s = Student::create(['name' => "Student $i", 'matric' => "T$i", 'programme' => 'SE']);
            foreach (['SCM', 'DB', 'NET'] as $sub) {
                $s->results()->create(['subject' => $sub, 'score' => rand(40, 100)]);
            }
        }

        DB::enableQueryLog();
        $this->actingAs($user)->get('/students')->assertOk();

        $this->assertLessThanOrEqual(3, count(DB::getQueryLog()));
    }
}
