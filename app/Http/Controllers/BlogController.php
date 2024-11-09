<?php

namespace App\Http\Controllers;

use App\Models\Blog;
use Illuminate\Http\Request;

class BlogController extends Controller
{
    public function get_blogs(Request $request)
    {
        $query = Blog::with(['user' => function ($query) {
            $query->select('id', 'username');
        }]);

        if (isset($request['user'])) {
            $query->where('user_id', $request['user']);
        }
        $blogs = $query->latest()->paginate(10);
        return response()->json($blogs);
    }
}
