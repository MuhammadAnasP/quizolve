<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9"
        xmlns:image="http://www.google.com/schemas/sitemap-image/1.1"
        xmlns:mobile="http://www.google.com/schemas/sitemap-mobile/1.0">

    @foreach($static_pages as $page)
    <url>
        <loc>{{ $page['url'] }}</loc>
        <lastmod>{{ $page['lastmod'] }}</lastmod>
        <changefreq>{{ $page['changefreq'] }}</changefreq>
        <priority>{{ $page['priority'] }}</priority>
    </url>
    @endforeach

    @foreach($quizzes as $quiz)
    <url>
        <loc>{{ url('/quiz/' . $quiz->display_id) }}</loc>
        <lastmod>{{ $quiz->updated_at->toAtomString() }}</lastmod>
        <changefreq>weekly</changefreq>
        <priority>0.8</priority>
        @if($quiz->thumbnail_url)
        <image:image>
            <image:loc>{{ $quiz->thumbnail_url }}</image:loc>
            <image:title>{{ htmlspecialchars($quiz->title) }}</image:title>
        </image:image>
        @endif
    </url>
    @endforeach
</urlset>