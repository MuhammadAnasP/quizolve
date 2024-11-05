<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Blog extends Model
{
    use HasFactory;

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
