<?php

namespace App\Http\Controllers;

use App\Models\Quiz;
use Illuminate\Http\Request;

class UserController extends Controller
{
    public function featured()
    {
        $featured_quizzes = Quiz::with(['category'])
            ->where('featured', 1)
            ->where('private', 0)
            ->where('status', 'published')
            ->latest()->take(30)->get();
        return response()->json($featured_quizzes);
    }
}
