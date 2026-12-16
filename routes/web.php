<?php
use App\Http\Controllers\{AuthController, StudentController};
use Illuminate\Support\Facades\Route;

Route::get('/', fn () => redirect('/login'));
Route::get('/login', [AuthController::class, 'showLogin'])->name('login');
Route::post('/login', [AuthController::class, 'login']);
Route::post('/logout', [AuthController::class, 'logout']);
Route::get('/students', [StudentController::class, 'index'])->middleware('auth');
Route::get('/students/export', [StudentController::class, 'exportPdf'])->middleware('auth');
