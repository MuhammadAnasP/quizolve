<?php

namespace App\Http\Controllers;

use App\Models\Answer;
use App\Models\Category;
use App\Models\Comment;
use App\Models\Question;
use App\Models\Quiz;
use App\Models\Rating;
use App\Models\Reaction;
use App\Models\UserDetail;
use App\Models\UserQuizAttempt;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;

require_once app_path('Helpers/Helpers.php');

class QuizController extends Controller
{
    /**
     * Retrieves the latest quizzes.
     *
     * @since    1.0.0
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the latest quizzes.
     */
    public function get_latest()
    {
        $query = Quiz::with('category')
            ->where('private', 0)
            ->where('status', 'published');

        if (Auth::check()) {
            $query->with(['userAttempt' => function ($q) {
                $q->where('user_id', Auth::id());
            }]);
        }

        $latest_quizzes = $query->latest('id')->take(30)->get();

        return response()->json($latest_quizzes);
    }

    /**
     * Retrieves all quizzes.
     *
     * @since    1.0.0
     * @return   \Illuminate\Http\JsonResponse  JSON response containing all quizzes.
     */
    public function get_all()
    {
        $query = Quiz::with('category')
            ->where('private', 0)
            ->where('status', 'published');

        if (Auth::check()) {
            $query->with(['userAttempt' => function ($q) {
                $q->where('user_id', Auth::id());
            }]);
        }

        $all_quizzes = $query->latest('id')->paginate(30);

        return response()->json($all_quizzes);
    }

    /**
     * Retrieves the featured quizzes.
     *
     * @since    1.0.0
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the featured quizzes.
     */
    public function get_featured()
    {
        $query = Quiz::with('category')
            ->where('private', 0)
            ->where('status', 'published')
            ->where('featured', 1);

        if (Auth::check()) {
            $query->with(['userAttempt' => function ($q) {
                $q->where('user_id', Auth::id());
            }]);
        }

        $featured_quizzes = $query->latest('id')->paginate(30);

        return response()->json($featured_quizzes);
    }

    /**
     * Retrieves the quick list of quizzes.
     *
     * @since    1.0.0
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the quick list of quizzes.
     */
    public function get_quick_list()
    {
        $quick_list = Quiz::where('private', 0)->where('status', 'published')->latest('id')->take(10)->get();
        return response()->json($quick_list);
    }

    /**
     * Retrieves the random quiz details.
     *
     * @since    1.0.0
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the random quiz details.
     */
    public function random_quiz()
    {
        if (Auth::user()) {
            $user_id = Auth::user()->id;

            $random_quiz = Quiz::whereNotIn('id', function ($query) use ($user_id) {
                $query->select('quiz_id')->from('user_quiz_attempts')->where('user_id', $user_id);
            })->where('status', 'published')->where('private', 0)->inRandomOrder()->select('display_id', 'title')->first();

            if (!$random_quiz) {
                $random_quiz = Quiz::where('status', 'published')
                    ->where('private', 0)
                    ->inRandomOrder()
                    ->select('display_id', 'title')
                    ->first();
            }

            return response()->json($random_quiz);
        }
    }

    /**
     * Create quiz.
     *
     * @since    1.0.0
     * @param    \Illuminate\Http\Request   $request    The request object containing user input.
     * @return   \Illuminate\Http\JsonResponse          JSON response containing the quiz creation status and id.
     */
    public function create(Request $request)
    {
        $quiz_basic_data = $request->validate([
            'title'         => 'required|string|max:255',
            'category_id'   => 'required',
            'type'          => 'required|string|in:guess_and_type,multiple_options',
            'options_count' => 'required_if:type,multiple_options'
        ], [
            'category_id.required'      => 'The category field is required',
            'options_count.required_if' => 'The options count field is required when type is Multiple options.'
        ]);

        $quiz_other_details = [
            'user_id'                => Auth::user()->id,
            'description'            => '',
            'max_attempts'           => -1,
            'time'                   => '',
            'rich_question'          => $request['rich_question'] ? true : false,
            'shuffle_question'       => false,
            'level_one'              => false,
            'level_two'              => false,
            'level_three'            => false,
            'level_four'             => false,
            'points_eligibility'     => false,
            'points_level_one'       => get_quiz_level_points('one'),
            'points_level_two'       => get_quiz_level_points('two'),
            'points_level_three'     => get_quiz_level_points('three'),
            'points_level_four'      => get_quiz_level_points('four'),
            'points_drop_percentage' => 100,
            'featured'               => false,
            'private'                => false,
            'hide_results'           => false,
            'locked'                 => false,
            'plays'                  => 0,
            'status'                 => 'draft',
            'configuration'          => null,
            'tags'                   => ''
        ];

        $quiz_data = array_merge($quiz_basic_data, $quiz_other_details);
        $quiz_id = Quiz::create($quiz_data)->display_id;
        do_update_user_grade('quiz_creation');

        return response()->json([
            'status'  => 'success',
            'message' => 'Quiz created successfully.',
            'quiz_id' => $quiz_id
        ], 201);
    }

