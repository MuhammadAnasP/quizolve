<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>@yield('title')</title>
    <meta name="description" content="@yield('description')">
    <meta name="robots" content="index, follow">
    <link rel="canonical" href="{{ url()->current() }}">
    
    <!-- Open Graph -->
    <meta property="og:title" content="@yield('title')">
    <meta property="og:description" content="@yield('description')">
    <meta property="og:url" content="{{ url()->current() }}">
    <meta property="og:type" content="@yield('og_type', 'website')">
    
    <!-- Twitter Card -->
    <meta name="twitter:card" content="summary_large_image">
    <meta name="twitter:title" content="@yield('title')">
    <meta name="twitter:description" content="@yield('description')">
    
    <!-- Structured Data -->
    @yield('structured-data')
    
    <style>
        body { 
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif; 
            max-width: 1200px; 
            margin: 0 auto; 
            padding: 20px; 
            line-height: 1.6;
            color: #1f2937;
            background: #f9fafb;
        }
        .container { background: white; padding: 30px; border-radius: 8px; box-shadow: 0 1px 3px rgba(0,0,0,0.1); }
        h1 { color: #1e40af; font-size: 2.25rem; margin-bottom: 1rem; }
        h2 { color: #1e40af; font-size: 1.5rem; margin-top: 2rem; margin-bottom: 1rem; }
        a { color: #1e40af; text-decoration: none; font-weight: 500; }
        a:hover { text-decoration: underline; }
        .nav { margin-bottom: 2rem; padding-bottom: 1rem; border-bottom: 1px solid #e5e7eb; }
        .btn { display: inline-block; background: #1e40af; color: white; padding: 12px 24px; border-radius: 6px; font-weight: 600; }
        .btn:hover { background: #1e3a8a; text-decoration: none; }
        .meta { color: #6b7280; font-size: 0.875rem; margin: 1rem 0; }
        .grid { display: grid; gap: 1.5rem; }
        .grid-2 { grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); }
        .grid-3 { grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); }
        .card { border: 1px solid #e5e7eb; padding: 1.5rem; border-radius: 8px; }
    </style>
</head>
<body>
    <div class="container">
        <nav class="nav">
            <a href="/">Quizolve Home</a> • 
            <a href="/featured">Featured Quizzes</a> • 
            <a href="/blog">Blog</a> • 
            <a href="/about">About</a>
        </nav>
        
        <main>
            @yield('content')
        </main>
        
        <footer style="margin-top: 3rem; padding-top: 2rem; border-top: 1px solid #e5e7eb; color: #6b7280;">
            <p>&copy; {{ date('Y') }} Quizolve. All rights reserved. 
                <a href="/privacy-policy">Privacy Policy</a> • 
                <a href="/contact">Contact Us</a>
            </p>
        </footer>
    </div>
</body>
</html>