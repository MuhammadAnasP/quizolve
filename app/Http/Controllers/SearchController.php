<?php

namespace App\Http\Controllers;

use App\Models\Quiz;
use App\Models\SubCategory;
use App\Models\User;
use Illuminate\Http\Request;
use Carbon\Carbon;
use Illuminate\Support\Facades\Auth;

class SearchController extends Controller
{
    /**
     * Load quiz search page with results.
     *
     * @since    1.0.0
     * @param    \Illuminate\Http\Request   $request    The request object containing user input.
     * @return   \Illuminate\Http\JsonResponse          JSON response containing the search results and data.
     */
    public function get_result(Request $request)
    {
        $search_results = [];
        $filter_user = null;

        $query = Quiz::with('category')
            ->where('private', 0)
            ->where('status', 'published');

        if (Auth::check()) {
            $query->with(['userAttempt' => function ($q) {
                $q->where('user_id', Auth::id());
            }]);
        }

        if (isset($request['keyword'])) {
            $query->where(function ($q) use ($request) {
                $q->where('title', 'LIKE', '%' . $request['keyword'] . '%')
                    ->orWhere('description', 'LIKE', '%' . $request['keyword'] . '%')
                    ->orWhere('tags', 'LIKE', '%' . $request['keyword'] . '%');
            });
        }

        if (isset($request['category']) && ! empty($request['category'])) {
            $query->where('category_id', $request['category']);
        }

        if (isset($request['type']) && ! empty($request['type'])) {
            $query->where('type', $request['type']);
        }

        if (isset($request['time']) && ! empty($request['time'])) {
            $query->where('time', $request['time']);
        }

        if (isset($request['points']) && ! empty($request['points'])) {
            if ('yes' === $request['points']) {
                $query->where('points_eligibility', 1);
            } else if ('no' === $request['points']) {
                $query->where('points_eligibility', 0);
            }
        }

        if (isset($request['period']) && ! empty($request['period'])) {
            switch ($request['period']) {
                case 'day':
                    $query->where('created_at', '>=', Carbon::now()->subDay());
                    break;
                case 'week':
                    $query->where('created_at', '>=', Carbon::now()->subWeek());
                    break;
                case 'month':
                    $query->where('created_at', '>=', Carbon::now()->subMonth());
                    break;
                case 'year':
                    $query->where('created_at', '>=', Carbon::now()->subYear());
                    break;
                default:
                    break;
            }
        }

        $subcategory_data = [];
        if (isset($request['subCategories']) && ! empty($request['subCategories'])) {
            $subcategory = $request['subCategories'];
            $subcategoryList = explode(',', $subcategory);
            $subcategory_data = SubCategory::whereIn('id', $subcategoryList)->select('id', 'title')->get();
            $query->whereHas('subcategory', function ($query) use ($subcategoryList) {
                $query->whereIn('subcategory_id', $subcategoryList);
            });
        }

        if (isset($request['user']) && ! empty($request['user'])) {
            $user = User::where('display_id', $request['user'])->select('id', 'display_id', 'username')->first();
            $query->where('user_id', $user->id);
            $filter_user = $user;
        }

        $total_count  = $query->count();
        $search_results = $query->latest('id')->paginate(30);

        $data = [
            'subcategory_data'  => $subcategory_data,
            'search_results'    => $search_results,
            'total_count'       => $total_count,
            'filter_user'       => $filter_user
        ];
        return response()->json($data);
    }
}
