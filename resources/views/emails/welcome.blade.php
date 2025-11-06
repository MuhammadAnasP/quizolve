<!DOCTYPE html>
<html>

<head>
  <meta charset="utf-8">
  <title>Welcome Email</title>
</head>

<body style="font-family: Arial, sans-serif; background-color: #f0f2f5; padding: 20px;">
  <div style="max-width: 600px; margin: 0 auto; background-color: white; padding: 30px; border-radius: 8px;">
    <h1>Welcome to {{ config('app.name') }}, {{ $user->name }}! 🎉</h1>

    <p>We’re excited to have you on board.</p>

    <p>You can now log in and start exploring your account right away.</p>

    <p style="text-align: center;">
      <a href="{{ config('app.frontend_url') }}/login"
        style="background-color: #16a34a; color: white; padding: 10px 20px; text-decoration: none; border-radius: 5px;">
        Go to Dashboard
      </a>
    </p>

    <p>If you have any questions, reply to this email — we’re happy to help!</p>

    <p style="margin-top: 30px;">Cheers,<br>The {{ config('app.name') }} Team</p>
  </div>
</body>

</html>