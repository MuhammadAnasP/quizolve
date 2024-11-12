<?php

namespace App\Http\Controllers;

use App\Models\Answer;
use App\Models\Comment;
use App\Models\Quiz;
use App\Models\Rating;
use App\Models\Reaction;
use App\Models\UserDetail;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;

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

        $my_reaction = '';
        $like_cnt = $dislike_cnt = 0;
        if (! empty($quiz_details->reactions)) {
            foreach ($quiz_details->reactions as $reaction_item) {
                if ('like' === $reaction_item->reaction) {
                    $like_cnt++;
                } else if ('dislike' === $reaction_item->reaction) {
                    $dislike_cnt++;
                }
                if (Auth::user() && $reaction_item->user_id === Auth::user()->id) {
                    $my_reaction = $reaction_item->reaction;
                }
            }
        }
        $reaction = [
            'self_reaction' => $my_reaction,
            'like_count'    => $like_cnt,
            'dislike_count' => $dislike_cnt
        ];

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

        $rating = [
            'self_rating'    => $self_rating,
            'average_rating' => $rating_data->average_rating ? round($rating_data->average_rating, 2) : 0,
            'rating_count'   => $rating_data->rating_count ?? 0
        ];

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
            'reaction'            => $reaction,
            'rating'              => $rating,
            'plays_count'         => Answer::where('quiz_id', $quiz_id)->count(),
            'comments_count'      => Comment::where('quiz_id', $quiz_id)->count(),
            'latest_quizzes'      => Quiz::where('id', '!=', $quiz_id)->where('private', 0)->where('status', 'published')->latest()->take(10)->get(),
            'featured_quizzes'    => Quiz::where('id', '!=', $quiz_id)->where('private', 0)->where('status', 'published')->where('featured', 1)->inRandomOrder()->take(10)->get(),
            'category_quizzes'    => Quiz::where('id', '!=', $quiz_id)->where('private', 0)->where('status', 'published')->where('category_id', $quiz_details['category_id'])->inRandomOrder()->take(10)->get(),
            'subcategory_quizzes' => $subcategory_quizzes
        ];
        return response()->json($data);
    }

    public function do_react_quiz(Request $request)
    {
        if (! Auth::user()) {
            return response()->json(['error' => 'React option is only available for logged in users'], 400);
        }

        $user_id = Auth::user()->id;
        $quiz_id = $request['quiz_id'];
        $reaction_type = $request['reaction_type'];

        if (empty($quiz_id) || empty($reaction_type)) {
            return response()->json(['error' => 'Quiz id and reaction type should not be empty'], 400);
        }

        $reaction = $reaction_type;
        $existing_reaction = Reaction::where('user_id', $user_id)
            ->where('quiz_id', $quiz_id)
            ->first();

        if ($existing_reaction) {
            if ($existing_reaction->reaction === $reaction_type) {
                $existing_reaction->delete();
                $reaction = '';
            } else {
                $existing_reaction->reaction = $reaction_type;
                $existing_reaction->save();
            }
        } else {
            Reaction::create([
                'user_id'  => $user_id,
                'quiz_id'  => $quiz_id,
                'reaction' => $reaction_type
            ]);
            $this->do_update_user_grade('quiz_reaction');
        }

        $reaction_counts = Reaction::select('reaction', DB::raw('count(*) as count'))
            ->where('quiz_id', $quiz_id)
            ->groupBy('reaction')
            ->pluck('count', 'reaction');

        return response()->json([
            'success'       => true,
            'self_reaction' => $reaction,
            'like_count'    => $reaction_counts->get('like', 0),
            'dislike_count' => $reaction_counts->get('dislike', 0),
        ], 200);
    }

    public function do_rate_quiz(Request $request)
    {
        if (! Auth::user()) {
            return response()->json(['error' => 'Rating option is only available for logged in users'], 400);
        }

        $quiz_id = $request['quiz_id'];
        $rating = $request['rating'];
        if (empty($quiz_id) || empty($rating)) {
            return response()->json(['error' => 'Quiz id and rating should not be empty'], 400);
        }

        $rating = Rating::updateOrCreate(
            [
                'quiz_id' => $quiz_id,
                'user_id' => Auth::user()->id
            ],
            [
                'rating'  => $rating
            ]
        );

        $this->do_update_user_grade('quiz_rating');

        $rating_data = Rating::where('quiz_id', $quiz_id)
            ->selectRaw('avg(rating) as average_rating, count(*) as rating_count')
            ->first();
        $average_rating = $rating_data->average_rating ? round($rating_data->average_rating, 2) : 0;
        $rating_count = $rating_data->rating_count ?? 0;

        return response()->json([
            'success' => true,
            'self_rating' => $request['rating'],
            'average_rating' => $average_rating,
            'rating_count' => $rating_count
        ]);
    }

    public function get_comments_count($quiz_id)
    {
        $comments_count = Comment::where('quiz_id', $quiz_id)->count();
        return response()->json($comments_count);
    }

    public function get_comments($quiz_id)
    {
        $comments = Comment::with(['user.user_detail' => function ($query) {
            $query->select('user_id', 'image');
        }])->select('id', 'content', 'created_at', 'user_id')
            ->where('quiz_id', $quiz_id)
            ->orderBy('id', 'desc')
            ->get();
        return response()->json($comments);
    }

    public function add_comment(Request $request)
    {
        $request->validate([
            'quiz_id' => 'required|integer',
            'comment' => 'required|string|max:300'
        ]);

        if (! Auth::user()) {
            return response()->json(['error' => 'Comment option is only available for logged in users'], 400);
        }

        $user_id = Auth::user()->id;
        $comment = Comment::create([
            'quiz_id' => $request['quiz_id'],
            'user_id' => $user_id,
            'content' => $request['comment']
        ]);
        return response()->json([
            'message' => 'Comment added successfully',
            'comment' => $comment
        ], 201);
    }

    public function delete_comment($comment_id)
    {
        if (! Auth::user()) {
            return response()->json(['error' => 'Delete comment option is only available for logged in users']);
        }

        $comment = Comment::find($comment_id);

        if ($comment && $comment->user_id === Auth::id()) {
            $comment->delete();
            return response()->json([
                'message' => 'Comment deleted successfully',
            ]);
        }

        return response()->json(['error' => 'You do not have permission to delete this comment.']);
    }

    public function do_update_user_grade($action)
    {
        switch ($action) {
            case 'quiz_play':
                $act_points = 2;
                break;
            case 'quiz_reaction':
                $act_points = 1;
                break;
            case 'quiz_rating':
                $act_points = 3;
                break;
            case 'quiz_comment':
                $act_points = 2;
                break;
            case 'quiz_creation':
                $act_points = 5;
                break;
            case 'blog_creation':
                $act_points = 5;
                break;
            case 'blog_comment':
                $act_points = 2;
                break;
            default:
                break;
        }
        $user_id = Auth::user()->id;
        $user_data = UserDetail::select('activity_points', 'grade')
            ->where('user_id', $user_id)
            ->first();

        $activity_points = $user_data->activity_points;
        $user_grade = $user_data->grade;

        $activity_points += $act_points;
        if (GeneralController::get_activity_points_by_grade($user_grade + 1) <= $activity_points) {
            $user_grade++;
        }
        UserDetail::where('user_id', $user_id)
            ->update([
                'activity_points' => $activity_points,
                'grade'           => $user_grade
            ]);
    }
}
