<?php

namespace App\Http\Controllers;

use App\Models\Answer;
use App\Models\Blog;
use App\Models\Category;
use App\Models\Comment;
use App\Models\Question;
use App\Models\Quiz;
use App\Models\Rating;
use App\Models\Reaction;
use App\Models\SubCategory;
use App\Models\User;
use App\Models\UserDetail;
use App\Models\UserQuizAttempt;
use App\Notifications\WelcomeEmail;
use Illuminate\Http\Request;
use Illuminate\Support\Carbon;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Mail;
use Illuminate\Support\Facades\Validator;

class UserController extends Controller
{
    /**
     * Retrieves the authentication status of the logged in user.
     *
     * @since    1.0.0
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the authentication status of the user.
     */
    public function do_check_auth_status()
    {
        return response()->json(['authenticated' => Auth::check()]);
    }

    /**
     * Retrieves the registration status of the logged in user.
     *
     * @since    1.0.0
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the registration status of the user.
     */
    public function get_registration_status()
    {
        $user_details_exists = UserDetail::where('user_id', Auth::user()->id)->exists();
        return response()->json($user_details_exists);
    }

    /**
     * Save user details.
     *
     * @since    1.0.0
     * @param    \Illuminate\Http\Request   $request    The request object containing user input.
     * @return   \Illuminate\Http\JsonResponse          JSON response containing the user details.
     */
    public function save_user_details(Request $request)
    {
        $form_data_validated = $request->validate([
            'gender'     => 'required|string|in:male,female',
            'dob_year'   => 'required',
            'city'       => 'required|string',
            'country'    => 'required|string'
        ]);

        $preference = json_encode([
            'categories' => $request['categories'],
            'contribution_stats' => true,
            'participation_stats' => true
        ]);

        $form_data_extra = [
            'user_id'         => Auth::user()->id,
            'description'     => '',
            'preference'      => $preference,
            'points'          => 0,
            'level'           => 1,
            'activity_points' => 1,
            'grade'           => 1,
            'image'           => '/images/avatars/user.png',
            'status'          => 'Active'
        ];

        $form_data = array_merge($form_data_validated, $form_data_extra);

        $user_details = UserDetail::create($form_data);

        $user = User::find(Auth::user()->id);
        $user->notify(new WelcomeEmail($user));

        return response()->json($user_details);
    }

    /**
     * Retrieves the profile details of the logged in user.
     *
     * @since    1.0.0
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the profile details.
     */
    public function my_profile()
    {
        $user_id = Auth::user()->id;
        $user_details = User::with(['user_detail' => function ($query) {
            $query->select('user_id', 'description', 'level', 'grade', 'image', 'points', 'activity_points');
        }])
            ->select('id', 'username', 'email')
            ->where('id', $user_id)
            ->firstOrFail();

        $quiz_ids = Quiz::where('user_id', $user_id)->where('status', 'published')->pluck('id');

        $plays = Quiz::where('user_id', $user_id)->where('status', 'published')->sum('plays');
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

        $participations_plays = UserQuizAttempt::where('user_id', $user_id)->sum('attempts');
        $participations_reactions = Reaction::where('user_id', $user_id)->count('id');
        $participations_comments = Comment::where('user_id', $user_id)->count('id');
        $participations_ratings = Rating::where('user_id', $user_id)->count('id');

        $data = [
            'details'             => $user_details,
            'contributions_stats' => [
                'quizzes'    => count($quiz_ids),
                'plays'      => $plays,
                'likes'      => $likes,
                'dislikes'   => $dislikes,
                'comments'   => $comments,
                'avg_rating' => round($ratings->rating, 2),
                'ratings'    => $ratings->rating_count
            ],
            'participations_stats' => [
                'plays'      => $participations_plays,
                'points'     => $user_details->user_detail->points,
                'act_points' => $user_details->user_detail->activity_points,
                'reactions'  => $participations_reactions,
                'comments'   => $participations_comments,
                'ratings'    => $participations_ratings,
            ]
        ];

        return response()->json($data);
    }

