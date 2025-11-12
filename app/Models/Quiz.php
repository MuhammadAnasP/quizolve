<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Quiz extends Model
{
    use HasFactory;

    public static function boot()
    {
        parent::boot();

        static::creating(function ($quiz) {
            if (empty($quiz->display_id)) {
                $quiz->display_id = self::generateUniqueDisplayId();
            }
        });
    }

    private static function generateUniqueDisplayId()
    {
        $tries = 0;
        do {
            $display_id = random_int(100000, 999999);
            $exists = self::where('display_id', $display_id)->exists();
            $tries++;
            if ($tries > 10) {
                $display_id = (int) (microtime(true) * 1000) % 900000 + 100000;
                break;
            }
        } while ($exists);

        return $display_id;
    }

    public function question()
    {
        return $this->hasMany(Question::class);
    }

    public function answer()
    {
        return $this->hasMany(Answer::class);
    }

    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function category()
    {
        return $this->belongsTo(Category::class);
    }

    public function subcategory()
    {
        return $this->belongsToMany(SubCategory::class, 'quiz_subcategory', 'quiz_id', 'subcategory_id');
    }

    public function userAttempt()
    {
        return $this->hasMany(UserQuizAttempt::class);
    }

    public function reactions()
    {
        return $this->hasMany(Reaction::class);
    }

    public function rating()
    {
        return $this->hasMany(Rating::class);
    }

    public function comment()
    {
        return $this->hasMany(Comment::class);
    }

    protected $guarded = ['id', 'created_at', 'updated_at'];
}
