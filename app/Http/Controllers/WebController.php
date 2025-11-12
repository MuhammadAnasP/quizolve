<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Quiz;
use App\Models\Blog;

class WebController extends Controller
{
    public function seoHome()
    {
        if ($this->isCrawler()) {
            $featured_quizzes = Quiz::with('category')
                ->where('private', 0)
                ->where('status', 'published')
                ->where('featured', 1)
                ->limit(10)
                ->get();

            $latest_quizzes = Quiz::with('category')
                ->where('private', 0)
                ->where('status', 'published')
                ->latest()
                ->take(30)
                ->get();

            return view('seo.home', compact('featured_quizzes', 'latest_quizzes'));
        }
        return view('index');
    }

    public function seoFeatured()
    {
        if ($this->isCrawler()) {
            $featured_quizzes = Quiz::with('category')
                ->where('private', 0)
                ->where('status', 'published')
                ->where('featured', 1)
                ->paginate(30);

            return view('seo.featured', compact('featured_quizzes'));
        }
        return view('index');
    }

    public function seoQuizDetails($display_id, $slug)
    {
        if ($this->isCrawler()) {
            $quiz = Quiz::with(['user', 'category', 'question', 'reactions', 'subcategory'])
                ->where('display_id', $display_id)
                ->where('status', '<>', 'draft')
                ->firstOrFail();

            $quiz_id = $quiz->id;

            $related_quizzes = collect();
            $tags = [];

            if (!empty($quiz->tags)) {
                $tags = array_filter(array_map('trim', preg_split('/\s*\|\s*/', $quiz->tags)));
            }

            $subcategory_ids = $quiz->subcategory->isNotEmpty()
                ? $quiz->subcategory->pluck('id')->toArray()
                : [];

            if (!empty($subcategory_ids) || !empty($tags)) {
                $related_quizzes = Quiz::query()
                    ->where('id', '!=', $quiz_id)
                    ->where('private', 0)
                    ->where('status', 'published')
                    ->where(function ($query) use ($subcategory_ids, $tags) {
                        if (!empty($subcategory_ids)) {
                            $query->orWhereHas('subcategory', function ($q) use ($subcategory_ids) {
                                $q->whereIn('subcategories.id', $subcategory_ids);
                            });
                        }

                        if (!empty($tags)) {
                            $query->orWhere(function ($tagQuery) use ($tags) {
                                foreach ($tags as $tag) {
                                    $tag = trim($tag);
                                    $tagQuery->orWhere(function ($subQuery) use ($tag) {
                                        $subQuery->where('tags', 'like', "$tag")
                                            ->orWhere('tags', 'like', "$tag |%")
                                            ->orWhere('tags', 'like', "%| $tag")
                                            ->orWhere('tags', 'like', "%| $tag |%");
                                    });
                                }
                            });
                        }
                    })
                    ->inRandomOrder()
                    ->take(10)
                    ->get();
            }

            $excluded_ids = $related_quizzes->pluck('id')->toArray();
            $excluded_ids[] = $quiz_id;

            $category_quizzes = Quiz::query()
                ->where('id', '!=', $quiz_id)
                ->where('private', 0)
                ->where('status', 'published')
                ->where('category_id', $quiz['category_id'])
                ->whereNotIn('id', $excluded_ids)
                ->inRandomOrder()
                ->take(10)
                ->get();

            return view('seo.quiz-details', compact('quiz', 'related_quizzes', 'category_quizzes'));
        }
        return view('index');
    }

    public function seoBlog()
    {
        if ($this->isCrawler()) {
            $blogs = Blog::with(['user' => function ($query) {
                $query->select('id', 'username');
            }])->latest()->paginate(30);

            return view('seo.blog', compact('blogs'));
        }
        return view('index');
    }

    public function seoBlogDetails($display_id, $slug)
    {
        if ($this->isCrawler()) {
            $blog = Blog::with(['user' => function ($query) {
                $query->select('id', 'display_id', 'username');
            }])->where('display_id', $display_id)->first();

            return view('seo.blog-details', compact('blog'));
        }
        return view('index');
    }

