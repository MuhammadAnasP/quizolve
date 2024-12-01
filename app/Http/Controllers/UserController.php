<?php

namespace App\Http\Controllers;

use App\Models\Answer;
use App\Models\Blog;
use App\Models\Category;
use App\Models\Comment;
use App\Models\Quiz;
use App\Models\Rating;
use App\Models\Reaction;
use App\Models\SubCategory;
use App\Models\User;
use App\Models\UserDetail;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;

class UserController extends Controller
{
    public function my_profile()
    {
        $user_details = User::with(['user_detail' => function ($query) {
            $query->select('user_id', 'description', 'level', 'grade', 'image');
        }])
            ->select('id', 'username', 'email')
            ->where('id', Auth::user()->id)
            ->firstOrFail();
        return response()->json($user_details);
    }

    public function settings()
    {
        $user_details = UserDetail::where('user_id', Auth::user()->id)->firstOrFail();

        $preference = html_entity_decode($user_details->preference);
        $preference = json_decode($preference);

        $default_difficulty_level = isset($preference->default_difficulty_level) ? $preference->default_difficulty_level : '';
        $contribution_stats = isset($preference->contribution_stats) ? $preference->contribution_stats : '';
        $user_categories = isset($preference->categories) ? $preference->categories : [];
        $subcategory_ids = isset($preference->subcategories) ? $preference->subcategories : [];

        $user_subcategories = [];
        if (! empty($subcategory_ids)) {
            $user_subcategories = SubCategory::whereIn('id', $subcategory_ids)->get();
        }
        $data = [
            'user_details'   => UserDetail::where('user_id', Auth::user()->id)->firstOrFail(),
            'preferences'    => [
                'default_difficulty_level' => $default_difficulty_level,
                'contribution_stats'       => $contribution_stats,
                'user_categories'          => $user_categories,
                'user_subcategories'       => $user_subcategories
            ],
            'categories'     => Category::all(),
            'latest_quizzes' => Quiz::where('private', 0)->where('status', 'published')->latest()->take(10)->get()
        ];
        return response()->json($data);
    }

    public function profile($user_id)
    {
        $user_details = User::select('id', 'username')
            ->with(['user_detail' => function ($query) {
                $query->select('user_id', 'preference', 'level', 'grade', 'image', 'description');
            }])
            ->where('id', $user_id)
            ->firstOrFail();

        $show_stats = false;
        if (! empty($user_details->user_detail->preference)) {
            $user_preference = $user_details->user_detail->preference;
            $user_preference = html_entity_decode($user_preference);
            $user_preference = json_decode($user_preference);
            $show_stats      = isset($user_preference->contribution_stats) ? $user_preference->contribution_stats : false;
        }

        $quiz_ids = Quiz::where('user_id', $user_id)->where('status', 'published')->pluck('id');

        $plays = Answer::whereIn('quiz_id', $quiz_ids)->count();
        $comments = Comment::whereIn('quiz_id', $quiz_ids)->count();

        $reaction_counts = Reaction::select('reaction', DB::raw('count(*) as count'))
            ->whereIn('quiz_id', $quiz_ids)
            ->groupBy('reaction')
            ->pluck('count', 'reaction');
        $likes = $reaction_counts->get('like', 0);
        $dislikes = $reaction_counts->get('dislike', 0);

        $ratings = Rating::whereIn('quiz_id', $quiz_ids)
            ->selectRaw('avg(rating) as rating, count(*) as rating_count')
            ->first();

        $data = [
            'user_details'   => $user_details,
            'user_quizzes'   => Quiz::where('user_id', $user_id)->where('private', 0)->where('status', 'published')->select('id', 'title', 'type', 'created_at')->latest()->take(10)->get(),
            'user_blogs'     => Blog::where('user_id', $user_id)->where('status', 'published')->select('id', 'title', 'created_at')->latest()->take(10)->get(),
            'show_stats'     => $show_stats,
            'quiz_stats'     => [
                'quizzes'    => count($quiz_ids),
                'plays'      => $plays,
                'likes'      => $likes,
                'dislikes'   => $dislikes,
                'comments'   => $comments,
                'avg_rating' => round($ratings->rating, 2),
                'ratings'    => $ratings->rating_count
            ]
        ];
        return response()->json($data);
    }

