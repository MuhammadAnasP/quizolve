<?php

namespace App\Http\Controllers;

use App\Models\Quiz;
use Illuminate\Http\Request;

class QuizController extends Controller
{
    public function latest()
    {
        $latest_quizzes = Quiz::with(['category'])
            ->where('private', 0)
            ->where('status', 'published')
            ->latest()->take(30)->get();

        return response()->json($latest_quizzes);
    }
}