    /**
     * Load quiz details for edit page.
     *
     * @since    1.0.0
     * @param    int    $display_id             The display ID of the quiz to be loaded for editing.
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the quiz details.
     */
    public function edit($display_id)
    {
        $quiz_details = Quiz::with(['question', 'subcategory'])->where('display_id', $display_id)->firstOrFail();

        $data = [
            'categories'   => Category::all(),
            'quiz_details' => $quiz_details
        ];

        return response()->json($data);
    }

    /**
     * Edit quiz.
     *
     * @since    1.0.0
     * @param    int                        $display_id     The display ID of the quiz to be edited.
     * @param    \Illuminate\Http\Request   $request        The request object containing user input.
     * @return   \Illuminate\Http\JsonResponse              JSON response containing the updation status.
     */
    public function do_edit($display_id, Request $request)
    {
        if (empty($display_id)) {
            return;
        }

        $is_draft = isset($request['draft_quiz']);

        $quiz = Quiz::where('display_id', $display_id)->firstOrFail();
        $quiz_id = $quiz->id;

        if (!Auth::user()->admin && $quiz->user_id !== Auth::user()->id) {
            return;
        }

        $quiz_details = [
            'category_id'            => $request['category_id'],
            'title'                  => $request['title'],
            'description'            => ! empty($request['description']) ? $request['description'] : '',
            'max_attempts'           => ! empty($request['max_attempts']) ? $request['max_attempts'] : -1,
            'time'                   => ! empty($request['time']) ? $request['time'] : '',
            'shuffle_question'       => $request['shuffle_question'] ? true : false,
            'level_one'              => $request['level_one'] ? true : false,
            'level_two'              => $request['level_two'] ? true : false,
            'level_three'            => $request['level_three'] ? true : false,
            'level_four'             => $request['level_four'] ? true : false,
            'points_eligibility'     => $request['points_eligibility'] ? true : false,
            'points_level_one'       => ! empty($request['points_level_one']) ? $request['points_level_one'] : 0,
            'points_level_two'       => ! empty($request['points_level_two']) ? $request['points_level_two'] : 0,
            'points_level_three'     => ! empty($request['points_level_three']) ? $request['points_level_three'] : 0,
            'points_level_four'      => ! empty($request['points_level_four']) ? $request['points_level_four'] : 0,
            'points_drop_percentage' => ! empty($request['points_drop_percentage']) ? $request['points_drop_percentage'] : 0,
            'featured'               => $request['featured'] ? true : false,
            'private'                => $request['private'] ? true : false,
            'hide_results'           => $request['hide_results'] ? true : false,
            'status'                 => $is_draft ? 'draft' : (Auth::user()->admin ? 'published' : 'published'),
            'configuration'          => $request['configuration'] ? json_encode($request['configuration']) : null,
            'tags'                   => ! empty($request['tags']) ? $request['tags'] : '',
        ];

        $quiz->update($quiz_details);

        if ($request->has('subcategories')) {
            $quiz->subcategory()->sync($request['subcategories']);
        }

        $question_data = $updated_questions = [];
        $question_og_list = Question::where('quiz_id', $quiz_id)->pluck('id');

        if ($quiz->type) {
            $quiz_type = $quiz->type;
            $display_order = 1;

            if ('multiple_options' === $quiz_type) {
                $mto_request = $request['mto_data'];
                if ($mto_request['questions']) {
                    foreach ($mto_request['questions'] as $mto_question) {
                        $content = [];
                        foreach ($mto_question['content'] as $mto_answer) {
                            if (! empty($mto_answer)) {
                                $content[] = [
                                    'label'      => $mto_answer['label'],
                                    'value'      => uniqid(),
                                    'is_correct' => $mto_answer['is_correct']
                                ];
                            }
                        }
                        if (! empty($mto_question['id'])) {
                            $updated_questions[] = $mto_question['id'];
                            $question_obj = Question::find($mto_question['id']);
                            if ($question_obj) {
                                $question_data = [
                                    'title'         => $mto_question['title'],
                                    'content'       => json_encode($content),
                                    'display_order' => $display_order
                                ];
                                $question_obj->update($question_data);
                            }
                        } else {
                            $question_data = [
                                'quiz_id'       => $quiz_id,
                                'title'         => $mto_question['title'],
                                'content'       => json_encode($content),
                                'display_order' => $display_order
                            ];
                            Question::create($question_data);
                        }
                        $display_order++;
                    }
                    $updated_questions = collect($updated_questions);
                    $deleted_questions = $question_og_list->diff($updated_questions)->values()->toArray();
                    if (! empty($deleted_questions)) {
                        foreach ($deleted_questions as $deleted_question_id) {
                            DB::table('questions')->where('id', $deleted_question_id)->delete();
                        }
                    }
                } else {
                    DB::table('questions')->where('quiz_id', $quiz_id)->delete();
                }
            } else if ('items_pick' === $quiz_type) {
                $ip_request = $request['ip_data'];
                if ($ip_request['questions']) {
                    foreach ($ip_request['questions'] as $ip_question) {
                        if (! empty($ip_question['id'])) {
                            $updated_questions[] = $ip_question['id'];
                            $question_obj = Question::find($ip_question['id']);
                            if ($question_obj) {
                                $question_data = [
                                    'title'         => $ip_question['title'],
                                    'content'       => $ip_question['content'],
                                    'display_order' => $display_order
                                ];
                                $question_obj->update($question_data);
                            }
                        } else {
                            $question_data = [
                                'quiz_id'       => $quiz_id,
                                'title'         => $ip_question['title'],
                                'content'       => $ip_question['content'],
                                'display_order' => $display_order
                            ];
                            Question::create($question_data);
                        }
                        $display_order++;
                    }
                    $updated_questions = collect($updated_questions);
                    $deleted_questions = $question_og_list->diff($updated_questions)->values()->toArray();
                    if (! empty($deleted_questions)) {
                        foreach ($deleted_questions as $deleted_question_id) {
                            DB::table('questions')->where('id', $deleted_question_id)->delete();
                        }
                    }
                } else {
                    DB::table('questions')->where('quiz_id', $quiz_id)->delete();
                }
            } else if ('guess_and_type' === $quiz_type) {
                $gat_request = $request['gat_data'];
                if ($gat_request['questions']) {
                    foreach ($gat_request['questions'] as $gat_question) {
                        if (! empty($gat_question['id'])) {
                            $updated_questions[] = $gat_question['id'];
                            $question_obj = Question::find($gat_question['id']);
                            if ($question_obj) {
                                $question_data = [
                                    'title'         => $gat_question['title'],
                                    'content'       => json_encode($gat_question['content']),
                                    'display_order' => $display_order
                                ];
                                $question_obj->update($question_data);
                            }
                        } else {
                            $question_data = [
                                'quiz_id'       => $quiz_id,
                                'title'         => $gat_question['title'],
                                'content'       => json_encode($gat_question['content']),
                                'display_order' => $display_order
                            ];
                            Question::create($question_data);
                        }
                        $display_order++;
                    }
                    $updated_questions = collect($updated_questions);
                    $deleted_questions = $question_og_list->diff($updated_questions)->values()->toArray();
                    if (! empty($deleted_questions)) {
                        foreach ($deleted_questions as $deleted_question_id) {
                            DB::table('questions')->where('id', $deleted_question_id)->delete();
                        }
                    }
                } else {
                    DB::table('questions')->where('quiz_id', $quiz_id)->delete();
                }
            }
        }

        return response()->json([
            'status'  => 'success',
            'message' => 'Quiz updated successfully.'
        ], 201);
    }

