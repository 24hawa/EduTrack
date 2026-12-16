<?php

namespace Tests\Feature;

// use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class LoginRedirectTest extends TestCase
{
    /**
     * A basic test example.
     */
    public function LoginRedirectTest(): void
    {
        $response = $this->get('/');

        $response->assertRedirect('/login');
    }
}
