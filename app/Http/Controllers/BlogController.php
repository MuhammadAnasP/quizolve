<?php

namespace App\Http\Controllers;

use App\Models\Blog;
use App\Models\BlogComment;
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

    public function get_blog_details($blog_id)
    {
        $blog = Blog::with(['user' => function ($query) {
            $query->select('id', 'username');
        }])->findOrFail($blog_id);

        $data = [
            'blog'           => $blog,
            'comments_count' => BlogComment::where('blog_id', $blog_id)->count()
        ];

        return response()->json($data);
    }

    public function get_comments($blog_id,)
    {
        $comments = BlogComment::with(['user.user_detail' => function ($query) {
            $query->select('user_id', 'image');
        }])->select('id', 'content', 'created_at', 'user_id')
            ->where('blog_id', $blog_id)
            ->orderBy('id', 'desc')
            ->get();
        return response()->json($comments);
    }
}
