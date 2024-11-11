<?php

namespace App\Http\Controllers;

use App\Models\Answer;
use App\Models\Comment;
use App\Models\Quiz;
use App\Models\Rating;
use App\Models\UserDetail;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class QuizController extends Controller
{
    public function get_latest()
    {
        if (Auth::user()) {
            $query = Quiz::with(['category', 'answer'])->where('private', 0)
                ->where('status', 'published')
                ->withCount(['answer as answer_count' => function ($query) {
                    $query->where('answers.user_id', Auth::user()->id);
                }]);
        } else {
            $query = Quiz::with(['category'])->where('private', 0)->where('status', 'published');
        }

        $latest_quizzes = $query->latest()->take(30)->get();

        return response()->json($latest_quizzes);
    }

    public function get_featured()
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
        $featured_quizzes = $query->latest()->paginate(30);
        return response()->json($featured_quizzes);
    }

    public function get_quick_list()
    {
        $quick_list = Quiz::where('private', 0)->where('status', 'published')->latest()->take(10)->get();
        return response()->json($quick_list);
    }

    public function play_quiz($quiz_id)
    {
        $quiz_details = Quiz::with(['user', 'category', 'question', 'reactions', 'subcategory'])->where('status', 'published')->findOrFail($quiz_id);

        $self_rating = $attempts_count = 0;
        $user_preference = '';
        $max_attempted = false;
        if (Auth::user()) {
            $user_id = Auth::user()->id;
            $self_rating = Rating::where('quiz_id', $quiz_id)->where('user_id', $user_id)->value('rating');
            $user_preference = UserDetail::where('user_id', $user_id)->value('preference');

            $attempts_count = Answer::where('user_id', $user_id)->where('quiz_id', $quiz_id)->count();
            if (-1 !== $quiz_details['max_attempts']) {
                if ($attempts_count >= $quiz_details['max_attempts']) {
                    $max_attempted = true;
                }
            }
        } else {
            if ($quiz_details['private']) {
                abort(404);
            }
        }

        $rating_data = Rating::where('quiz_id', $quiz_id)
            ->selectRaw('avg(rating) as average_rating, count(*) as rating_count')
            ->first();
        $average_rating = $rating_data->average_rating ? round($rating_data->average_rating, 2) : 0;
        $rating_count = $rating_data->rating_count ?? 0;

        $subcategory_quizzes = [];
        if ($quiz_details->subcategory->isNotEmpty()) {
            $subcategories = $quiz_details->subcategory->pluck('id')->toArray();
            $subcategory_quizzes = Quiz::whereHas('subcategory', function ($query) use ($subcategories) {
                $query->whereIn('subcategories.id', $subcategories);
            })->where('id', '!=', $quiz_id)->where('status', 'published')->where('private', 0)->inRandomOrder()->take(10)->get();
        }

        $data = [
            'quiz_details'        => $quiz_details,
            'user_preference'     => $user_preference,
            'attempts_count'      => $attempts_count,
            'max_attempted'       => $max_attempted,
            'plays_count'         => Answer::where('quiz_id', $quiz_id)->count(),
            'comments_count'      => Comment::where('quiz_id', $quiz_id)->count(),
            'self_rating'         => $self_rating,
            'average_rating'      => $average_rating,
            'rating_count'        => $rating_count,
            'latest_quizzes'      => Quiz::where('id', '!=', $quiz_id)->where('private', 0)->where('status', 'published')->latest()->take(10)->get(),
            'featured_quizzes'    => Quiz::where('id', '!=', $quiz_id)->where('private', 0)->where('status', 'published')->where('featured', 1)->inRandomOrder()->take(10)->get(),
            'category_quizzes'    => Quiz::where('id', '!=', $quiz_id)->where('private', 0)->where('status', 'published')->where('category_id', $quiz_details['category_id'])->inRandomOrder()->take(10)->get(),
            'subcategory_quizzes' => $subcategory_quizzes
        ];
        return response()->json($data);
    }
}
