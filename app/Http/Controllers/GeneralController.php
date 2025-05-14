<?php

namespace App\Http\Controllers;

use App\Models\Contact;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class GeneralController extends Controller
{
    public function do_submit_contact_form(Request $request)
    {
        $form_data = $request->validate([
            'name'    => 'required|string|max:255',
            'email'   => 'required|email|string|max:255',
            'message' => 'required|string|max:800'
        ]);

        $form_data['user_id'] = Auth::user() ? Auth::user()->id : 0;

        $data = Contact::create($form_data);
        return response()->json($data);
    }

    public static function get_activity_points_by_grade($grade)
    {
        $grade_activity_points = [
            1  => 0,
            2  => 50,
            3  => 100,
            4  => 150,
            5  => 200,
            6  => 300,
            7  => 400,
            8  => 500,
            9  => 600,
            10 => 700
        ];
        return $grade_activity_points[$grade];
    }
}
