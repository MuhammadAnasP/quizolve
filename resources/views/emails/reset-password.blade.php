<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="utf-8">
  <title>Reset Password | {{ config('app.name') }}</title>
  <link href="https://fonts.googleapis.com/css2?family=Figtree:wght@400;500;600;700&display=swap" rel="stylesheet">
  <style>
    body {
      /* font-family: 'Figtree', Arial, sans-serif; */
      font-family: -apple-system, BlinkMacSystemFont, "Segoe UI",
             Roboto, Helvetica, Arial, sans-serif;
      background-color: #f8f9fa;
      margin: 0;
      padding: 0;
      color: #333;
    }

    .email-wrapper {
      padding: 20px; /* ✅ adds breathing room on mobile */
    }

    .email-container {
      background-color: #ffffff;
      max-width: 600px;
      margin: 0 auto;
      border-radius: 10px;
      overflow: hidden;
      box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
    }

    /* Header gradient like your layout: from-blue-900 (#173671) to black */
    .email-header {
      background: linear-gradient(to bottom, #173671, #000);
      padding: 25px;
      text-align: center;
    }

    .email-header img {
      width: 150px;
    }

    .email-body {
      padding: 30px;
      text-align: left;
    }

    .email-body h2 {
      color: #111827;
      margin-top: 0;
    }

    .email-body p {
      line-height: 1.6;
      color: #374151;
    }

    /* Button style same as your Vue component */
    .button-wrapper {
      text-align: center;
      margin: 30px 0;
    }

    .button {
      display: inline-block;
      background: linear-gradient(to bottom, #173671, #000);
      color: #ffffff !important;
      text-decoration: none;
      padding: 12px 32px;
      border-radius: 8px;
      font-weight: 700;
      border: none;
      transition: background 0.3s ease;
      /* font-family:  'Figtree', Arial, sans-serif; */
      font-family: -apple-system, BlinkMacSystemFont, "Segoe UI",
             Roboto, Helvetica, Arial, sans-serif;
    }

    /* .button:hover {
      background: linear-gradient(to bottom, #0ea5e9, #075985);
    } */

    /* Footer gradient */
    .email-footer {
      background: linear-gradient(to bottom, #000, #173671);
      color: #d1d5db;
      font-size: 12px;
      text-align: center;
      padding: 20px;
    }

    .email-footer p {
      margin: 5px 0;
      color: #e5e7eb;
    }

    /* ✅ Mobile responsive adjustments */
    @media only screen and (max-width: 600px) {
      .email-wrapper {
        padding: 10px;
      }

      .email-body {
        padding: 20px;
      }

      .button {
        display: block;
        width: 100%;
        max-width: 300px;
        margin: 0 auto;
        text-align: center;
      }

      .button-wrapper {
        margin: 25px 0;
      }
    }
  </style>
</head>

<body>
  <div class="email-wrapper">
    <div class="email-container">
      <div class="email-header">
        <img src="{{ config('app.url') }}/images/logo/logo.png" alt="{{ config('app.name') }} Logo">
      </div>

      <div class="email-body">
        <h2>Hello {{ $user->username ?? 'there' }},</h2>

        <p>We received a request to reset your password for your <strong>{{ config('app.name') }}</strong> account.</p>

        <p>Click <a href="{{ $url }}" style="font-weight: bold;">here</a> to reset your password.</p>

        <p>If you didn’t request a password reset, you can safely ignore this email.</p>

        <p style="margin-top: 30px;">Thanks,<br>The {{ config('app.name') }} Team</p>
      </div>

      <div class="email-footer">
        <p>© {{ date('Y') }} {{ config('app.name') }}. All rights reserved.</p>
        <p>Your brain's best workout!</p>
      </div>
    </div>
  </div>
</body>

</html>
