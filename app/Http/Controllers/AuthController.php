<?php
namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\User;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;

class AuthController extends Controller
{
    public function showRegister()
    {
        return view('auth.register');
    }

    public function register(Request $request)
    {
        // dd('dsafaf');
        $request->validate([
            'name' => 'required',
            'email' => 'required|email|unique:users',
            'password' => 'required|min:6'
        ]);

        $user = User::create([
            'name' => $request->name,
            'email' => $request->email,
            'password' => Hash::make($request->password)
        ]);
        // dd($user);

        $user->assignRole('user');
        dd($user->assignRole('user'));

        Auth::login($user);

        return redirect('/user/dashboard');
    }

    public function showLogin()
    {
        return view('auth.login');
    }

    public function login(Request $request)
    {
        if (Auth::attempt($request->only('email','password'))) {

            $user = Auth::user();

            if ($user->hasRole('admin')) {
                return redirect('/admin/dashboard');
            }

            if ($user->hasRole('editor')) {
                return redirect('/editor/dashboard');
            }

            return redirect('/user/dashboard');
        }

        return back()->with('error','Invalid Credentials');
    }

    public function logout()
    {
        Auth::logout();
        return redirect('/login');
    }
}
