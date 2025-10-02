<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Blog extends Model
{
    use HasFactory;

    public static function boot()
    {
        parent::boot();

        static::creating(function ($blog) {
            $blog->display_id = self::generateUniqueDisplayId();
        });
    }

    private static function generateUniqueDisplayId()
    {
        do {
            $display_id = rand(100000, 999999);
        } while (self::where('display_id', $display_id)->exists());

        return $display_id;
    }

    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function blog_comment()
    {
        return $this->hasMany(BlogComment::class);
    }

    protected $guarded = ['id', 'created_at', 'updated_at'];
}
