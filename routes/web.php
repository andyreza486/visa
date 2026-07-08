<?php
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\MainController;
use App\Http\Controllers\KaryawanController;
use App\Http\Controllers\GroupsController;

Route::get('/', [AuthController::class,'index'])->name('login');
Route::post('/login',[AuthController::class,'login']);
Route::get('/logout', [AuthController::class,'logout'])->name('logout');

Route::middleware('checklogin')->group(function () {
    Route::get('/main', [MainController::class,'index'])->name('main');
    Route::get('/karyawan', [KaryawanController::class,'index'])->name('karyawan');
    Route::get('/groups', [GroupsController::class,'index'])->name('groups');
});
