@extends('seo.layout')

@section('title', "{$quiz->title} - Interactive Quiz | Quizolve")
@section('description', Str::limit($quiz->description, 160))
@section('og_type', 'article')

@section('structured-data')
<script type="application/ld+json">
{
    "@context": "https://schema.org",
    "@type": "Quiz",
    "name": "{{ $quiz->title }}",
    "description": "{{ $quiz->description }}",
    "about": {
        "@type": "Thing",
        "name": "{{ $quiz->category->title }}"
    },
    "quizType": {{ $quiz->type }},
    "timeRequired": "PT{{ $quiz->time }}S",
    "difficultyLevel": "{{ $quiz->difficulty_level }}",
    "author": {
        "@type": "Person",
        "name": "{{ $quiz->user->username }}"
    },
    "datePublished": "{{ $quiz->created_at->toISOString() }}",
    "publisher": {
        "@type": "Organization",
        "name": "Quizolve"
    }
}
</script>
@endsection

@section('content')
    <h1>{{ $quiz->title }}</h1>
    
    <div class="meta">
        <strong>Category:</strong> {{ $quiz->category->title }} • 
        <strong>Type:</strong> {{ $quiz->type }} • 
        <strong>Time:</strong> {{ $quiz->time }} seconds • 
        <strong>Difficulty:</strong> {{ ucfirst($quiz->difficulty_level) }} • 
        <strong>By:</strong> {{ $quiz->user->username }}
    </div>
    
    <p>{{ $quiz->description }}</p>
    
    <a href="{{ url("/quiz/play/{$quiz->display_id}/" . Str::slug($quiz->title)) }}" class="btn">
        Play This Quiz Now
    </a>

    <h2>Quiz Preview</h2>
    <p>This quiz is {{ $quiz->type }} about {{ $quiz->category->title }}. 
       You'll have {{ $quiz->time }} seconds to complete all questions.</p>

    @if($quiz->question->count() > 0)
    <div class="grid">
        @foreach($quiz->question as $question)
        <div class="card">
            <h3 style="margin-top: 0;">Question {{ $loop->iteration }}</h3>
            <p>{{ $question->title }}</p>
        </div>
        @endforeach
    </div>
    @endif

    @if($related_quizzes->count() > 0)
        <h2>Related Quizzes</h2>
        <div class="grid grid-2">
            @foreach($related_quizzes as $related_quiz)
            <div class="card">
                <h3 style="margin-top: 0;">
                    <a href="{{ url("/quiz/play/{$related_quiz->display_id}/" . Str::slug($related_quiz->title)) }}">
                        {{ $related_quiz->title }}
                    </a>
                </h3>
                <p class="meta">{{ $related_quiz->type }} type • {{ $related_quiz->time }}s</p>
                <p>{{ Str::limit($related_quiz->description, 100) }}</p>
            </div>
            @endforeach
        </div>
    @endif

    @if($category_quizzes->count() > 0)
        <h2>More {{ $quiz->category->title }} Quizzes</h2>
        <div class="grid grid-2">
            @foreach($category_quizzes as $category_quiz)
            <div class="card">
                <h3 style="margin-top: 0;">
                    <a href="{{ url("/quiz/play/{$category_quiz->display_id}/" . Str::slug($category_quiz->title)) }}">
                        {{ $category_quiz->title }}
                    </a>
                </h3>
                <p class="meta">{{ $category_quiz->type }} type • {{ $category_quiz->time }}s</p>
                <p>{{ Str::limit($category_quiz->description, 100) }}</p>
            </div>
            @endforeach
        </div>
    @endif
@endsection