<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class UserQuizAttempt extends Model
{
    protected $fillable = ['user_id', 'quiz_id', 'attempts'];

    protected $table = 'user_quiz_attempts';

    public $timestamps = false;
}
