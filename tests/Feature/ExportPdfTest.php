<?php

namespace Tests\Feature;

use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class ExportPdfTest extends TestCase
{
    use RefreshDatabase;

    public function test_authenticated_user_can_export_pdf(): void
    {
        $user = User::factory()->create();

        $this->actingAs($user)->get('/students/export')
            ->assertOk()
            ->assertHeader('Content-Type', 'application/pdf');
    }

    public function test_guest_cannot_export_pdf(): void
    {
        $this->get('/students/export')->assertRedirect('/login');
    }
}