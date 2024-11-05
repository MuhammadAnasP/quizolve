<?php

use App\Http\Controllers\QuizController;
use App\Http\Controllers\UserController;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

Route::get('/user', function (Request $request) {
    return $request->user();
})->middleware('auth:sanctum');

Route::get('/quizzes/latest', [QuizController::class, 'latest'])->name('latest');
Route::get('/quizzes/featured', [UserController::class, 'featured'])->name('featured');