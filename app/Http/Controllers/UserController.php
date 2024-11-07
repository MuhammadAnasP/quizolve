<?php

namespace App\Http\Controllers;

use App\Models\User;
use App\Models\UserDetail;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class UserController extends Controller
{
    public function my_profile()
    {
        $user_details = User::with(['user_detail' => function ($query) {
            $query->select('user_id', 'description', 'level', 'grade', 'image');
        }])
            ->select('id', 'username', 'email')
            ->where('id', Auth::user()->id)
            ->firstOrFail();
        return response()->json($user_details);
    }

    public function profile($id)
    {
        $user_details = User::with(['user_detail' => function ($query) {
            $query->select('user_id', 'description', 'preference', 'level', 'grade', 'image');
        }])
            ->select('id', 'username', 'email')
            ->where('id', $id)
            ->firstOrFail();
        return response()->json($user_details);
    }
}
