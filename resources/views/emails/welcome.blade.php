<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="utf-8">
  <title>Welcome to Quizolv | {{ config('app.name') }}</title>
  <link href="https://fonts.googleapis.com/css2?family=Figtree:wght@400;500;600;700&display=swap" rel="stylesheet">
  <style>
    body {
      font-family: 'Figtree', Arial, sans-serif;
      background-color: #f8f9fa;
      margin: 0;
      padding: 0;
      color: #333;
    }

    .email-wrapper {
      padding: 20px;
    }

    .email-container {
      background-color: #ffffff;
      max-width: 600px;
      margin: 0 auto;
      border-radius: 10px;
      overflow: hidden;
      box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
    }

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

    .button-wrapper {
      text-align: center;
      margin: 30px 0;
    }

    .button {
      display: inline-block;
      background: linear-gradient(to bottom, #173671, #000);
      color: #ffffff;
      text-decoration: none;
      padding: 12px 32px;
      border-radius: 8px;
      font-weight: 700;
      border: none;
      transition: background 0.3s ease;
      font-family: 'Figtree', Arial, sans-serif;
    }

    .button:hover {
      background: linear-gradient(to bottom, #0ea5e9, #075985);
    }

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
        <img src="{{ asset('images/logo/logo.png') }}" alt="{{ config('app.name') }} Logo">
        {{-- <svg xmlns="http://www.w3.org/2000/svg" width="180" height="60" viewBox="0 0 180 60">
          <defs>
              <linearGradient id="bgGrad" x1="0" y1="0" x2="1" y2="1">
                  <stop offset="0%" stop-color="rgba(255,255,255,0.10)" />
                  <stop offset="100%" stop-color="rgba(255,255,255,0.05)" />
              </linearGradient>
          </defs>
          <rect x="5" y="5" width="170" height="50" rx="12" fill="url(#bgGrad)" stroke="rgba(255,255,255,0.25)"
              stroke-width="1" />
          <text x="90" y="30" font-family="Georgia, 'Times New Roman', serif" font-size="28" font-style="italic"
              font-weight="700" fill="white" text-anchor="middle" dominant-baseline="middle" letter-spacing="1.5">
              Quizolve
          </text>
        </svg> --}}
      </div>

      <div class="email-body">
        <h2>Welcome to Quizolve, {{ $user->username ?? 'there' }}!</h2>

        <p>We’re so excited to have you on board — your brain’s best workout starts now!</p>

        <p>At <strong>Quizolve</strong>, we believe that learning should be as fun as it is challenging. Here, you’ll find quizzes across a wide range of topics — from general knowledge and science to sports and history — all designed to keep you thinking, learning, and entertained.</p>

        <p>As you explore, you’ll be able to:</p>
        <ul style="color: #374151; line-height: 1.6;">
          <li>Challenge your mind with diverse quiz categories</li>
          {{-- <li>Earn badges and track your progress</li>
          <li>Compete with friends or players worldwide</li> --}}
          <li>Enjoy regular updates with new and exciting quizzes</li>
          <li>Create and manage your own quizzes</li>
        </ul>

        <p>Ready to get started? Click below to dive into your first challenge!</p>

        <div class="button-wrapper">
          <a href="{{ $url ?? url('/login') }}" class="button">Start Playing</a>
        </div>

        <p style="margin-top: 30px;">Thanks for joining us,<br>The Quizolve Team</p>
      </div>

      <div class="email-footer">
        <p>© {{ date('Y') }} Quizolve. All rights reserved.</p>
        <p>Your brain's best workout!</p>
      </div>
    </div>
  </div>
</body>

</html>
