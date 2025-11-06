<?php

use App\Http\Controllers\WebController;
use App\Models\User;
use Illuminate\Support\Facades\Route;

Route::get('/', [WebController::class, 'seoHome'])->name('seo.home');
Route::get('/featured', [WebController::class, 'seoFeatured'])->name('seo.featured');

Route::get('/quiz/play/{id}/{slug}', [WebController::class, 'seoQuizDetails'])->name('seo.quiz_details');

// Route::get('/blog', [WebController::class, 'seoBlog'])->name('seo.blog');
// Route::get('/blog/{id}/{slug}', [WebController::class, 'seoBlogDetails'])->name('seo.blog_details');

Route::get('/privacy-policy', [WebController::class, 'seoPrivacyPolicy'])->name('seo.privacy_policy');
Route::get('/about', [WebController::class, 'seoAbout'])->name('seo.about');
Route::get('/contact', [WebController::class, 'seoContact'])->name('seo.contact');

Route::get('/mailtemplate', function () {
    return view('emails.reset-password', [
        'user' => User::where('email', 'userqz1@yopmail.com')->first(),
        'url'  => 'https://quizolve.com'
    ]);
});

Route::get('/{any}', function () {
    return view('index');
})->where('any', '.*');
