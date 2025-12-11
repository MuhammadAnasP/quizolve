<?php

namespace App\Http\Controllers;

use App\Models\Answer;
use App\Models\Blog;
use App\Models\BlogComment;
use App\Models\Comment;
use App\Models\Contact;
use App\Models\Quiz;
use App\Models\Rating;
use App\Models\Reaction;
use App\Models\User;
use App\Models\UserDetail;
use App\Models\UserQuizAttempt;
use Carbon\Carbon;
use Illuminate\Support\Facades\DB;
use Illuminate\Http\Request;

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
            'quizzes' => Quiz::with('user:id,display_id,username')
                ->select('id', 'display_id', 'title', 'type', 'status', 'time', 'featured', 'private', 'plays', 'created_at', 'user_id')
                ->latest('id')
                ->take(10)
                ->get(),

            'featured' => Quiz::with('user:id,display_id,username')
                ->select('id', 'display_id', 'title', 'type', 'status', 'time', 'private', 'plays', 'created_at', 'user_id')
                ->where('featured', 1)
                ->latest('id')
                ->take(10)
                ->get(),

            'users' => User::with('user_detail')
                ->latest()
                ->take(10)
                ->get(),

            'blogs' => Blog::with('user:id,display_id,username')
                ->select('display_id', 'title', 'status', 'created_at', 'user_id')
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
        $data = Quiz::with('user:id,display_id,username')
            ->select('id', 'display_id', 'title', 'type', 'status', 'time', 'featured', 'private', 'plays', 'created_at', 'user_id')
            ->latest('id')
            ->paginate(20);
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
        $data = Quiz::with('user:id,display_id,username')
            ->where('featured', 1)
            ->select('id', 'display_id', 'title', 'type', 'status', 'time', 'featured', 'private', 'plays', 'created_at', 'user_id')
            ->latest('id')
            ->paginate(20);
        return response()->json($data);
    }

    /**
     * Retrieves all the users added in the app.
     *
     * @since    1.0.0
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the users list.
     */
    public function get_users()
    {
        $data = User::with('user_detail')->latest()->paginate(20);
        return response()->json($data);
    }

    /**
     * Retrieves a specific user details to display in the user edit page.
     *
     * @since    1.0.0
     * @param    int    $display_id             The display ID of the user for which the details are to be viewed.
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the user details.
     */
    public function edit_user($display_id)
    {
        $data = User::with('user_detail')->where('display_id', $display_id)->first();
        return response()->json($data);
    }

    /**
     * Update the details of a specific user.
     *
     * @since    1.0.0
     * @param    int                        $display_id     The display ID of the user to be updated.
     * @param    \Illuminate\Http\Request   $request        The request object containing user input.
     * @return   \Illuminate\Http\JsonResponse              JSON response containing the updation status.
     */
    public function do_edit_user($display_id, Request $request)
    {
        $user = User::where('display_id', $display_id)->first();

        UserDetail::where('user_id', $user->id)
            ->update([
                'description' => $request['description'],
                'gender' => $request['gender'],
                'dob_year' => $request['dob_year'],
                'city' => $request['city'],
                'country' => $request['country'],
                'image' => $request['image'],
            ]);

        $user->update(['username' => $request['username']]);

        return response()->json(['message' => 'User updated successfully.'], 200);
    }

    /**
     * Delete a user.
     *
     * @since    1.0.0
     * @param    int    $display_id             The display ID of the user to be deleted.
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the deletion status.
     */
    public function delete_user($display_id)
    {
        $user = User::where('display_id', $display_id)->first();
        $user_id = $user->id;

        Contact::where('user_id', $user_id)->update(['user_id' => 0]);
        Answer::where('user_id', $user_id)->update(['user_id' => 0]);
        Blog::where('user_id', $user_id)->update(['user_id' => 1]);

        BlogComment::where('user_id', $user_id)->delete();
        Comment::where('user_id', $user_id)->delete();
        UserQuizAttempt::where('user_id', $user_id)->delete();
        UserDetail::where('user_id', $user_id)->delete();
        $user->delete();

        return response()->json(['message' => 'User deleted successfully.'], 200);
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
     * Delete a contact entry.
     *
     * @since    1.0.0
     * @param    int    $contact_id             The ID of the contact entry to be deleted.
     * @return   \Illuminate\Http\JsonResponse  JSON response with contact entry deletion status.
     */
    public function delete_contact($contact_id)
    {
        Contact::where('id', $contact_id)->delete();
        return response()->json(['message' => 'Contact deleted successfully.'], 200);
    }

    /**
     * Retrieves all the blogs added in the app.
     *
     * @since    1.0.0
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the blog list.
     */
    public function get_blogs()
    {
        $data = Blog::with('user:id,display_id,username')
            ->select('display_id', 'title', 'status', 'created_at', 'user_id')
            ->latest()
            ->paginate(20);
        return response()->json($data);
    }

    /**
     * Add or remove a quiz from featured list.
     *
     * @since    1.0.0
     * @param    int    $display_id             The display ID of the quiz to be added or removed from the featured list.
     * @return   \Illuminate\Http\JsonResponse  JSON response with toggle status.
     */
    public function do_toggle_featured_quiz($display_id)
    {
        $quiz = Quiz::where('display_id', $display_id)->firstOrFail();
        $quiz->featured = $quiz->featured == 0 ? 1 : 0;
        $quiz->save();
        return response()->json([
            'message' => 'Quiz featured toggled successfully',
        ]);
    }
}
