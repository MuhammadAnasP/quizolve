<?php

namespace App\Models;

// use Illuminate\Contracts\Auth\MustVerifyEmail;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use App\Notifications\CustomResetPassword;

class User extends Authenticatable
{
    use HasFactory, Notifiable;

    public static function boot()
    {
        parent::boot();

        static::creating(function ($user) {
            $user->display_id = self::generateUniqueDisplayId();
        });
    }

    private static function generateUniqueDisplayId()
    {
        do {
            $display_id = rand(100000, 999999);
        } while (self::where('display_id', $display_id)->exists());

        return $display_id;
    }

    public function sendPasswordResetNotification($token)
    {
        $url = config('app.frontend_url') . '/reset-password?token=' . $token . '&email=' . urlencode($this->email);
        $this->notify(new CustomResetPassword($url, $this));
    }

    public function user_detail()
    {
        return $this->hasOne(UserDetail::class);
    }

    public function quiz()
    {
        return $this->hasMany(Quiz::class);
    }

    public function blog()
    {
        return $this->hasMany(Blog::class);
    }

    public function blog_comment()
    {
        return $this->hasMany(BlogComment::class);
    }

    public function comment()
    {
        return $this->hasMany(Comment::class);
    }

    public function contact()
    {
        return $this->hasMany(Contact::class);
    }

    /**
     * The attributes that are mass assignable.
     *
     * @var array<int, string>
     */
    protected $fillable = [
        'username',
        'email',
        'password',
        'admin'
    ];

    /**
     * The attributes that should be hidden for serialization.
     *
     * @var array<int, string>
     */
    protected $hidden = [
        'password',
        'remember_token',
    ];

    /**
     * Get the attributes that should be cast.
     *
     * @return array<string, string>
     */
    protected function casts(): array
    {
        return [
            'email_verified_at' => 'datetime',
            'password' => 'hashed',
        ];
    }
}
