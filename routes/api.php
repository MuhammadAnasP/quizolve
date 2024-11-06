<?php

use App\Http\Controllers\GeneralController;
use App\Http\Controllers\QuizController;
use App\Http\Controllers\UserController;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

Route::get('/user', function (Request $request) {
    return $request->user();
})->middleware('auth:sanctum');

Route::get('/quizzes/latest', [QuizController::class, 'latest']);
Route::get('/quizzes/featured', [UserController::class, 'featured']);

Route::get('/quizzes/play/{id}', [QuizController::class, 'play_quiz']);

Route::post('/contact', [GeneralController::class, 'do_submit_contact_form']);