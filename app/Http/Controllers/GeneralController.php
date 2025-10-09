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
}
