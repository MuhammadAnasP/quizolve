<?php

namespace App\Http\Controllers;

use App\Models\Quiz;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class UserController extends Controller
{
    public function featured()
    {
        if (Auth::user()) {
            $query = Quiz::with(['category', 'answer'])->where('private', 0)
                ->where('status', 'published')
                ->where('featured', 1)
                ->withCount(['answer as answer_count' => function ($query) {
                    $query->where('answers.user_id', Auth::user()->id);
                }]);
        } else {
            $query = Quiz::with(['category'])->where('private', 0)->where('status', 'published')->where('featured', 1);
        }
        $featured_quizzes = $query->latest()->take(30)->get();
        return response()->json($featured_quizzes);
    }
}
