<?php

use App\Http\Controllers\AdminController;
use App\Http\Controllers\BlogController;
use App\Http\Controllers\GeneralController;
use App\Http\Controllers\GoogleAuthController;
use App\Http\Controllers\ImageUploadController;
use App\Http\Controllers\QuizController;
use App\Http\Controllers\SearchController;
use App\Http\Controllers\UserController;
use App\Models\Category;
use App\Models\SubCategory;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

Route::middleware('auth:sanctum')->get('/user', function (Request $request) {
    return $request->user();
});

Route::middleware('auth:sanctum')->group(function () {
    Route::get('/registration-status', [UserController::class, 'get_registration_status']);
    Route::post('/user-setup', [UserController::class, 'save_user_details']);

    Route::get('/my_profile', [UserController::class, 'my_profile']);
    Route::get('/settings', [UserController::class, 'settings']);
    Route::post('/settings', [UserController::class, 'save_settings']);
    Route::post('/avatar', [UserController::class, 'save_avatar']);

    Route::get('/profile/{id}', [UserController::class, 'profile']);

    Route::post('/quizzes/create', [QuizController::class, 'create']);
    Route::get('/quizzes/{id}/edit', [QuizController::class, 'edit']);
    Route::post('/quizzes/{id}/edit', [QuizController::class, 'do_edit']);
    Route::post('/quizzes/{id}/lock-unlock', [QuizController::class, 'do_lock_or_unlock']);

    Route::get('/quizzes/random', [QuizController::class, 'random_quiz']);

    Route::get('/contributions', [UserController::class, 'contributions']);
    Route::get('/contributions/quizzes', [UserController::class, 'get_contributed_quiz_list']);
    Route::get('/contributions/quizzes/{id}', [UserController::class, 'get_contributed_quiz_details']);
    Route::get('/contributions/quizzes/{id}/plays', [UserController::class, 'get_contributed_quiz_play_list']);
    Route::get('/contributions/quizzes/plays/{id}', [UserController::class, 'get_contributed_quiz_play_details']);

    Route::get('/participations', [UserController::class, 'participations']);
    Route::get('/participations/plays', [UserController::class, 'get_participated_play_list']);
    Route::get('/participations/plays/{id}', [UserController::class, 'get_participated_play_details']);

    Route::get('/quizzes/handpicked', [UserController::class, 'get_handpicked']);

    Route::post('/quizzes/{id}/react', [QuizController::class, 'do_react_quiz']);
    Route::post('/quizzes/{id}/rate', [QuizController::class, 'do_rate_quiz']);

    Route::post('/quizzes/{id}/comments', [QuizController::class, 'add_comment']);
    Route::delete('/quizzes/{id}/comments/{comment_id}', [QuizController::class, 'delete_comment']);

    Route::post('/blogs/create', [BlogController::class, 'create']);
    Route::post('/blogs/{id}/edit', [BlogController::class, 'edit']);
    Route::delete('/blogs/{id}', [BlogController::class, 'delete']);
    Route::post('/blogs/image', [BlogController::class, 'upload_image']);
    Route::get('/contributions/blogs', [BlogController::class, 'get_contributed_blog_list']);
    Route::post('/blogs/{id}/comments', [BlogController::class, 'add_comment']);
    Route::delete('/blogs/{id}/comments/{comment_id}', [BlogController::class, 'delete_comment']);

    Route::post('/rich-text-upload-image', [ImageUploadController::class, 'upload']);
});

Route::middleware(['auth:sanctum', 'admin'])->prefix('dashboard')->group(function () {
    Route::get('/', [AdminController::class, 'dashboard']);
    Route::get('/quizzes', [AdminController::class, 'get_quiz_list']);
    Route::get('/featured', [AdminController::class, 'get_featured']);

    Route::get('/users', [AdminController::class, 'get_users']);
    Route::get('/users/{id}/edit', [AdminController::class, 'edit_user']);
    Route::post('/users/{id}/edit', [AdminController::class, 'do_edit_user']);
    Route::delete('/users/{id}', [AdminController::class, 'delete_user']);

    Route::get('/contacts', [AdminController::class, 'get_contacts']);
    Route::delete('/contacts/{id}', [AdminController::class, 'delete_contact']);

    Route::get('/blogs', [AdminController::class, 'get_blogs']);

    Route::post('/quizzes/{id}/toggle-featured', [AdminController::class, 'do_toggle_featured_quiz']);
});

Route::get('/check-auth', [UserController::class, 'do_check_auth_status']);

Route::post('/forgot-password', [GeneralController::class, 'send_reset_link_email']);
Route::post('/reset-password', [GeneralController::class, 'reset_password']);
Route::get('/check-reset-token', [GeneralController::class, 'check_reset_token']);

Route::get('/auth/google/url', [GoogleAuthController::class, 'get_auth_url']);
Route::post('/auth/google/callback', [GoogleAuthController::class, 'handle_callback']);

Route::get('/quizzes/search', [SearchController::class, 'get_result']);

Route::get('/quizzes/latest', [QuizController::class, 'get_latest']);
Route::get('/quizzes/explore', [QuizController::class, 'get_all']);
Route::get('/quizzes/featured', [QuizController::class, 'get_featured']);
Route::get('/quizzes/quick', [QuizController::class, 'get_quick_list']);

Route::get('/quizzes/{id}/play', [QuizController::class, 'play_quiz']);
Route::post('/quizzes/{id}/submit', [QuizController::class, 'do_submit_quiz_results']);
Route::get('/quizzes/{id}/stats', [QuizController::class, 'get_quiz_stats']);

Route::get('/quizzes/{id}/comments/count', [QuizController::class, 'get_comments_count']);
Route::get('/quizzes/{id}/comments', [QuizController::class, 'get_comments']);

Route::get('/blogs', [BlogController::class, 'get_blogs']);
Route::get('/blogs/{id}', [BlogController::class, 'get_blog_details']);

Route::get('/blogs/{id}/comments', [BlogController::class, 'get_comments']);
Route::get('/blogs/{id}/comments/count', [BlogController::class, 'get_comments_count']);

Route::get('/categories', function () {
    $categories = Category::all();
    return response()->json($categories);
});

Route::get('/subcategories', function (Request $request) {
    $category_id = $request['category_id'] ? $request['category_id'] : '';
    $search = $request['search'];
    $subcategory_ids = $request['ids'];

    if ($subcategory_ids) {
        $subcategory_ids = explode(',', request('ids'));
        $subcategories = SubCategory::whereIn('id', $subcategory_ids)->get();
    } else {
        $subcategories = SubCategory::when($category_id, function ($query) use ($category_id) {
            $query->where('category_id', $category_id);
        })->where('title', 'LIKE', "%{$search}%")->get();
    }

    return response()->json($subcategories);
});

Route::post('/contact', [GeneralController::class, 'do_submit_contact_form']);