    /**
     * Retrieves the settings details of the logged in user.
     *
     * @since    1.0.0
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the settings details.
     */
    public function settings()
    {
        $user_details = UserDetail::where('user_id', Auth::user()->id)->firstOrFail();

        $preference = html_entity_decode($user_details->preference);
        $preference = json_decode($preference);

        $default_difficulty_level = isset($preference->default_difficulty_level) ? $preference->default_difficulty_level : '';
        $contribution_stats = isset($preference->contribution_stats) ? $preference->contribution_stats : '';
        $participation_stats = isset($preference->participation_stats) ? $preference->participation_stats : '';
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
                'participation_stats'      => $participation_stats,
                'user_categories'          => $user_categories,
                'user_subcategories'       => $user_subcategories
            ],
            'categories'     => Category::all(),
            'latest_quizzes' => Quiz::where('private', 0)->where('status', 'published')->latest('id')->take(10)->get()
        ];
        return response()->json($data);
    }

    /**
     * Saves the settings details of the logged in user.
     *
     * @since    1.0.0
     * @param    \Illuminate\Http\Request    $request    The request object containing user input.
     * @return   \Illuminate\Http\JsonResponse           JSON response containing the settings saving status.
     */
    public function save_settings(Request $request)
    {
        $user_details = UserDetail::where('user_id', Auth::user()->id)->first();
        $is_updated = false;
        $message = '';

        $settings_type = $request['settings_type'];
        if ('basic_details' === $settings_type) {

            $basic_data = $request->validate([
                'description' => 'max:400',
                'gender'      => 'required|string',
                'dob_year'    => 'required|string',
                'city'        => 'required|string|max:50',
                'country'     => 'required|string'
            ], [
                'description.max'   => 'The about me details should not exceed 400 characters.',
                'dob_year.required' => 'The year of birth field is required.'
            ]);

            if ($user_details->update($basic_data)) {
                $is_updated = true;
                $message = 'Basic details updated succcessfully';
            }
        } else if ('preferences' === $settings_type) {

            $preference_data['preference'] = json_encode([
                'default_difficulty_level' => isset($request['default_difficulty_level']) ? $request['default_difficulty_level'] : [],
                'contribution_stats'       => isset($request['contribution_stats']) ? $request['contribution_stats'] : '',
                'participation_stats'      => isset($request['participation_stats']) ? $request['participation_stats'] : '',
                'categories'               => isset($request['user_categories']) ? $request['user_categories'] : [],
                'subcategories'            => isset($request['user_subcategories']) ? $request['user_subcategories'] : []
            ]);
            if ($user_details->update($preference_data)) {
                $is_updated = true;
                $message = 'User preferences updated succcessfully';
            }
        } else if ('password_reset' === $settings_type) {

            $password_data = $request->validate([
                'current_password' => 'required|string',
                'new_password'     => 'required|string|confirmed|min:6',
            ]);

            if (! Hash::check($password_data['current_password'], Auth::user()->password)) {
                $validator = Validator::make([], []);
                $validator->getMessageBag()->add('current_password', 'The current password is incorrect.');

                return response()->json([
                    'status'  => 'error',
                    'errors'  => $validator->errors()
                ], 422);
            }

            if (Auth::user()->update(['password' => Hash::make($password_data['new_password'])])) {
                $is_updated = true;
                $message = 'Password updated succcessfully';
            }
        }
        if ($is_updated) {
            return response()->json([
                'status'  => 'success',
                'message' => $message
            ], 201);
        } else {
            return response()->json([
                'status'  => 'error',
                'message' => 'An error occurred while updating details.'
            ], 500);
        }
    }

    /**
     * Saves the avatar of the logged in user.
     *
     * @since    1.0.0
     * @param    \Illuminate\Http\Request    $request    The request object containing user input.
     * @return   \Illuminate\Http\JsonResponse           JSON response containing the avatar saving status and path.
     */
    public function save_avatar(Request $request)
    {
        try {
            $request->validate([
                'profile_photo' => 'required|image|mimes:jpeg,png,jpg,gif,svg|max:2048',
            ]);

            $user_detail = UserDetail::where('user_id', Auth::user()->id)->first();

            if (!$user_detail) {
                return response()->json([
                    'status' => 'error',
                    'message' => 'User not found',
                    'path' => null
                ], 404);
            }

            $image = $request->file('profile_photo');

            $image_name = uniqid() . '.' . $image->getClientOriginalExtension();

            $image->storeAs('images/user', $image_name, 'public');

            $user_detail->image = '/storage/images/user/' . $image_name;
            $user_detail->save();

            return response()->json([
                'status' => 'success',
                'message' => 'Profile photo uploaded successfully',
                'path' => 'storage/images/user/' . $image_name
            ]);
        } catch (\Illuminate\Validation\ValidationException $e) {
            return response()->json([
                'status' => 'error',
                'message' => $e->getMessage(),
                'path' => null
            ], 400);
        } catch (\Illuminate\Database\QueryException $e) {
            return response()->json([
                'status' => 'error',
                'message' => 'Database error: ' . $e->getMessage(),
                'path' => null
            ], 500);
        } catch (\Exception $e) {
            return response()->json([
                'status' => 'error',
                'message' => 'An unexpected error occurred: ' . $e->getMessage(),
                'path' => null
            ], 500);
        }
    }

    /**
     * Retrieves the profile details of a user.
     *
     * @since    1.0.0
     * @param    int    $display_id             The display ID of the user for which the profie details are to be viewed.
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the profile details.
     */
    public function profile($display_id)
    {
        $user_details = User::select('id', 'display_id', 'username')
            ->with(['user_detail' => function ($query) {
                $query->select('user_id', 'preference', 'points', 'level', 'activity_points', 'image', 'description');
            }])
            ->where('display_id', $display_id)
            ->firstOrFail();

        $user_id = $user_details->id;

        $show_contributions = $show_participations = false;
        if (! empty($user_details->user_detail->preference)) {
            $user_preference = $user_details->user_detail->preference;
            $user_preference = html_entity_decode($user_preference);
            $user_preference = json_decode($user_preference);

            $show_contributions = Auth::user()->admin
                ? true
                : (isset($user_preference->contribution_stats) ? $user_preference->contribution_stats : false);

            $show_participations = Auth::user()->admin
                ? true
                : (isset($user_preference->participation_stats) ? $user_preference->participation_stats : false);
        }

        $quiz_ids = Quiz::where('user_id', $user_id)->where('status', 'published')->pluck('id');

        $plays = Quiz::where('user_id', $user_id)->where('status', 'published')->sum('plays');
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

        $participations_plays = UserQuizAttempt::where('user_id', $user_id)->sum('attempts');
        $participations_reactions = Reaction::where('user_id', $user_id)->count('id');
        $participations_comments = Comment::where('user_id', $user_id)->count('id');
        $participations_ratings = Rating::where('user_id', $user_id)->count('id');

        $data = [
            'user_details'   => $user_details,
            'user_quizzes'   => Quiz::where('user_id', $user_id)->where('private', 0)->where('status', 'published')->select('display_id', 'title', 'type', 'created_at')->latest('id')->take(10)->get(),
            'user_blogs'     => Blog::where('user_id', $user_id)->where('status', 'published')->select('display_id', 'title', 'created_at')->latest()->take(10)->get(),
            'show_contributions'  => $show_contributions,
            'show_participations' => $show_participations,
            'contributions_stats' => [
                'quizzes'    => count($quiz_ids),
                'plays'      => $plays,
                'likes'      => $likes,
                'dislikes'   => $dislikes,
                'comments'   => $comments,
                'avg_rating' => round($ratings->rating, 2),
                'ratings'    => $ratings->rating_count
            ],
            'participations_stats' => [
                'plays'      => $participations_plays,
                'points'     => $user_details->user_detail->points,
                'act_points' => $user_details->user_detail->activity_points,
                'reactions'  => $participations_reactions,
                'comments'   => $participations_comments,
                'ratings'    => $participations_ratings,
            ]
        ];
        return response()->json($data);
    }

    /**
     * Retrieves the handpicked quizzes based on the preferences of the logged in user.
     *
     * @since    1.0.0
     * @param    \Illuminate\Http\Request    $request    The request object containing user input.
     * @return   \Illuminate\Http\JsonResponse           JSON response containing the handpicked quizzes details.
     */
    public function get_handpicked(Request $request)
    {
        $categories = $subcategories = [];
        $user_preference = UserDetail::where('user_id', Auth::user()->id)->value('preference');
        if (! empty($user_preference)) {
            $user_preference = html_entity_decode($user_preference);
            $user_preference = json_decode($user_preference);
            $categories = isset($user_preference->categories) ? $user_preference->categories : [];
            $subcategories = isset($user_preference->subcategories) ? $user_preference->subcategories : [];
        }

        $no_subcategory_matches = false;
        if ('subcategory' === $request['filter']) {
            $quizzes = Quiz::with(['category', 'answer'])->whereHas('subcategory', function ($query) use ($subcategories) {
                $query->whereIn('subcategories.id', $subcategories);
            })
                ->where('status', 'published')->where('private', 0)
                ->with(['userAttempt' => function ($q) {
                    $q->where('user_id', Auth::id());
                }])->paginate(30);

            if ($quizzes->isEmpty()) {
                $no_subcategory_matches = true;
                $quizzes = Quiz::with(['category', 'answer'])
                    ->whereIn('category_id', $categories)
                    ->where('private', 0)
                    ->where('status', 'published')
                    ->with(['userAttempt' => function ($q) {
                        $q->where('user_id', Auth::id());
                    }])->paginate(30);
            }
        } else {
            $quizzes = Quiz::with(['category', 'answer'])
                ->whereIn('category_id', $categories)
                ->where('private', 0)
                ->where('status', 'published')
                ->with(['userAttempt' => function ($q) {
                    $q->where('user_id', Auth::id());
                }])->paginate(30);
        }

        $data = [
            'handpicked_quizzes'     => $quizzes,
            'no_subcategory_matches' => $no_subcategory_matches
        ];

        return response()->json($data);
    }

    /**
     * Retrieves the data to be displayed in the contributions dashboard of the logged in user.
     *
     * @since    1.0.0
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the contributions data.
     */
    public function contributions()
    {
        $quiz_ids = Quiz::where('user_id', Auth::user()->id)->where('status', 'published')->pluck('id');

        $plays = Quiz::where('user_id', Auth::user()->id)->where('status', 'published')->sum('plays');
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
            'user_quizzes' => Auth::user()->quiz()->select('id', 'display_id', 'title', 'type', 'private', 'status')->latest('id')->take(10)->get(),
            'user_blogs'   => Auth::user()->blog()->select('display_id', 'title', 'status')->latest()->take(10)->get(),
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

    /**
     * Retrieves the contributed quizzes list of the logged in user.
     *
     * @since    1.0.0
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the contributed quizzes list.
     */
    public function get_contributed_quiz_list()
    {
        $data = Auth::user()->quiz()->select('id', 'display_id', 'title', 'type', 'private', 'status')->latest('id')->paginate(20);
        return response()->json($data);
    }

    /**
     * Retrieves the data of a specific contributed quiz of the logged in user.
     *
     * @since    1.0.0
     * @param    int    $display_id             The display ID of the quiz for which details are to be displayed.
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the contributed quiz data.
     */
    public function get_contributed_quiz_details($display_id)
    {
        $quiz_details = Quiz::where('display_id', $display_id)->firstOrFail();
        if (!Auth::user()->admin && $quiz_details->user_id !== Auth::id()) {
            abort(404);
        }

        $quiz_id = $quiz_details->id;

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
     * Retrieves the plays list of a specific contributed quiz list.
     *
     * @since    1.0.0
     * @param    \Illuminate\Http\Request   $request    The request object containing user input.
     * @return   \Illuminate\Http\JsonResponse          JSON response containing the contributed quiz play list.
     */
    public function get_contributed_quiz_play_list($display_id, Request $request)
    {
        $quiz_details = Quiz::where('display_id', $display_id)
            ->select('id', 'user_id', 'title', 'level_one', 'level_two', 'level_three', 'level_four', 'private')
            ->firstOrFail();

        if (!Auth::user()->admin && $quiz_details->user_id !== Auth::id()) {
            abort(404);
        }

        $query = Answer::where('quiz_id', $quiz_details->id)
            ->leftJoin('users', 'answers.user_id', '=', 'users.id')
            ->select(
                'answers.id',
                'answers.level',
                'answers.content',
                'answers.created_at',
                'answers.user_id',
                'users.display_id',
                DB::raw('CASE WHEN answers.user_id = 0 THEN "Guest" ELSE users.username END as username')
            );

        if (request()->filled('difficulty')) {
            $query->where('answers.level', request('difficulty'));
        }

        if (request()->filled('user_type')) {
            if (request('user_type') === 'guest') {
                $query->where('answers.user_id', 0);
            } elseif (request('user_type') === 'members') {
                $query->where('answers.user_id', '!=', 0);
            }
        }

        $startDate = request('start_date');
        $endDate = request('end_date');

        if ($startDate && $endDate) {
            $query->whereBetween(DB::raw('DATE(answers.created_at)'), [
                Carbon::parse($startDate)->startOfDay(),
                Carbon::parse($endDate)->endOfDay()
            ]);
        } elseif ($startDate) {
            $query->whereDate('answers.created_at', '>=', Carbon::parse($startDate)->startOfDay());
        } elseif ($endDate) {
            $query->whereDate('answers.created_at', '<=', Carbon::parse($endDate)->endOfDay());
        }

        $default_sort = $quiz_details->private ? 'score_desc' : 'time_desc';
        $sortBy = request('sort_by', $default_sort);

        switch ($sortBy) {
            case 'time_asc':
                $query->orderBy('answers.created_at', 'asc');
                break;

            case 'time_desc':
                $query->orderBy('answers.created_at', 'desc');
                break;

            case 'score_asc':
                $query->orderByRaw("JSON_UNQUOTE(JSON_EXTRACT(content, '$.user_score')) + 0 asc")
                    ->orderByRaw("JSON_UNQUOTE(JSON_EXTRACT(content, '$.user_time_ms')) + 0 desc");
                break;

            case 'score_desc':
                $query->orderByRaw("JSON_UNQUOTE(JSON_EXTRACT(content, '$.user_score')) + 0 desc")
                    ->orderByRaw("JSON_UNQUOTE(JSON_EXTRACT(content, '$.user_time_ms')) + 0 asc");
                break;

            default:
                $query->orderBy('answers.created_at', 'desc');
        }

        $user_plays = (isset($request['type']) && $request['type'] === 'top_list')
            ? $query->take(10)->get()
            : $query->paginate(20);

        return response()->json([
            'quiz_details' => $quiz_details,
            'user_plays' => $user_plays
        ]);
    }

    /**
     * Retrieves the play details of a specific contributed quiz.
     *
     * @since    1.0.0
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the contributed quiz play details.
     */
    public function get_contributed_quiz_play_details($id)
    {
        $answer = Answer::with('quiz')->findOrFail($id);

        if (!Auth::user()->admin && $answer->quiz->user_id !== Auth::id()) {
            abort(404);
        }

        $content = json_decode($answer->content, true);

        $user = null;
        if (!empty($answer->user_id)) {
            $user = User::where('id', $answer->user_id)->select('display_id', 'username')->first();
        }

        if (!isset($content['result']) || !is_array($content['result'])) {
            return response()->json(['error' => 'Invalid answer content format.'], 422);
        }

        $questionResults = [];
        switch ($answer->quiz->type) {
            case 'multiple_options':
                $questionIds = $content['display_order'] ?? array_keys($content['result']);
                $questions = Question::whereIn('id', $questionIds)->get()->keyBy('id');

                foreach ($questionIds as $qid) {
                    $question = $questions->get($qid);
                    if ($question) {
                        $questionResults[] = [
                            'id' => $question->id,
                            'title' => $question->title,
                            'content' => json_decode($question->content, true),
                            'is_correct' => $content['result'][$qid] === 'true',
                            'answer' => isset($content['answers'][$qid]) && ! empty($content['answers'][$qid]) ? $content['answers'][$qid] : ''
                        ];
                    }
                }
                break;
            case 'guess_and_type':
                $questionIds = $content['display_order'] ?? array_keys($content['result']);
                $questions = Question::whereIn('id', $questionIds)->get()->keyBy('id');

                foreach ($questionIds as $qid) {
                    $question = $questions->get($qid);
                    if ($question) {
                        $questionResults[] = [
                            'title' => $question->title,
                            'is_correct' => $content['result'][$qid] === 'true'
                        ];
                    }
                }
                break;
            case 'items_pick':
                break;
            default:
                return response()->json(['error' => 'Invalid quiz.'], 422);
                break;
        }

        return response()->json([
            'answer' => [
                'id' => $answer->id,
                'user_id' => $answer->user_id,
                'quiz_id' => $answer->quiz_id,
                'level' => $answer->level,
                'points_credited' => $answer->points_credited,
                'created_at' => $answer->created_at,
                'content_summary' => [
                    'user_score' => $content['user_score'] ?? null,
                    'total_score' => $content['total_score'] ?? null,
                    'user_time' => $content['user_time'] ?? null,
                    'total_time' => $content['total_time'] ?? null,
                    'time_increased' => $content['time_increased']
                ],
            ],
            'quiz' => $answer->quiz,
            'questions' => $questionResults,
            'user' => $user
        ]);
    }

    /**
     * Retrieves the data to be displayed in the participations dashboard of the logged in user.
     *
     * @since    1.0.0
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the participations data.
     */
    public function participations()
    {
        $user_id = Auth::id();

        $quizzes = UserQuizAttempt::where('user_id', $user_id)
            ->select('quiz_id')
            ->distinct()
            ->count();

        $plays = UserQuizAttempt::where('user_id', $user_id)->sum('attempts');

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

        $user_plays = Answer::where('user_id', $user_id)
            ->whereHas('quiz', function ($q) {
                $q->where(function ($q2) {
                    $q2->where('private', 0)
                        ->orWhere('locked', 1);
                });
            })
            ->with(['quiz'])
            ->select('id', 'level', 'content', 'created_at', 'quiz_id')
            ->latest()
            ->take(10)
            ->get();

        $data = [
            'user_plays' => $user_plays,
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

    /**
     * Retrieves the participated plays list of the logged in user.
     *
     * @since    1.0.0
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the participated plays list.
     */
    public function get_participated_play_list()
    {
        $data = Answer::where('user_id', Auth::id())
            ->whereHas('quiz', function ($q) {
                $q->where(function ($q2) {
                    $q2->where('private', false)
                        ->orWhere('locked', true);
                });
            })
            ->with(['quiz'])
            ->select('id', 'level', 'content', 'created_at', 'quiz_id')
            ->latest()
            ->paginate(20);

        return response()->json($data);
    }

    /**
     * Retrieves the participated plays details of the logged in user.
     *
     * @since    1.0.0
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the participated plays details.
     */
    public function get_participated_play_details($id)
    {
        $answer = Answer::with('quiz')->findOrFail($id);

        if ($answer->quiz->private && ! $answer->quiz->locked) {
            return response()->json([
                'error' => 'Details for this quiz attempt will be available once the quiz is concluded.'
            ], 403);
        }

        $content = json_decode($answer->content, true);

        if (!isset($content['result']) || !is_array($content['result'])) {
            return response()->json(['error' => 'Invalid answer content format.'], 422);
        }

        $questionResults = [];
        switch ($answer->quiz->type) {
            case 'multiple_options':
                $questionIds = $content['display_order'] ?? array_keys($content['result']);
                $questions = Question::whereIn('id', $questionIds)->get()->keyBy('id');

                foreach ($questionIds as $qid) {
                    $question = $questions->get($qid);
                    if ($question) {
                        $questionResults[] = [
                            'id' => $question->id,
                            'title' => $question->title,
                            'content' => json_decode($question->content, true),
                            'is_correct' => $content['result'][$qid] === 'true',
                            'answer' => isset($content['answers'][$qid]) && ! empty($content['answers'][$qid]) ? $content['answers'][$qid] : ''
                        ];
                    }
                }
                break;
            case 'guess_and_type':
                $questionIds = $content['display_order'] ?? array_keys($content['result']);
                $questions = Question::whereIn('id', $questionIds)->get()->keyBy('id');

                foreach ($questionIds as $qid) {
                    $question = $questions->get($qid);
                    if ($question) {
                        $questionResults[] = [
                            'title' => $question->title,
                            'is_correct' => $content['result'][$qid] === 'true'
                        ];
                    }
                }
                break;
            case 'items_pick':
                break;
            default:
                return response()->json(['error' => 'Invalid quiz.'], 422);
                break;
        }

        return response()->json([
            'answer' => [
                'id' => $answer->id,
                'user_id' => $answer->user_id,
                'quiz_id' => $answer->quiz_id,
                'level' => $answer->level,
                'points_credited' => $answer->points_credited,
                'created_at' => $answer->created_at,
                'content_summary' => [
                    'user_score' => $content['user_score'] ?? null,
                    'total_score' => $content['total_score'] ?? null,
                    'user_time' => $content['user_time'] ?? null,
                    'total_time' => $content['total_time'] ?? null,
                    'time_increased' => $content['time_increased']
                ],
            ],
            'quiz' => $answer->quiz,
            'questions' => $questionResults,
        ]);
    }
}
