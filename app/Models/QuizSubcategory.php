<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class QuizSubcategory extends Model
{
    use HasFactory;

    protected $table = 'quiz_subcategory';

    public $timestamps = false;
}