    public function seoAbout()
    {
        if ($this->isCrawler()) {
            return view('seo.about');
        }
        return view('index');
    }

    public function seoContact()
    {
        if ($this->isCrawler()) {
            return view('seo.contact');
        }
        return view('index');
    }

    public function seoPrivacyPolicy()
    {
        if ($this->isCrawler()) {
            return view('seo.privacy-policy');
        }
        return view('index');
    }

    private function isCrawler()
    {
        $userAgent = request()->header('User-Agent', '');
        $crawlers = [
            'googlebot',
            'bingbot',
            'slurp',
            'duckduckbot',
            'baiduspider',
            'yandexbot',
            'facebookexternalhit',
            'twitterbot',
            'linkedinbot',
            'whatsapp',
            'telegrambot',
            'pinterest',
            'redditbot',
            'slackbot',
            'discordbot',
            'applebot',
            'embedly',
            'quora link preview'
        ];

        return preg_match('/' . implode('|', $crawlers) . '/i', $userAgent);
    }

    /**
     * Generate dynamic XML sitemap for all published, public quizzes.
     */
    public function sitemap()
    {
        $staticPages = [
            ['url' => url('/'), 'lastmod' => now()->toAtomString(), 'changefreq' => 'daily', 'priority' => '1.0'],
            ['url' => url('/featured'), 'lastmod' => now()->toAtomString(), 'changefreq' => 'daily', 'priority' => '0.9'],
            ['url' => url('/blog'), 'lastmod' => now()->toAtomString(), 'changefreq' => 'weekly', 'priority' => '0.7'],
            ['url' => url('/about'), 'lastmod' => now()->toAtomString(), 'changefreq' => 'monthly', 'priority' => '0.5'],
            ['url' => url('/contact'), 'lastmod' => now()->toAtomString(), 'changefreq' => 'monthly', 'priority' => '0.5'],
            ['url' => url('/privacy-policy'), 'lastmod' => now()->toAtomString(), 'changefreq' => 'yearly', 'priority' => '0.3'],
        ];

        $quizzes = Quiz::where('status', 'published')
            ->where('private', 0)
            ->orderBy('updated_at', 'desc')
            ->select(['id', 'display_id', 'title', 'updated_at'])
            ->paginate(50000);

        $xml = view('sitemap.xml', [
            'static_pages' => $staticPages,
            'quizzes' => $quizzes,
        ])->render();

        return response($xml, 200)
            ->header('Content-Type', 'application/xml')
            ->header('Cache-Control', 'public, max-age=86400');
    }

    /**
     * Sitemap index for multiple sitemaps (if > 50k quizzes).
     */
    public function sitemapIndex()
    {
        $quizCount = Quiz::where('status', 'published')->where('private', 0)->count();
        $sitemapCount = ceil($quizCount / 50000);

        $sitemaps = [];
        for ($i = 1; $i <= $sitemapCount; $i++) {
            $sitemaps[] = [
                'loc' => url("/sitemap-{$i}.xml"),
                'lastmod' => now()->toAtomString(),
            ];
        }

        $xml = view('sitemap.index', compact('sitemaps'))->render();

        return response($xml, 200)->header('Content-Type', 'application/xml');
    }

    /**
     * Safely redirect to internal URLs only.
     * Prevents open redirect vulnerability.
     */
    public function redirect(Request $request)
    {
        $redirectTo = $request->query('redirect_to', '/');

        if (!$this->isInternalUrl($redirectTo)) {
            return redirect('/');
        }

        return redirect($redirectTo);
    }

    private function isInternalUrl(string $url): bool
    {
        if (preg_match('#^(https?:|//)#i', $url)) {
            $parsedUrl = parse_url($url);
            $appHost = parse_url(config('app.url'), PHP_URL_HOST);

            return isset($parsedUrl['host']) && $parsedUrl['host'] === $appHost;
        }

        return str_starts_with($url, '/') && !str_starts_with($url, '//');
    }
}
