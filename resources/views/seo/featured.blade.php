@extends('seo.layout')

@section('title', 'Featured Quizzes - Most Popular Interactive Tests | Quizolve')
@section('description', 'Explore our featured and most popular quizzes. Test your knowledge with handpicked interactive quizzes on various topics. Updated regularly with new content.')

@section('content')
    <h1>Featured Quizzes</h1>
    <p class="meta">Handpicked quizzes selected for quality and popularity. Updated regularly.</p>

    <div class="grid grid-3">
        @foreach($featured_quizzes as $featured_quiz)
        <div class="card">
            <h3 style="margin-top: 0;">
                <a href="{{ url("/quiz/play/{$featured_quiz->display_id}/" . Str::slug($featured_quiz->title)) }}">
                    {{ $featured_quiz->title }}
                </a>
            </h3>
            <p class="meta">
                {{ $featured_quiz->category->title }} • 
                {{ $featured_quiz->type }} type • 
                {{ $featured_quiz->time }}s
            </p>
            <p>{{ Str::limit($featured_quiz->description, 120) }}</p>
            <p><small>Created by {{ $featured_quiz->user->username }}</small></p>
        </div>
        @endforeach
    </div>

    @if($featured_quizzes->hasPages())
    <div style="margin-top: 2rem; text-align: center;">
        @if($featured_quizzes->currentPage() > 1)
            <a href="{{ $featured_quizzes->previousPageUrl() }}">← Previous</a>
        @endif
        
        <span style="margin: 0 1rem;">Page {{ $featured_quizzes->currentPage() }} of {{ $featured_quizzes->lastPage() }}</span>
        
        @if($featured_quizzes->hasMorePages())
            <a href="{{ $featured_quizzes->nextPageUrl() }}">Next →</a>
        @endif
    </div>
    @endif
@endsection