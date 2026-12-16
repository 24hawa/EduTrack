<?php

namespace App\Http\Controllers;

use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\{Auth, Hash};

class AuthController extends Controller
{
    public function showLogin()
    {
        return view('login');
    }

    public function login(Request $r)
    {
        $user = User::where('email', $r->email)->first();
        if ($user && Hash::check($r->password, $user->password)) {
            Auth::login($user);
            return redirect('/students');
        }
        return back()->withErrors(['email' => 'Invalid credentials']);
    }

    public function logout()
    {
        Auth::logout();
        return redirect('/login');
    }
}
