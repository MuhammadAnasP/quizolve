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

        $latest_quizzes = $query->latest()->take(30)->get();

        return response()->json($latest_quizzes);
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

        $featured_quizzes = $query->latest()->paginate(30);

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
        $quick_list = Quiz::where('private', 0)->where('status', 'published')->latest()->take(10)->get();
        return response()->json($quick_list);
    }

    /**
     * Retrieves the random quiz details.
     *
     * @since    1.0.0
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the ramdom quiz details.
     */
    public function random_quiz()
    {
        if (Auth::user()) {
            $user_id = Auth::user()->id;

            $random_quiz = Quiz::whereNotIn('id', function ($query) use ($user_id) {
                $query->select('quiz_id')->from('answers')->where('user_id', $user_id);
            })->where('status', 'published')->where('private', 0)->inRandomOrder()->select('display_id', 'title')->first();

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
            'type'          => 'required|string',
            'options_count' => 'required_if:type,multiple_options'
        ], [
            'category_id.required'      => 'The category field is required',
            'options_count.required_if' => 'The options count field is required when type is Multiple options.'
        ]);

        $quiz_type = $quiz_basic_data['type'];
        $quiz_other_details = [
            'user_id'                => Auth::user()->id,
            'description'            => '',
            'max_attempts'           => -1,
            'time'                   => '',
            'mc_rich_question'       => $request['mc_rich_question'] ? true : false,
            'shuffle_question'       => false,
            'easy'                   => false,
            'medium'                 => false,
            'hard'                   => false,
            'expert'                 => false,
            'points_eligibility'     => false,
            'points_easy'            => $this->get_quiz_points($quiz_type, 'easy'),
            'points_medium'          => $this->get_quiz_points($quiz_type, 'medium'),
            'points_hard'            => $this->get_quiz_points($quiz_type, 'hard'),
            'points_expert'          => $this->get_quiz_points($quiz_type, 'expert'),
            'points_drop_percentage' => 100,
            'featured'               => false,
            'private'                => false,
            'plays'                  => 0,
            'status'                 => 'draft',
            'tags'                   => ''
        ];

        $quiz_data = array_merge($quiz_basic_data, $quiz_other_details);
        $quiz_id = Quiz::create($quiz_data)->display_id;
        $this->do_update_user_grade('quiz_creation');

        return response()->json([
            'status'  => 'success',
            'message' => 'Quiz created successfully.',
            'quiz_id' => $quiz_id
        ], 201);
    }

    public function edit($display_id)
    {
        $quiz_details = Quiz::with(['question', 'subcategory'])->where('display_id', $display_id)->firstOrFail();
        // if (! $quiz_details) {
        //     abort(404, 'Quiz not found');
        // }

        $data = [
            'categories'   => Category::all(),
            'quiz_details' => $quiz_details
        ];

        return response()->json($data);
    }

    public function do_edit($display_id, Request $request)
    {
        if (empty($display_id)) {
            return;
        }

        $is_draft = isset($request['draft_quiz']);

        $quiz = Quiz::where('display_id', $display_id)->firstOrFail();
        $quiz_id = $quiz->id;

        if ($quiz->user_id !== Auth::user()->id) {
            return;
        }

        $quiz_details = [
            'category_id'            => $request['category_id'],
            'title'                  => $request['title'],
            'description'            => ! empty($request['description']) ? $request['description'] : '',
            'max_attempts'           => ! empty($request['max_attempts']) ? $request['max_attempts'] : -1,
            'time'                   => ! empty($request['time']) ? $request['time'] : '',
            'shuffle_question'       => $request['shuffle_question'] ? true : false,
            'easy'                   => $request['easy'] ? true : false,
            'medium'                 => $request['medium'] ? true : false,
            'hard'                   => $request['hard'] ? true : false,
            'expert'                 => $request['expert'] ? true : false,
            'points_eligibility'     => $request['points_eligibility'] ? true : false,
            'points_easy'            => ! empty($request['points_easy']) ? $request['points_easy'] : 0,
            'points_medium'          => ! empty($request['points_medium']) ? $request['points_medium'] : 0,
            'points_hard'            => ! empty($request['points_hard']) ? $request['points_hard'] : 0,
            'points_expert'          => ! empty($request['points_expert']) ? $request['points_expert'] : 0,
            'points_drop_percentage' => ! empty($request['points_drop_percentage']) ? $request['points_drop_percentage'] : 0,
            'private'                => $request['private'] ? true : false,
            'status'                 => $is_draft ? 'draft' : (Auth::user()->admin ? 'published' : 'pending'),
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
                                    'title'   => $mto_question['title'],
                                    'content' => json_encode($content)
                                ];
                                $question_obj->update($question_data);
                            }
                        } else {
                            $question_data = [
                                'quiz_id' => $quiz_id,
                                'title'   => $mto_question['title'],
                                'content' => json_encode($content)
                            ];
                            Question::create($question_data);
                        }
                    }
                    $updated_questions = collect($updated_questions);
                    $deleted_questions = $question_og_list->diff($updated_questions)->values()->toArray();
                    if (!empty($deleted_questions)) {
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
                                    'title'   => $ip_question['title'],
                                    'content' => $ip_question['content']
                                ];
                                $question_obj->update($question_data);
                            }
                        } else {
                            $question_data = [
                                'quiz_id' => $quiz_id,
                                'title'   => $ip_question['title'],
                                'content' => $ip_question['content']
                            ];
                            Question::create($question_data);
                        }
                    }
                    $updated_questions = collect($updated_questions);
                    $deleted_questions = $question_og_list->diff($updated_questions)->values()->toArray();
                    if (!empty($deleted_questions)) {
                        foreach ($deleted_questions as $deleted_question_id) {
                            DB::table('questions')->where('id', $deleted_question_id)->delete();
                        }
                    }
                } else {
                    DB::table('questions')->where('quiz_id', $quiz_id)->delete();
                }
            } else if ('guess_and_type' === $quiz_type) {
                $gat_request = $request['gat_data'];
                $answer_data = [
                    'answer_hint_title'            => isset($gat_request['answer_hint_title']) ? $gat_request['answer_hint_title'] : '',
                    'is_answer_hint_visible'       => 1 === (int) $gat_request['is_answer_hint_visible'],
                    'answer_title'                 => isset($gat_request['answer_title']) ? $gat_request['answer_title'] : '',
                    'answer_extra_hint_title'      => isset($gat_request['answer_extra_hint_title']) ? $gat_request['answer_extra_hint_title'] : '',
                    'is_answer_extra_hint_visible' => 1 === (int) $gat_request['is_answer_extra_hint_visible']
                ];
                if (! empty($gat_request['answers'])) {
                    foreach ($gat_request['answers'] as $gat_answer) {
                        $answer_data['answers'][] = [
                            'hint'        => isset($gat_answer['hint']) ? $gat_answer['hint'] : '',
                            'answer'      => $gat_answer['answer'],
                            'extra_match' => isset($gat_answer['extra_match']) ? $gat_answer['extra_match'] : '',
                            'extra_hint'  => isset($gat_answer['extra_hint']) ? $gat_answer['extra_hint'] : '',
                        ];
                    }
                }
                if (! empty($gat_request['question_id'])) {
                    $question_obj = Question::find($gat_request['question_id']);
                    if ($question_obj) {
                        $question_data = [
                            'title'   => null,
                            'content' => json_encode($answer_data)
                        ];
                        $question_obj->update($question_data);
                    }
                } else {
                    $question_data = [
                        'quiz_id' => $quiz_id,
                        'title'   => null,
                        'content' => json_encode($answer_data)
                    ];
                    Question::create($question_data);
                }
            }
        }

        return response()->json([
            'status'  => 'success',
            'message' => 'Quiz updated successfully.'
        ], 201);
    }

    public function play_quiz($display_id)
    {
        $quiz_details = Quiz::with(['user', 'category', 'question', 'reactions', 'subcategory'])
            ->where('display_id', $display_id)
            ->where('status', 'published')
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

        $self_rating = $attempts_count = 0;
        $user_preference = '';
        $max_attempted = false;
        if (Auth::user()) {
            $user_id = Auth::user()->id;
            $self_rating = Rating::where('quiz_id', $quiz_id)->where('user_id', $user_id)->value('rating');
            $user_preference = UserDetail::where('user_id', $user_id)->value('preference');

            $attempts_count = UserQuizAttempt::where('user_id', $user_id)->where('quiz_id', $quiz_id)->pluck('points_credited_attempts');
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
            // 'latest_quizzes'      => Quiz::where('id', '!=', $quiz_id)->where('private', 0)->where('status', 'published')->latest()->take(10)->get(),
            // 'featured_quizzes'    => Quiz::where('id', '!=', $quiz_id)->where('private', 0)->where('status', 'published')->where('featured', 1)->inRandomOrder()->take(10)->get(),
            // 'category_quizzes'    => Quiz::where('id', '!=', $quiz_id)->where('private', 0)->where('status', 'published')->where('category_id', $quiz_details['category_id'])->inRandomOrder()->take(10)->get(),
            // 'subcategory_quizzes' => $subcategory_quizzes
        ];
        return response()->json($data);
    }

    public function do_submit_quiz_results($display_id, Request $request)
    {
        if (empty($display_id)) {
            return response()->json(['error' => 'Quiz Id should not be empty.'], 400);
        }

        $answer_content = $request->validate([
            'user_score'       => 'required',
            'total_score'      => 'required',
            'user_time'        => 'required',
            'total_time'       => 'required',
            'result'           => 'required',
            'difficulty_level' => 'required|in:easy,medium,hard,expert'
        ]);

        $quiz = Quiz::where('display_id', $display_id)->firstOrFail();
        $quiz_id = $quiz->id;

        $level_points_key = 'points_' . $answer_content['difficulty_level'];
        $level_points = $quiz->$level_points_key;
        $user_score = $answer_content['user_score'];
        $total_score = $answer_content['total_score'];

        unset($answer_content['difficulty_level']);

        try {
            $user_points = $user_level = $points_credited = 0;
            $level_up = false;

            Quiz::where('id', $quiz_id)->increment('plays');

            if (Auth::user()) {
                $user_id = Auth::user()->id;

                if ($quiz->points_eligibility) { //  && $answer_content['total_time'] <= $quiz->time

                    $attempts_count = UserQuizAttempt::where('user_id', $user_id)->where('quiz_id', $quiz_id)->value('points_credited_attempts') ?? 0;

                    $level_points = $level_points - ($level_points * $quiz->points_drop_percentage * $attempts_count / 100);

                    if (0 < $level_points) {
                        $user_points = $points_credited = round($level_points * $user_score / $total_score, 2);

                        $user_data = UserDetail::select('points', 'level')
                            ->where('user_id', $user_id)
                            ->first();
                        $current_points = $user_data->points;
                        $user_level = $user_data->level;

                        $user_points += $current_points;

                        if ($this->get_points_by_level($user_level + 1) <= $user_points) {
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

                $this->do_update_user_grade('quiz_play');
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
                        $question_titles = Question::whereIn('id', array_keys($result))
                            ->pluck('title', 'id');

                        foreach ($result as $question_id => $value) {
                            $correctAttempt = $value === 'true' ? 1 : 0;
                            $title = $question_titles[$question_id] ?? 'Untitled';

                            $updated = DB::table('question_stats')
                                ->where('quiz_id', $quiz_id)
                                ->where('question_id', $question_id)
                                ->update([
                                    'title' => $title,
                                    'total_attempts' => DB::raw('total_attempts + 1'),
                                    'correct_attempts' => DB::raw("correct_attempts + $correctAttempt"),
                                    "total_attempts_{$difficulty_level}" => DB::raw("total_attempts_{$difficulty_level} + 1"),
                                    "correct_attempts_{$difficulty_level}" => DB::raw("correct_attempts_{$difficulty_level} + $correctAttempt"),
                                ]);

                            if (!$updated) {
                                DB::table('question_stats')->insert([
                                    'quiz_id' => $quiz_id,
                                    'question_id' => $question_id,
                                    'title' => $title,
                                    'total_attempts' => 1,
                                    'correct_attempts' => $correctAttempt,

                                    'total_attempts_easy'     => $difficulty_level === 'easy' ? 1 : 0,
                                    'correct_attempts_easy'   => $difficulty_level === 'easy' ? $correctAttempt : 0,

                                    'total_attempts_medium'   => $difficulty_level === 'medium' ? 1 : 0,
                                    'correct_attempts_medium' => $difficulty_level === 'medium' ? $correctAttempt : 0,

                                    'total_attempts_hard'     => $difficulty_level === 'hard' ? 1 : 0,
                                    'correct_attempts_hard'   => $difficulty_level === 'hard' ? $correctAttempt : 0,

                                    'total_attempts_expert'   => $difficulty_level === 'expert' ? 1 : 0,
                                    'correct_attempts_expert' => $difficulty_level === 'expert' ? $correctAttempt : 0,
                                ]);
                            }
                        }
                        break;

                    case 'guess_and_type':
                        foreach ($result as $title => $value) {
                            $correctAttempt = $value === 'true' ? 1 : 0;

                            $updated = DB::table('question_stats')
                                ->where('quiz_id', $quiz_id)
                                ->where('title', $title)
                                ->update([
                                    'total_attempts' => DB::raw('total_attempts + 1'),
                                    'correct_attempts' => DB::raw("correct_attempts + $correctAttempt"),
                                    "total_attempts_{$difficulty_level}" => DB::raw("total_attempts_{$difficulty_level} + 1"),
                                    "correct_attempts_{$difficulty_level}" => DB::raw("correct_attempts_{$difficulty_level} + $correctAttempt"),
                                ]);

                            if (!$updated) {
                                DB::table('question_stats')->insert([
                                    'quiz_id' => $quiz_id,
                                    'question_id' => NULL,
                                    'title' => $title,
                                    'total_attempts' => 1,
                                    'correct_attempts' => $correctAttempt,

                                    'total_attempts_easy'     => $difficulty_level === 'easy' ? 1 : 0,
                                    'correct_attempts_easy'   => $difficulty_level === 'easy' ? $correctAttempt : 0,

                                    'total_attempts_medium'   => $difficulty_level === 'medium' ? 1 : 0,
                                    'correct_attempts_medium' => $difficulty_level === 'medium' ? $correctAttempt : 0,

                                    'total_attempts_hard'     => $difficulty_level === 'hard' ? 1 : 0,
                                    'correct_attempts_hard'   => $difficulty_level === 'hard' ? $correctAttempt : 0,

                                    'total_attempts_expert'   => $difficulty_level === 'expert' ? 1 : 0,
                                    'correct_attempts_expert' => $difficulty_level === 'expert' ? $correctAttempt : 0,
                                ]);
                            }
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

    public function get_quiz_stats($display_id, Request $request)
    {
        if (empty($display_id)) {
            return;
        }

        $quiz = Quiz::where('display_id', $display_id)->select('id')->firstOrFail();
        $quiz_id = $quiz->id;

        $data = [];
        $difficulty_level = $request['difficulty_level'];
        $user_type = $request['user_type'];

        $quiz_details = Quiz::select('user_id', 'type')->find($quiz_id);

        if (empty($quiz_details)) {
            return;
        }

        $quiz_type = '';
        if ($quiz_details) {
            $quiz_type = $quiz_details->type;
        }

        if ('multiple_options' === $quiz_type) {
            $questions = Question::where('quiz_id', $quiz_id)->pluck('title', 'id');

            $query = Answer::where('quiz_id', $quiz_id);

            if (! empty($difficulty_level)) {
                $query->where('level', $difficulty_level);
            }

            if (! empty($user_type)) {
                if ('guests' === $user_type) {
                    $query->where('user_id', 0);
                } else {
                    $query->whereNot('user_id', 0);
                }
            }

            $answer = $query->get();

            if ($answer) {
                foreach ($answer as $answer_item) {
                    $answer_data = $answer_item->content;
                    $answer_data = html_entity_decode($answer_data);
                    $answer_data = json_decode($answer_data);
                    $result[]    = $answer_data->result;
                }
            }

            foreach ($questions as $question_id => $question) {
                $count = 0;
                $score = 0;
                if (! empty($result)) {
                    foreach ($result as $res_val) {
                        if ($res_val && isset($res_val->{$question_id})) {
                            if ($res_val->{$question_id}) {
                                $count += 1;
                                if ('true' === $res_val->{$question_id}) {
                                    $score += 1;
                                }
                            }
                        }
                    }
                }
                $data[$question_id] = [
                    'title' => $question,
                    'percentage' => ! empty($count) ? round($score * 100 / $count, 2) : 0
                ];
            }
        } else if ('items_pick' === $quiz_type) {
            $questions = Question::where('quiz_id', $quiz_id)->pluck('content');

            $items = $questions->flatMap(function ($content) {
                return array_filter(array_map('trim', explode('|', $content)));
            });

            $items = $items->toArray();

            $query = Answer::where('quiz_id', $quiz_id);

            if (! empty($difficulty_level)) {
                $query->where('level', $difficulty_level);
            }

            if (! empty($user_type)) {
                if ('guests' === $user_type) {
                    $query->where('user_id', 0);
                } else {
                    $query->whereNot('user_id', 0);
                }
            }

            $answer = $query->get();

            if ($answer) {
                foreach ($answer as $answer_item) {
                    $answer_data = $answer_item->content;
                    $answer_data = html_entity_decode($answer_data);
                    $answer_data = json_decode($answer_data);
                    $result[]    = $answer_data->result;
                }
            }

            foreach ($items as $item) {
                $count = 0;
                $score = 0;
                if (! empty($result)) {
                    foreach ($result as $res_val) {
                        if ($res_val && isset($res_val->{$item})) {
                            if ($res_val->{$item}) {
                                $count += 1;
                                if ('true' === $res_val->{$item}) {
                                    $score += 1;
                                }
                            }
                        }
                    }
                }
                $data[$item] = [
                    'title'      => $item,
                    'percentage' => ! empty($count) ? round($score * 100 / $count, 2) : 0
                ];
            }
        } else if ('guess_and_type' === $quiz_type) {
            $question_data = Question::where('quiz_id', $quiz_id)->get();
            $question_data = $question_data[0]->content;
            $question_data = json_decode($question_data);

            if (isset($question_data->answers)) {
                $answer_keys   = array_column($question_data->answers, 'answer');

                if (! empty($answer_keys)) {

                    $query = Answer::where('quiz_id', $quiz_id);

                    if (! empty($difficulty_level)) {
                        $query->where('level', $difficulty_level);
                    }

                    if (! empty($user_type)) {
                        if ('guests' === $user_type) {
                            $query->where('user_id', 0);
                        } else {
                            $query->whereNot('user_id', 0);
                        }
                    }

                    $answer = $query->get();

                    if ($answer) {
                        foreach ($answer as $answer_item) {
                            $answer_data = $answer_item->content;
                            $answer_data = html_entity_decode($answer_data);
                            $answer_data = json_decode($answer_data);
                            $result[]    = $answer_data->result;
                        }
                    }

                    foreach ($answer_keys as $answer_key) {
                        $count = 0;
                        $score = 0;
                        if (! empty($result)) {
                            foreach ($result as $res_val) {
                                if ($res_val && isset($res_val->{$answer_key})) {
                                    if ($res_val->{$answer_key}) {
                                        $count += 1;
                                        if ('true' === $res_val->{$answer_key}) {
                                            $score += 1;
                                        }
                                    }
                                }
                            }
                        }
                        $data[$answer_key] = [
                            'title'      => $answer_key,
                            'percentage' => ! empty($count) ? round($score * 100 / $count, 2) : 0
                        ];
                    }
                }
            }
        }
        if ($data) {
            $data = collect($data)
                ->sortByDesc(fn($item) => $item['percentage'])
                ->values()
                ->all();
        }
        return response()->json($data);
    }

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

    public function do_toggle_featured_quiz($display_id)
    {
        $quiz = Quiz::where('display_id', $display_id)->firstOrFail();
        $quiz->featured = $quiz->featured == 0 ? 1 : 0;
        $quiz->save();
        return response()->json([
            'message' => 'Quiz featured toggled successfully',
        ]);
    }

    public function get_comments_count($display_id)
    {
        $quiz = Quiz::where('display_id', $display_id)->select('id')->firstOrFail();
        $comments_count = Comment::where('quiz_id', $quiz->id)->count();
        return response()->json($comments_count);
    }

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
        return response()->json([
            'message' => 'Comment added successfully',
            'comment' => $comment
        ], 201);
    }

    public function delete_comment($quiz_id, $comment_id)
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

    function get_quiz_points($type, $level)
    {
        $guess_and_type = [
            'easy'   => '6',
            'medium' => '8',
            'hard'   => '10'
        ];
        $multiple_options_or_items_pick = [
            'easy'   => '6',
            'medium' => '7',
            'hard'   => '9',
            'expert' => '10'
        ];

        $points = [];
        if ('guess_and_type' === $type) {
            $points = $guess_and_type;
        } elseif ('multiple_options' === $type || 'items_pick' === $type) {
            $points = $multiple_options_or_items_pick;
        }

        if (array_key_exists($level, $points)) {
            return $points[$level];
        }
        return 0;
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

    public function get_points_by_level($level)
    {
        $level_points = [
            1  => 0,
            2  => 5,
            3  => 15,
            4  => 25,
            5  => 35,
            6  => 45,
            7  => 55,
            8  => 70,
            9  => 85,
            10 => 100,
            11 => 115,
            12 => 130,
            13 => 145,
            14 => 160,
            15 => 180,
            16 => 200,
            17 => 225,
            18 => 250,
            19 => 275,
            20 => 300,
            21 => 350,
            22 => 400,
            23 => 450,
            24 => 500,
            25 => 550,
            26 => 600,
            27 => 700,
            28 => 800,
            29 => 900,
            30 => 1000
        ];
        return $level_points[$level];
    }
}
