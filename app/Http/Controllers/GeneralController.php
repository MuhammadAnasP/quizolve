<?php

namespace App\Http\Controllers;

use App\Models\Contact;
use App\Models\User;
use Carbon\Carbon;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Password;
use Illuminate\Support\Str;

class GeneralController extends Controller
{
    /**
     * Submit the contact us form entries.
     *
     * @since    1.0.0
     * @return   \Illuminate\Http\JsonResponse  JSON response containing the submitted data.
     */
    public function do_submit_contact_form(Request $request)
    {
        $form_data = $request->validate([
            'name'            => 'required|string|max:255',
            'email'           => 'required|email|string|max:255',
            'message'         => 'required|string|max:800',
            'recaptcha_token' => 'required|string'
        ]);

        $recaptchaResponse = Http::asForm()->post('https://www.google.com/recaptcha/api/siteverify', [
            'secret'   => config('services.recaptcha.secret'),
            'response' => $request->recaptcha_token,
            'remoteip' => $request->ip(),
        ]);

        if (
            !$recaptchaResponse->json('success') ||
            $recaptchaResponse->json('score') < 0.5
        ) {
            return response()->json([
                'errors' => [
                    'recaptcha' => ['reCAPTCHA verification failed. Please try again.']
                ]
            ], 422);
        }

        $form_data['user_id'] = Auth::user() ? Auth::user()->id : 0;
        unset($form_data['recaptcha_token']);

        $data = Contact::create($form_data);
        return response()->json($data);
    }

    public function send_reset_link_email(Request $request)
    {
        $request->validate(['email' => 'required|email']);

        $status = Password::sendResetLink(
            $request->only('email')
        );

        return $status === Password::RESET_LINK_SENT
            ? response()->json(['message' => __($status)], 200)
            : response()->json(['message' => __($status)], 400);
    }

    public function reset_password(Request $request)
    {
        $request->validate([
            'token' => 'required',
            'email' => 'required|email',
            'password' => 'required|min:8|confirmed',
        ]);

        $status = Password::reset(
            $request->only('email', 'password', 'password_confirmation', 'token'),
            function (User $user, string $password) {
                $user->forceFill([
                    'password' => Hash::make($password),
                    'remember_token' => Str::random(60),
                ])->save();
            }
        );

        return $status === Password::PASSWORD_RESET
            ? response()->json(['message' => __($status)], 200)
            : response()->json(['message' => __($status)], 400);
    }

    public function check_reset_token(Request $request)
    {
        $record = DB::table('password_reset_tokens')
            ->where('email', $request->email)
            ->first();

        if (!$record || !Hash::check($request->token, $record->token)) {
            return response()->json(['message' => 'Token invalid or expired'], 400);
        }

        $createdAt = Carbon::parse($record->created_at);

        if (Carbon::now()->gt($createdAt->addMinutes(60))) {
            return response()->json(['message' => 'Token expired'], 400);
        }

        return response()->json(['message' => 'Token valid']);
    }
}
