@extends('seo.layout')

@section('title', 'Quizolve - Your Brain\'s Best Workout | Interactive Quizzes')
@section('description', 'Test your knowledge with thousands of interactive quizzes on Quizolve. Create and play quizzes on science, technology, pop culture, and more. Join the community today!')

@section('structured-data')
<script type="application/ld+json">
{
    "@context": "https://schema.org",
    "@type": "WebSite",
    "name": "Quizolve",
    "url": "{{ url('/') }}",
    "description": "Your brain's best workout - create and play interactive quizzes",
    "potentialAction": {
        "@type": "SearchAction",
        "target": "{{ url('/search?q={search_term_string}') }}",
        "query-input": "required name=search_term_string"
    }
}
</script>
<script type="application/ld+json">
{
    "@context": "https://schema.org",
    "@type": "Organization",
    "name": "Quizolve",
    "url": "{{ url('/') }}",
    "logo": "{{ url('/images/logo.png') }}",
    "description": "Interactive quiz platform for testing knowledge",
    "sameAs": []
}
</script>
@endsection

@section('content')
    <h1>Quizolve - Your Brain's Best Workout</h1>
    <p class="meta">Test your knowledge with thousands of interactive quizzes. Join our community of quiz enthusiasts!</p>

    <h2>Featured Quizzes</h2>
    <div class="grid grid-3">
        @foreach($featured_quizzes as $featured_quiz)
        <div class="card">
            <h3 style="margin-top: 0;">
                <a href="{{ url("/quiz/play/{$featured_quiz->display_id}/" . Str::slug($featured_quiz->title)) }}">
                    {{ $featured_quiz->title }}
                </a>
            </h3>
            <p class="meta">{{ $featured_quiz->category->title }} • {{ $featured_quiz->type }} type • {{ $featured_quiz->time }}s</p>
            <p>{{ Str::limit($featured_quiz->description, 100) }}</p>
            <p><small>By {{ $featured_quiz->user->username }}</small></p>
        </div>
        @endforeach
    </div>

    <h2>Latest Quizzes</h2>
    <div class="grid grid-3">
        @foreach($latest_quizzes as $latest_quiz)
        <div class="card">
            <h3 style="margin-top: 0;">
                <a href="{{ url("/quiz/play/{$latest_quiz->display_id}/" . Str::slug($latest_quiz->title)) }}">
                    {{ $latest_quiz->title }}
                </a>
            </h3>
            <p class="meta">{{ $latest_quiz->category->title }} • {{ $latest_quiz->type }} type • {{ $latest_quiz->time }}s</p>
            <p>{{ Str::limit($latest_quiz->description, 100) }}</p>
            <p><small>By {{ $latest_quiz->user->username }}</small></p>
        </div>
        @endforeach
    </div>
@endsection