<?php

namespace App\Http\Controllers;

use App\Models\Blog;
use App\Models\BlogComment;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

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

        return response()->json($blog);
    }

    public function get_comments_count($blog_id)
    {
        $comments_count = BlogComment::where('blog_id', $blog_id)->count();
        return response()->json($comments_count);
    }

    public function get_comments($blog_id)
    {
        $comments = BlogComment::with(['user.user_detail' => function ($query) {
            $query->select('user_id', 'image');
        }])->select('id', 'content', 'created_at', 'user_id')
            ->where('blog_id', $blog_id)
            ->orderBy('id', 'desc')
            ->get();
        return response()->json($comments);
    }

    public function add_comment(Request $request)
    {
        $request->validate([
            'blog_id' => 'required|integer',
            'comment' => 'required|string|max:300'
        ]);

        if (! Auth::user()) {
            return response()->json(['error' => 'Comment option is only available for logged in users'], 400);
        }

        $user_id = Auth::user()->id;
        $comment = BlogComment::create([
            'blog_id' => $request['blog_id'],
            'user_id' => $user_id,
            'content' => $request['comment']
        ]);
        return response()->json([
            'message' => 'Comment added successfully',
            'comment' => $comment
        ], 201);
    }

    public function delete_comment($comment_id)
    {
        if (! Auth::user()) {
            return response()->json(['error' => 'Delete comment option is only available for logged in users']);
        }

        $comment = BlogComment::find($comment_id);

        if ($comment && $comment->user_id === Auth::id()) {
            $comment->delete();
            return response()->json([
                'message' => 'Comment deleted successfully',
            ]);
        }

        return response()->json(['error' => 'You do not have permission to delete this comment.']);
    }
}