    public function contributions()
    {
        $quiz_ids = Quiz::where('user_id', Auth::user()->id)->where('status', 'published')->pluck('id');

        $plays = Answer::whereIn('quiz_id', $quiz_ids)->count();
        $comments = Comment::whereIn('quiz_id', $quiz_ids)->count();

        $reaction_counts = Reaction::select('reaction', DB::raw('count(*) as count'))
            ->whereIn('quiz_id', $quiz_ids)
            ->groupBy('reaction')
            ->pluck('count', 'reaction');
        $likes = $reaction_counts->get('like', 0);
        $dislikes = $reaction_counts->get('dislike', 0);

        $ratings = Rating::whereIn('quiz_id', $quiz_ids)
            ->selectRaw('avg(rating) as rating, count(*) as rating_count')
            ->first();

        $data = [
            'user_quizzes' => Auth::user()->quiz()->select('id', 'title', 'type', 'status')->latest()->take(10)->get(),
            'user_blogs'   => Auth::user()->blog()->select('id', 'title', 'status')->latest()->take(10)->get(),
            'quiz_stats' => [
                'quizzes'    => count($quiz_ids),
                'plays'      => $plays,
                'likes'      => $likes,
                'dislikes'   => $dislikes,
                'comments'   => $comments,
                'avg_rating' => round($ratings->rating, 2),
                'ratings'    => $ratings->rating_count
            ]
        ];
        return response()->json($data);
    }

    public function get_contributed_quiz_list()
    {
        $data = Auth::user()->quiz()->select('id', 'title', 'type', 'status')->latest()->paginate(20);
        return response()->json($data);
    }

    public function get_contributed_quiz_details($quiz_id)
    {
        $quiz_details = Quiz::where('status', 'published')->findOrFail($quiz_id);
        if ($quiz_details->user_id !== Auth::id()) {
            abort(404);
        }

        $plays = Answer::where('quiz_id', $quiz_id)->count();
        $comments = Comment::where('quiz_id', $quiz_id)->count();
        $reaction_counts = Reaction::select('reaction', DB::raw('count(*) as count'))
            ->where('quiz_id', $quiz_id)
            ->groupBy('reaction')
            ->pluck('count', 'reaction');
        $likes = $reaction_counts->get('like', 0);
        $dislikes = $reaction_counts->get('dislike', 0);

        $ratings = Rating::where('quiz_id', $quiz_id)
            ->selectRaw('avg(rating) as rating, count(*) as rating_count')
            ->first();

        $data = [
            'quiz_details' => $quiz_details,
            'quiz_stats' => [
                'plays'      => $plays,
                'likes'      => $likes,
                'dislikes'   => $dislikes,
                'comments'   => $comments,
                'avg_rating' => round($ratings->rating, 2),
                'ratings'    => $ratings->rating_count
            ]
        ];
        return response()->json($data);
    }

    public function participations()
    {
        $user_id = Auth::id();
        $quizzes = Answer::where('user_id', $user_id)
            ->distinct('quiz_id')
            ->count();

        $plays = Answer::where('user_id', $user_id)->count();

        $comments = Comment::where('user_id', $user_id)->count();

        $reaction_counts = Reaction::select('reaction', DB::raw('count(*) as count'))
            ->where('user_id', $user_id)
            ->groupBy('reaction')
            ->pluck('count', 'reaction');
        $likes = $reaction_counts->get('like', 0);
        $dislikes = $reaction_counts->get('dislike', 0);

        $ratings = Rating::where('user_id', $user_id)
            ->selectRaw('avg(rating) as rating, count(*) as rating_count')
            ->first();

        $data = [
            'user_plays' => Answer::where('user_id', $user_id)->with(['quiz'])->select('level', 'content', 'created_at', 'quiz_id')->latest()->take(10)->get(),
            'quiz_stats' => [
                'quizzes'    => $quizzes,
                'plays'      => $plays,
                'likes'      => $likes,
                'dislikes'   => $dislikes,
                'comments'   => $comments,
                'avg_rating' => round($ratings->rating, 2),
                'ratings'    => $ratings->rating_count
            ]
        ];
        return response()->json($data);
    }
}
