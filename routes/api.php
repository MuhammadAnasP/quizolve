<?php

use App\Http\Controllers\BlogController;
use App\Http\Controllers\GeneralController;
use App\Http\Controllers\QuizController;
use App\Http\Controllers\UserController;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

Route::middleware('auth:sanctum')->group(function () {
    Route::get('/my_profile', [UserController::class, 'my_profile']);
    Route::get('/profile/{id}', [UserController::class, 'profile']);
});

Route::get('/quizzes/latest', [QuizController::class, 'latest']);
Route::get('/quizzes/featured', [QuizController::class, 'featured']);
Route::get('/quizzes/quick', [QuizController::class, 'get_quick_list']);

Route::get('/quizzes/play/{id}', [QuizController::class, 'play_quiz']);

Route::get('/blogs', [BlogController::class, 'get_blogs']);
Route::get('/blog/{id}', [BlogController::class, 'get_blog_details']);
Route::get('/blog/comments/{id}', [BlogController::class, 'get_comments']);

Route::post('/contact', [GeneralController::class, 'do_submit_contact_form']);
