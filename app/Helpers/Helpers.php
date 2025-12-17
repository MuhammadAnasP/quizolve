<?php

use App\Models\UserDetail;
use Illuminate\Support\Facades\Auth;

function get_quiz_level_points($level)
{
    $points = [
        'one'   => '6',
        'two'   => '7',
        'three' => '9',
        'four'  => '10'
    ];

    if (array_key_exists($level, $points)) {
        return $points[$level];
    }
    return 0;
}

function do_update_user_grade($action)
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
    if (get_activity_points_by_grade($user_grade + 1) <= $activity_points) {
        $user_grade++;
    }

    UserDetail::where('user_id', $user_id)
        ->update([
            'activity_points' => $activity_points,
            'grade'           => $user_grade
        ]);
}

function get_points_by_level($level)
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

function get_activity_points_by_grade($grade)
{
    $grade_activity_points = [
        1  => 0,
        2  => 50,
        3  => 100,
        4  => 150,
        5  => 200,
        6  => 300,
        7  => 400,
        8  => 500,
        9  => 600,
        10 => 700,
        11 => 8000,
    ];
    return $grade_activity_points[$grade];
}
