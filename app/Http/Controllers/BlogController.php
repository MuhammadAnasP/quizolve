<?php

namespace App\Http\Controllers;

use App\Models\Blog;
use App\Models\BlogComment;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class BlogController extends Controller
{
    /**
     * Create a new blog.
     *
     * @since    1.0.0
     * @param    \Illuminate\Http\Request    $request    The request object containing user input.
     * @return   \Illuminate\Http\JsonResponse           JSON response indicating success or failure.
     */
    public function create(Request $request)
    {
        if (! Auth::check()) {
            return response()->json(['error' => 'You must be logged in to create a blog.'], 400);
        }

        $form_data_validated = $request->validate([
            'title'               => 'required|string|max:255',
            'highlighted_content' => 'required|string|max:800',
            'content'             => 'required|string'
        ]);

        $form_data_extra = [
            'user_id' => Auth::user()->id,
            'image'   => ! empty($request['image']) ? $request['image'] : '/images/blog/placeholder.png',
            'status'  => 'published'
        ];

        $form_data = array_merge($form_data_validated, $form_data_extra);

        Blog::create($form_data);

        return response()->json([
            'message' => 'Blog created successfully'
        ], 201);
    }

    /**
     * Update a blog.
     *
     * @since    1.0.0
     * @param    int                        $display_id     The display ID of the blog to be updated.
     * @param    \Illuminate\Http\Request   $request        The request object containing user input.
     * @return   \Illuminate\Http\JsonResponse              JSON response indicating success or failure.
     */
    public function edit($display_id, Request $request)
    {
        if (! Auth::check()) {
            return response()->json(['error' => 'You must be logged in to edit a blog.'], 400);
        }

        $form_data_validated = $request->validate([
            'title'               => 'required|string|max:255',
            'highlighted_content' => 'required|string|max:800',
            'content'             => 'required|string',
            // 'image'               => 'required|string'
        ]);

        $blog = Blog::where('display_id', $display_id)->first();

        if (Auth::user()->admin || $blog->user_id === Auth::user()->id) {
            $blog->update($form_data_validated);
            return response()->json([
                'message' => 'Blog updated successfully'
            ], 201);
        }

        return response()->json(['error' => 'You do not have permission to edit this blog.'], 403);
    }

    /**
     * Delete a blog.
     *
     * @since    1.0.0
     * @param    int    $display_id             The display ID of the blog to be deleted.
     * @return   \Illuminate\Http\JsonResponse  JSON response with blog deletion status.
     */
    public function delete($display_id)
    {
        if (! Auth::user()) {
            return response()->json(['error' => 'You must be logged in to delete a blog.'], 400);
        }

        $blog = Blog::where('display_id', $display_id)->first();

        if ($blog && (Auth::user()->admin || $blog->user_id === Auth::id())) {
            $blog->delete();
            return response()->json(['message' => 'Blog deleted successfully.'], 200);
        }

        return response()->json(['error' => 'You do not have permission to delete this blog.'], 403);
    }

    /**
     * Upload the image for blog.
     *
     * @since    1.0.0
     * @param    \Illuminate\Http\Request    $request    The request object containing user input.
     * @return   \Illuminate\Http\JsonResponse           JSON response containing the uploaded blog image path and uploading status.
     */
    public function upload_image(Request $request)
    {
        try {
            $request->validate([
                'image' => 'required|image|mimes:jpeg,png,jpg,gif,svg|max:2048',
            ]);

            $image = $request->file('image');

            $image_name = uniqid() . '.' . $image->getClientOriginalExtension();

            $image->storeAs('images/blog', $image_name, 'public');

            $display_id = $request->input('id') ?? 0;

            if ($display_id) {
                $blog = Blog::where('display_id', $display_id)->first();
                $blog->image = '/storage/images/blog/' . $image_name;
                $blog->save();
            }

            return response()->json([
                'status' => 'success',
                'message' => 'Blog image uploaded successfully',
                'path' => '/storage/images/blog/' . $image_name
            ]);
        } catch (\Illuminate\Validation\ValidationException $e) {
            return response()->json([
                'status' => 'error',
                'message' => $e->getMessage(),
                'path' => null
            ], 400);
        } catch (\Illuminate\Database\QueryException $e) {
            return response()->json([
                'status' => 'error',
                'message' => 'Database error: ' . $e->getMessage(),
                'path' => null
            ], 500);
        } catch (\Exception $e) {
            return response()->json([
                'status' => 'error',
                'message' => 'An unexpected error occurred: ' . $e->getMessage(),
                'path' => null
            ], 500);
        }
    }

    /**
     * Retrieves the list of blog posts to be displayed on the main blogs page.
     *
     * @since    1.0.0
     * @param    \Illuminate\Http\Request    $request    The request object containing user input.
     * @return   \Illuminate\Http\JsonResponse           JSON response containing the paginated list of blogs.
     */
    public function get_blogs(Request $request)
    {
        $query = Blog::with(['user' => function ($query) {
            $query->select('id', 'username');
        }]);

        if (isset($request['user'])) {
            $user = User::where('display_id', $request['user'])->select('id')->first();
            $query->where('user_id', $user->id);
        }
        $blogs = $query->latest()->paginate(10);
        return response()->json($blogs);
    }

    /**
     * Retrieves the details of a specific blog post to be displayed on the blog details page.
     *
     * @since    1.0.0
     * @param    int    $display_id                 The display ID of the blog to retrieve.
     * @return   \Illuminate\Http\JsonResponse      JSON response containing the blog details.
     */
    public function get_blog_details($display_id)
    {
        $blog = Blog::with(['user' => function ($query) {
            $query->select('id', 'display_id', 'username');
        }])->where('display_id', $display_id)->first();

        $latest_blogs = Blog::where('display_id', '<>', $display_id)
            ->latest()->take(10)->get();
        
        $data = [
            'blog' => $blog,
            'latest_blogs' => $latest_blogs
        ];

        return response()->json($data);
    }

    /**
     * Load user contributions blog list.
     *
     * @since    1.0.0
     * @return   \Illuminate\Http\JsonResponse    JSON response containing the contributions blog list.
     */
    public function get_contributed_blog_list()
    {
        $blogs = Auth::user()->blog()->select('display_id', 'title', 'status')->latest()->paginate(20);
        return response()->json($blogs);
    }

    /**
     * Retrieves the total number of comments associated with a specific blog post.
     *
     * @since    1.0.0
     * @param    int    $display_id             The display ID of the blog for which the comment count needs to be retrieved.
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the blog comments count.
     */
    public function get_comments_count($display_id)
    {
        $blog = Blog::where('display_id', $display_id)->select('id')->firstOrFail();
        $comments_count = BlogComment::where('blog_id', $blog->id)->count();
        return response()->json($comments_count);
    }

    /**
     * Retrieves all comments associated with a specific blog post.
     *
     * @since    1.0.0
     * @param    int    $display_id             The display ID of the blog for which comments are to be retrieved.
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the blog comments.
     */
    public function get_comments($display_id)
    {
        $blog = Blog::where('display_id', $display_id)->select('id')->firstOrFail();
        $comments = BlogComment::with(['user.user_detail' => function ($query) {
            $query->select('user_id', 'image');
        }])->select('id', 'content', 'created_at', 'user_id')
            ->where('blog_id', $blog->id)
            ->orderBy('id', 'desc')
            ->get();
        return response()->json($comments);
    }

    /**
     * Adds a new comment to a specific blog post.
     *
     * @since    1.0.0
     * @param    int                         $display_id    The display ID of the blog for which comment is to be added.
     * @param    \Illuminate\Http\Request    $request       The request object containing user input.
     * @return   \Illuminate\Http\JsonResponse              JSON response indicating success or failure.
     */
    public function add_comment($display_id, Request $request)
    {
        $request->validate([
            'comment' => 'required|string|max:300'
        ]);

        if (! Auth::check()) {
            return response()->json(['error' => 'You must be logged in to add a comment.'], 400);
        }

        $blog = Blog::where('display_id', $display_id)->select('id')->firstOrFail();

        $comment = BlogComment::create([
            'blog_id' => $blog->id,
            'user_id' => Auth::id(),
            'content' => $request['comment']
        ]);

        return response()->json([
            'message' => 'Comment added successfully',
            'comment' => $comment
        ], 201);
    }

    /**
     * Deletes a specific comment from a blog post.
     *
     * @since    1.0.0
     * @param    int    $blog_id                  The ID of the blog for which comment is to be deleted.
     * @param    int    $comment_id               The ID of the comment to be deleted.
     * @return   \Illuminate\Http\JsonResponse    JSON response indicating the success or failure.
     */
    public function delete_comment($blog_id, $comment_id)
    {
        if (! Auth::check()) {
            return response()->json(['error' => 'You must be logged in to delete a comment.'], 400);
        }

        $comment = BlogComment::find($comment_id);

        if ($comment && ($comment->user_id === Auth::id() || Auth::user()->admin)) {
            $comment->delete();
            return response()->json([
                'message' => 'Comment deleted successfully',
            ], 200);
        }

        return response()->json(['error' => 'You do not have permission to delete this comment.'], 403);
    }
}
