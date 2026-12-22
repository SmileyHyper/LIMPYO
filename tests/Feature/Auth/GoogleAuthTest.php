<?php

namespace Tests\Feature\Auth;

use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Laravel\Socialite\Facades\Socialite;
use Laravel\Socialite\Two\User as SocialiteUser;
use Tests\TestCase;

class GoogleAuthTest extends TestCase
{
    use RefreshDatabase;

    public function test_redirect_sends_the_user_to_google_with_this_apps_callback(): void
    {
        config(['services.google.client_id' => 'test-id', 'services.google.client_secret' => 'test-secret']);

        $response = $this->get('/auth/google');

        $response->assertRedirectContains('https://accounts.google.com/o/oauth2/auth');
        $response->assertRedirectContains(urlencode(url('/auth/google/callback')));
    }

    public function test_callback_creates_a_verified_user_and_logs_them_in(): void
    {
        Socialite::fake('google', (new SocialiteUser)->map([
            'id' => '1',
            'name' => 'Juan Dela Cruz',
            'email' => 'juan@example.com',
        ]));

        $response = $this->get('/auth/google/callback');

        $response->assertRedirect(route('dashboard', absolute: false));
        $this->assertAuthenticated();
        $this->assertNotNull(User::where('email', 'juan@example.com')->sole()->email_verified_at);
    }
}
