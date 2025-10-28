@extends('seo.layout')

@section('title', 'About Quizolve - Your Brain\'s Best Workout')
@section('description', 'Learn about Quizolve - the interactive quiz platform where you can test your knowledge, create custom quizzes, and challenge friends. Join our community today!')

@section('structured-data')
<script type="application/ld+json">
{
    "@context": "https://schema.org",
    "@type": "AboutPage",
    "name": "About Quizolve",
    "description": "Interactive quiz platform for testing knowledge and creating custom quizzes",
    "publisher": {
        "@type": "Organization",
        "name": "Quizolve",
        "url": "{{ url('/') }}"
    }
}
</script>
@endsection

@section('content')
    <h1 class="text-3xl mb-5">About us</h1>

    <p>Welcome to Quizolv - Your brain's best workout!</p><br>

    <p>
        At Quizolv, we believe that learning should be as engaging and enjoyable as it is educational. Our mission is
        simple: to provide you with an interactive platform where you can
        challenge your mind, expand your knowledge, and have a blast doing it!
    </p>

    <h1 class="text-md font-bold mt-5">Who we are</h1>

    <p>
        Quizolv was founded with the vision of transforming the traditional quiz experience. We are a team of passionate
        quiz and trivia enthusiasts dedicated to creating a quiz app
        that not only tests your knowledge but also keeps you coming back for more. We combine our expertise to craft
        quizzes that are both fun and intellectually stimulating.
    </p>

    <h1 class="text-md font-bold mt-5">What we offer</h1>
    <p>
        Diverse Quiz Categories: From general knowledge and science to pop culture and history, Quizolv offers a wide range
        of topics to suit all interests and knowledge levels.<br>
        Interactive Learning: Our quizzes are designed to be engaging and challenging, offering instant feedback to help you
        learn and grow with each question.<br>
        Personalized Experience: Track your progress, earn badges, and compete with friends or players worldwide. Whether
        you're a trivia novice or a seasoned quiz master, Quizolv adapts to your skill level and interests.<br>
        Regular Updates: We constantly update our quiz library with new and exciting content to keep you entertained and
        informed.
    </p>

    <h1 class="text-md font-bold mt-5">Our philosophy</h1>
    <p>
        At Quizolv, we believe that exercising your brain should be both fun and rewarding. We're committed to providing a
        platform where learning meets play, helping you stay sharp and curious in a dynamic and enjoyable way.
    </p>

    <h1 class="text-md font-bold mt-5">Join the Quizolv community</h1>
    <p>
        Ready to put your brain to the test? Dive into the world of quizzes with Quizolv and experience your brain's best
        workout.
        Whether you're here to challenge yourself, learn something new, or just have fun, we're excited to have you with us
        on this journey.
    </p>

    <h1 class="text-md font-bold mt-5">Contact us</h1>
    <p>
        We'd love to hear from you! Share your feedback, suggestions, or just say hello. Follow us on social media or
        contact us <router-link to="/contact" target="_blank" class="underline text-blue-500">here</router-link> to stay
        updated on the latest
        features and quizzes.
    </p>

    <p>Thank you for choosing Quizolv. Here's to endless learning and fun!</p><br>

    <p>Team Quizolv</p>
@endsection