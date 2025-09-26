<?php

namespace App\Http\Controllers;

use App\Models\Answer;
use App\Models\Blog;
use App\Models\Comment;
use App\Models\Contact;
use App\Models\Quiz;
use App\Models\Rating;
use App\Models\Reaction;
use App\Models\User;
use App\Models\UserDetail;
use Carbon\Carbon;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;

class AdminController extends Controller
{
    /**
     * Retrieves the data to be displayed in the dashboard of the admin.
     *
     * @since    1.0.0
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the dashboard data.
     */

    public function dashboard()
    {
        $three_days_ago = Carbon::now()->subDays(3);

        $non_draft_quizzes = Quiz::where('status', '!=', 'Draft');
        $non_draft_quiz_ids = $non_draft_quizzes->pluck('id');

        $stats = [
            'quizzes'       => $non_draft_quiz_ids->count(),
            'plays'         => $non_draft_quizzes->sum('plays'),
            'comments'      => Comment::whereIn('quiz_id', $non_draft_quiz_ids)->count(),
            'recent_plays'  => Answer::where('created_at', '>=', $three_days_ago)->count(),
            'new_quizzes'   => Quiz::where('status', '!=', 'Draft')->where('created_at', '>=', $three_days_ago)->count(),
            'featured'      => Quiz::where('featured', 1)->count(),
            'users'         => User::where('admin', 0)->count(),
            'blogs'         => Blog::count(),
            'contacts'      => Contact::count(),
        ];

        $reaction_counts = Reaction::whereIn('quiz_id', $non_draft_quiz_ids)
            ->select('reaction', DB::raw('count(*) as count'))
            ->groupBy('reaction')
            ->pluck('count', 'reaction');

        $stats['likes']    = $reaction_counts->get('like', 0);
        $stats['dislikes'] = $reaction_counts->get('dislike', 0);

        $ratings = Rating::whereIn('quiz_id', $non_draft_quiz_ids)
            ->selectRaw('AVG(rating) as rating, COUNT(*) as count')
            ->first();

        $stats['avg_rating'] = round($ratings?->rating ?? 0, 2);
        $stats['ratings']    = $ratings?->count ?? 0;

        $data = [
            'quizzes' => Quiz::with('user:id,username')
                ->select('id', 'display_id', 'title', 'type', 'status', 'time', 'featured', 'private', 'created_at', 'user_id')
                ->latest()
                ->take(10)
                ->get(),

            'featured' => Quiz::with('user:id,username')
                ->select('id', 'display_id', 'title', 'type', 'status', 'time', 'private', 'created_at', 'user_id')
                ->where('featured', 1)
                ->latest()
                ->take(10)
                ->get(),

            'users' => User::with('user_detail')
                ->latest()
                ->take(10)
                ->get(),

            'blogs' => Blog::with('user:id,username')
                ->select('id', 'title', 'status', 'created_at', 'user_id')
                ->latest()
                ->take(10)
                ->get(),

            'contacts' => Contact::with('user')
                ->latest()
                ->take(10)
                ->get(),

            'quiz_stats' => $stats,
        ];

        return response()->json($data);
    }

    /**
     * Retrieves all the quizzes added in the app.
     *
     * @since    1.0.0
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the quizzes list.
     */
    public function get_quiz_list()
    {
        $data = Quiz::select('id', 'display_id', 'title', 'type', 'status')->latest()->paginate(20);
        return response()->json($data);
    }

    /**
     * Retrieves the data of a specific quiz.
     *
     * @since    1.0.0
     * @param    int    $display_id             The display ID of the quiz for which details are to be displayed.
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the quiz data.
     */
    public function get_quiz_details($display_id)
    {
        $quiz_details = Quiz::where('display_id', $display_id)->firstOrFail();

        $quiz_id = $quiz_details->id;

        $user_plays = Answer::where('quiz_id', $quiz_id)
            ->leftJoin('users', 'answers.user_id', '=', 'users.id')
            ->select(
                'answers.id',
                'answers.level',
                'answers.content',
                'answers.created_at',
                'answers.user_id',
                DB::raw('CASE WHEN answers.user_id = 0 THEN "Guest" ELSE users.username END as username')
            )
            ->latest()
            ->take(10)
            ->get();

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
            'user_plays'   => $user_plays,
            'quiz_stats'   => [
                'plays'      => $quiz_details->plays,
                'likes'      => $likes,
                'dislikes'   => $dislikes,
                'comments'   => $comments,
                'avg_rating' => round($ratings->rating, 2),
                'ratings'    => $ratings->rating_count
            ]
        ];
        return response()->json($data);
    }

    /**
     * Retrieves all the featured quizzes added in the app.
     *
     * @since    1.0.0
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the featured quizzes list.
     */
    public function get_featured()
    {
        $data = Quiz::where('featured', 1)->select('id', 'display_id', 'title', 'type', 'status')->latest()->paginate(20);
        return response()->json($data);
    }

    /**
     * Retrieves all the contacts enquiries.
     *
     * @since    1.0.0
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the contacts enquiry entries.
     */
    public function get_contacts()
    {
        $data = Contact::with('user')->latest()->paginate(20);
        return response()->json($data);
    }

    /**
     * Retrieves all the blogs added in the app.
     *
     * @since    1.0.0
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the blog list.
     */
    public function get_blogs()
    {
        $blogs = Blog::select('id', 'title', 'status')->latest()->paginate(20);
        return response()->json($blogs);
    }
}
