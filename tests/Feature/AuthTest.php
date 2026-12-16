<?php
namespace Tests\Feature;

use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class AuthTest extends TestCase
{
    use RefreshDatabase;

    public function test_valid_login_redirects_to_students()
    {
        User::factory()->create(['email'=>'a@b.com','password'=>bcrypt('secret')]);
        $this->post('/login', ['email'=>'a@b.com','password'=>'secret'])->assertRedirect('/students');
    }

    public function test_wrong_password_rejected()
    {
        User::factory()->create(['email'=>'a@b.com','password'=>bcrypt('secret')]);
        $this->post('/login', ['email'=>'a@b.com','password'=>'nope'])->assertSessionHasErrors('email');
    }

    public function test_guest_cannot_view_students()
    {
        $this->get('/students')->assertRedirect('/login');
    }
    public function test_login_accepts_password_with_uppercase_letters(): void
{
    User::factory()->create(['email' => 'a@b.com', 'password' => bcrypt('Secret123')]);

    $this->post('/login', ['email' => 'a@b.com', 'password' => 'Secret123'])
        ->assertRedirect('/students');
}
}