    /**
     * Lock or unlock quiz.
     *
     * @since    1.0.0
     * @param    int                        $display_id     The display ID of the quiz to be locked or unlocked.
     * @param    \Illuminate\Http\Request   $request        The request object containing user input.
     * @return   \Illuminate\Http\JsonResponse              JSON response containing the updation status.
     */
    public function do_lock_or_unlock($display_id, Request $request)
    {
        $quiz = Quiz::with(['user', 'category', 'question', 'reactions', 'subcategory'])
            ->where('display_id', $display_id)
            ->select('id', 'user_id')
            ->first();

        if ($quiz->user_id !== Auth::user()->id) {
            return;
        }

        $quiz->update(['locked' => $request['flag']]);

        return response()->json([
            'status'  => 'success',
            'message' => 'Quiz lock unlock status successfully.'
        ], 201);
    }

    /**
     * Load quiz details for play page.
     *
     * @since    1.0.0
     * @param    int    $display_id             The display ID of the quiz to be played.
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the quiz details.
     */
    public function play_quiz($display_id)
    {
        $quiz_details = Quiz::with(['user', 'category', 'question', 'reactions', 'subcategory'])
            ->where('display_id', $display_id)
            ->where('status', '<>', 'draft')
            ->first();

        if (!$quiz_details) {
            return response()->json(['error' => 'Invalid quiz.'], 400);
        }

        $quiz_id = $quiz_details->id;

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

        $self_rating = $points_credited_attempts_count = $attempts_count = 0;
        $user_preference = '';
        $max_attempted = false;
        if (Auth::user()) {
            $user_id = Auth::user()->id;
            $self_rating = Rating::where('quiz_id', $quiz_id)->where('user_id', $user_id)->value('rating');
            $user_preference = UserDetail::where('user_id', $user_id)->value('preference');

            $attempt_data = UserQuizAttempt::where('user_id', $user_id)->where('quiz_id', $quiz_id)->select('attempts', 'points_credited_attempts')->first();
            if ($attempt_data) {
                $attempts_count = $attempt_data->attempts;
                $points_credited_attempts_count = $attempt_data->points_credited_attempts;
            }
            if (-1 !== $quiz_details['max_attempts']) {
                if ($attempts_count >= $quiz_details['max_attempts']) {
                    $max_attempted = true;
                }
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

        $related_quizzes = collect();
        $tags = [];

        if (!empty($quiz_details->tags)) {
            $tags = array_filter(array_map('trim', preg_split('/\s*\|\s*/', $quiz_details->tags)));
        }

        $subcategory_ids = $quiz_details->subcategory->isNotEmpty()
            ? $quiz_details->subcategory->pluck('id')->toArray()
            : [];

        if (!empty($subcategory_ids) || !empty($tags)) {
            $related_quizzes = Quiz::query()
                ->where('id', '!=', $quiz_id)
                ->where('private', 0)
                ->where('status', 'published')
                ->where(function ($query) use ($subcategory_ids, $tags) {
                    if (!empty($subcategory_ids)) {
                        $query->orWhereHas('subcategory', function ($q) use ($subcategory_ids) {
                            $q->whereIn('subcategories.id', $subcategory_ids);
                        });
                    }

                    if (!empty($tags)) {
                        $query->orWhere(function ($tagQuery) use ($tags) {
                            foreach ($tags as $tag) {
                                $tag = trim($tag);
                                $tagQuery->orWhere(function ($subQuery) use ($tag) {
                                    $subQuery->where('tags', 'like', "$tag")
                                        ->orWhere('tags', 'like', "$tag |%")
                                        ->orWhere('tags', 'like', "%| $tag")
                                        ->orWhere('tags', 'like', "%| $tag |%");
                                });
                            }
                        });
                    }
                })
                ->inRandomOrder()
                ->take(10)
                ->get();
        }

        $excluded_ids = $related_quizzes->pluck('id')->toArray();
        $excluded_ids[] = $quiz_id;

        $category_quizzes = Quiz::query()
            ->where('id', '!=', $quiz_id)
            ->where('private', 0)
            ->where('status', 'published')
            ->where('category_id', $quiz_details['category_id'])
            ->whereNotIn('id', $excluded_ids)
            ->inRandomOrder()
            ->take(10)
            ->get();

        $data = [
            'quiz_details'        => $quiz_details,
            'user_preference'     => $user_preference,
            'pc_attempts_count'   => $points_credited_attempts_count,
            'max_attempted'       => $max_attempted,
            'reaction'            => $reaction,
            'rating'              => $rating,
            'related_quizzes'     => $related_quizzes,
            'category_quizzes'    => $category_quizzes
        ];
        return response()->json($data);
    }

    /**
     * Submit the results after playing the quiz.
     *
     * @since    1.0.0
     * @param    int                        $display_id     The display ID of the quiz for which the result will be submitted after playing.
     * @param    \Illuminate\Http\Request   $request        The request object containing user input.
     * @return   \Illuminate\Http\JsonResponse              JSON response containing the result details and submission status.
     */
    public function do_submit_quiz_results($display_id, Request $request)
    {
        if (empty($display_id)) {
            return response()->json(['error' => 'Quiz Id should not be empty.'], 400);
        }

        $answer_content = $request->validate([
            'user_score'       => 'required',
            'total_score'      => 'required',
            'user_time'        => 'required',
            'user_time_ms'     => 'required',
            'total_time'       => 'required',
            'result'           => 'required',
            'display_order'    => 'required',
            'difficulty_level' => 'required|in:level_one,level_two,level_three,level_four'
        ]);

        $answer_content['time_increased'] = $is_time_increased = $request['time_increased'];

        $quiz = Quiz::where('display_id', $display_id)->firstOrFail();
        $quiz_id = $quiz->id;

        if ('multiple_options' === $quiz->type) {
            $answer_content['answers'] = $request['answers'];
        }

        $level_points_key = 'points_' . $answer_content['difficulty_level'];
        $level_points = $quiz->$level_points_key;
        $user_score = $answer_content['user_score'];
        $total_score = $answer_content['total_score'];

        unset($answer_content['difficulty_level']);

        if (Auth::user() && Auth::user()->id === $quiz->user_id) {
            return response()->json([
                'status'  => 'success',
                'message' => 'Quiz results submitted successfully.',
                'data'    => [
                    'points'   => 0,
                    'level'    => 0,
                    'level_up' => 0
                ]
            ], 201);
        }

        try {
            $user_points = $user_level = $points_credited = 0;
            $level_up = false;

            Quiz::where('id', $quiz_id)->increment('plays');

            if (Auth::user()) {
                $user_id = Auth::user()->id;

                if ($quiz->points_eligibility) {

                    $attempts_count = UserQuizAttempt::where('user_id', $user_id)->where('quiz_id', $quiz_id)->value('points_credited_attempts') ?? 0;

                    $level_points = $level_points - ($level_points * $quiz->points_drop_percentage * $attempts_count / 100);

                    if (0 < $level_points && !$is_time_increased) {
                        $user_points = $points_credited = round($level_points * $user_score / $total_score, 2);

                        $user_data = UserDetail::select('points', 'level')
                            ->where('user_id', $user_id)
                            ->first();
                        $current_points = $user_data->points;
                        $user_level = $user_data->level;

                        $user_points += $current_points;

                        if (get_points_by_level($user_level + 1) <= $user_points) {
                            $user_level++;
                            $level_up = true;
                        }

                        UserDetail::where('user_id', $user_id)
                            ->update([
                                'points'   => $user_points,
                                'level'    => $user_level
                            ]);
                    }

                    $attempt = UserQuizAttempt::firstOrNew([
                        'user_id' => $user_id,
                        'quiz_id' => $quiz_id,
                    ]);

                    if ($attempt->exists) {
                        $attempt->increment('attempts');
                        $attempt->increment('points_credited_attempts');
                    } else {
                        $attempt->attempts = 1;
                        $attempt->points_credited_attempts = 1;
                        $attempt->save();
                    }
                } else {
                    $attempt = UserQuizAttempt::firstOrNew([
                        'user_id' => $user_id,
                        'quiz_id' => $quiz_id,
                    ]);

                    if ($attempt->exists) {
                        $attempt->increment('attempts');
                    } else {
                        $attempt->attempts = 1;
                        $attempt->points_credited_attempts = 0;
                        $attempt->save();
                    }
                }

                do_update_user_grade('quiz_play');
            }

            $difficulty_level = $request['difficulty_level'];
            $answer_data = [
                'user_id'         => Auth::user() ? Auth::user()->id : 0,
                'quiz_id'         => $quiz_id,
                'level'           => $difficulty_level,
                'points_credited' => $points_credited,
                'content'         => json_encode($answer_content)
            ];

            Answer::create($answer_data);

            $result = $answer_content['result'];
            if ($result) {
                switch ($quiz->type) {

                    case 'multiple_options':
                    case 'guess_and_type':

                        foreach ($result as $question_id => $value) {
                            $correctAttempt = $value === 'true' ? 1 : 0;

                            Question::where('id', $question_id)
                                ->update([
                                    'total_attempts' => DB::raw('total_attempts + 1'),
                                    'correct_attempts' => DB::raw("correct_attempts + $correctAttempt"),
                                    "total_attempts_{$difficulty_level}" => DB::raw("total_attempts_{$difficulty_level} + 1"),
                                    "correct_attempts_{$difficulty_level}" => DB::raw("correct_attempts_{$difficulty_level} + $correctAttempt"),
                                ]);
                        }
                        break;

                    case 'items_pick':
                        break;

                    default:
                        break;
                }
            }

            return response()->json([
                'status'  => 'success',
                'message' => 'Quiz results submitted successfully.',
                'data'    => [
                    'points'   => $user_points,
                    'level'    => $user_level,
                    'level_up' => $level_up
                ]
            ], 201);
        } catch (\Exception $e) {
            return response()->json([
                'status'  => 'error',
                'message' => 'An error occurred while submitting quiz results.',
                'error'   => $e->getMessage()
            ], 500);
        }
    }

    /**
     * Fetch the percentage stats of a specific quiz.
     *
     * @since    1.0.0
     * @param    int                        $display_id     The display ID of the quiz for which the percentage stats will be loaded.
     * @param    \Illuminate\Http\Request   $request        The request object containing user input.
     * @return   \Illuminate\Http\JsonResponse              JSON response containing the percentage stats.
     */
    public function get_quiz_stats($display_id, Request $request)
    {
        if (empty($display_id)) {
            return;
        }

        $quiz = Quiz::where('display_id', $display_id)->select('id', 'type', 'configuration')->firstOrFail();
        $quiz_id = $quiz->id;

        $data = [];
        $difficulty_level = $request['difficulty_level'] ? '_' . $request['difficulty_level'] : '';

        $quiz_details = Quiz::select('user_id', 'type')->find($quiz_id);

        if (empty($quiz_details)) {
            return;
        }

        $answer_title = ('guess_and_type' === $quiz->type ? 'Answer' : 'Question');
        $hint = $extra_hint = '';

        if ($quiz->configuration) {
            $config = json_decode($quiz->configuration);
            $hint = $config->is_answer_hint_visible && $config->answer_hint_title ? $config->answer_hint_title : '';
            $answer_title = $config->answer_title ? $config->answer_title : $answer_title;
            $extra_hint = $config->is_answer_extra_hint_visible && $config->answer_extra_hint_title ? $config->answer_extra_hint_title : '';
        }

        if ($hint) {
            $header['hint'] = $hint;
        }

        $header['title'] = $answer_title;

        if ($extra_hint) {
            $header['extra_hint'] = $extra_hint;
        }

        $header['percentage'] = 'Percentage';
        $data['header'] = $header;

        $questions = Question::where('quiz_id', $quiz_id)->orderBy('display_order', 'asc')->get();
        if ($questions->isNotEmpty()) {
            $content = [];

            foreach ($questions as $question) {
                $question_content = json_decode($question->content);

                $content[] = [
                    'hint'        => $hint && isset($question_content->hint) && !empty($question_content->hint) ? $question_content->hint : '',
                    'title'       => $question->title,
                    'extra_hint'  => $extra_hint && isset($question_content->extra_hint) && !empty($question_content->extra_hint) ? $question_content->extra_hint : '',
                    'percentage'  => !empty($question->{'total_attempts' . $difficulty_level}) ?
                        round($question->{'correct_attempts' . $difficulty_level} * 100 / $question->{'total_attempts' . $difficulty_level}, 2)
                        : 0,
                ];
            }

            usort($content, function ($a, $b) {
                return $b['percentage'] <=> $a['percentage'];
            });

            $data['content'] = $content;
        }

        return response()->json($data);
    }

    /**
     * React the quiz by like or dislike.
     *
     * @since    1.0.0
     * @param    int                        $display_id     The display ID of the quiz to be reacted.
     * @param    \Illuminate\Http\Request   $request        The request object containing user input.
     * @return   \Illuminate\Http\JsonResponse              JSON response containing the reaction stats and details.
     */
    public function do_react_quiz($display_id, Request $request)
    {
        if (! Auth::user()) {
            return response()->json(['error' => 'React option is only available for logged in users'], 400);
        }

        $quiz = Quiz::where('display_id', $display_id)->select('id')->firstOrFail();
        $quiz_id = $quiz->id;

        $user_id = Auth::user()->id;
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
            do_update_user_grade('quiz_reaction');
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

    /**
     * Rate the quiz out of five.
     *
     * @since    1.0.0
     * @param    int                        $display_id     The display ID of the quiz to be rated.
     * @param    \Illuminate\Http\Request   $request        The request object containing user input.
     * @return   \Illuminate\Http\JsonResponse              JSON response containing the rating stats and details.
     */
    public function do_rate_quiz($display_id, Request $request)
    {
        if (! Auth::user()) {
            return response()->json(['error' => 'Rating option is only available for logged in users'], 400);
        }

        $quiz = Quiz::where('display_id', $display_id)->select('id')->firstOrFail();
        $quiz_id = $quiz->id;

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

        do_update_user_grade('quiz_rating');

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

    /**
     * Retrieves the total number of comments associated with a specific quiz.
     *
     * @since    1.0.0
     * @param    int    $display_id             The display ID of the quiz for which the comment count needs to be retrieved.
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the quiz comments count.
     */
    public function get_comments_count($display_id)
    {
        $quiz = Quiz::where('display_id', $display_id)->select('id')->firstOrFail();
        $comments_count = Comment::where('quiz_id', $quiz->id)->count();
        return response()->json($comments_count);
    }

    /**
     * Retrieves all comments associated with a specific quiz.
     *
     * @since    1.0.0
     * @param    int    $display_id             The display ID of the quiz for which comments are to be retrieved.
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the quiz comments.
     */
    public function get_comments($display_id)
    {
        $quiz = Quiz::where('display_id', $display_id)->select('id')->firstOrFail();

        $comments = Comment::with(['user.user_detail' => function ($query) {
            $query->select('user_id', 'image');
        }])
            ->select('id', 'content', 'created_at', 'user_id')
            ->where('quiz_id', $quiz->id)
            ->orderBy('id', 'desc')
            ->get();
        return response()->json($comments);
    }

    /**
     * Adds a new comment to a specific quiz.
     *
     * @since    1.0.0
     * @param    int                         $display_id    The display ID of the quiz for which comment is to be added.
     * @param    \Illuminate\Http\Request    $request       The request object containing user input.
     * @return   \Illuminate\Http\JsonResponse              JSON response indicating success or failure.
     */
    public function add_comment($display_id, Request $request)
    {
        $request->validate([
            'comment' => 'required|string|max:300'
        ]);

        if (! Auth::user()) {
            return response()->json(['error' => 'Comment option is only available for logged in users'], 400);
        }

        $quiz = Quiz::where('display_id', $display_id)->select('id')->firstOrFail();

        $user_id = Auth::user()->id;
        $comment = Comment::create([
            'quiz_id' => $quiz->id,
            'user_id' => $user_id,
            'content' => $request['comment']
        ]);

        do_update_user_grade('quiz_comment');

        return response()->json([
            'message' => 'Comment added successfully',
            'comment' => $comment
        ], 201);
    }

    /**
     * Deletes a specific comment from a quiz.
     *
     * @since    1.0.0
     * @param    int    $quiz_id                  The ID of the quiz for which comment is to be deleted.
     * @param    int    $comment_id               The ID of the comment to be deleted.
     * @return   \Illuminate\Http\JsonResponse    JSON response indicating the success or failure.
     */
    public function delete_comment($quiz_id, $comment_id)
    {
        if (! Auth::user()) {
            return response()->json(['error' => 'Delete comment option is only available for logged in users']);
        }

        $comment = Comment::find($comment_id);

        if ($comment && ($comment->user_id === Auth::id() || Auth::user()->admin)) {
            $comment->delete();
            return response()->json([
                'message' => 'Comment deleted successfully',
            ]);
        }

        return response()->json(['error' => 'You do not have permission to delete this comment.']);
    }
}
