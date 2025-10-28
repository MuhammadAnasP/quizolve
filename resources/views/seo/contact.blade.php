@extends('seo.layout')

@section('title', 'Contact Quizolve - Get in Touch')
@section('description', 'Have questions or feedback? Contact the Quizolve team. We\'re here to help with platform issues, suggestions, or partnership opportunities.')

@section('structured-data')
<script type="application/ld+json">
{
    "@context": "https://schema.org",
    "@type": "ContactPage",
    "name": "Contact Quizolve",
    "description": "Get in touch with the Quizolve team",
    "publisher": {
        "@type": "Organization",
        "name": "Quizolve"
    }
}
</script>
@endsection

@section('content')
    <h1>Contact Quizolve</h1>
    <p class="meta">We'd love to hear from you! Get in touch with any questions, feedback, or suggestions.</p>

    <div class="grid grid-2">
        <div class="card">
            <h2 style="margin-top: 0;">General Inquiries</h2>
            <p>Have questions about how Quizolve works? Need help with your account? We're here to help!</p>
        </div>
        
        <div class="card">
            <h2 style="margin-top: 0;">Technical Support</h2>
            <p>Experiencing technical issues? Let us know so we can improve your Quizolve experience.</p>
        </div>
        
        <div class="card">
            <h2 style="margin-top: 0;">Suggestions</h2>
            <p>Have ideas for new features or improvements? We're always looking for ways to make Quizolve better.</p>
        </div>
        
        <div class="card">
            <h2 style="margin-top: 0;">Partnerships</h2>
            <p>Interested in partnering with Quizolve? Reach out to discuss collaboration opportunities.</p>
        </div>
    </div>

    <h2>Get in Touch</h2>
    <p>For the fastest response, please use our interactive contact form in the main application:</p>
    
    <a href="/contact" class="btn">Open Contact Form</a>

    <div style="margin-top: 2rem; padding: 1.5rem; background: #f0f9ff; border-radius: 8px;">
        <h3 style="margin-top: 0;">Response Time</h3>
        <p>We typically respond to all inquiries within <strong>24-48 hours</strong>. For urgent matters, please mention "URGENT" in your message.</p>
    </div>
@endsection