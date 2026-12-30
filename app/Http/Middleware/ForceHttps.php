<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;

class ForceHttps
{
    public function handle(Request $request, Closure $next)
    {
        // Behind a TLS-terminating proxy the request arrives as plain HTTP; redirecting it would loop.
        $is_secure = $request->secure() || $request->header('X-Forwarded-Proto') === 'https';

        if (!$is_secure && app()->environment('production')) {
            $httpsUrl = preg_replace('/^http:/i', 'https:', $request->fullUrl());
            return redirect()->to($httpsUrl, 301);
        }

        return $next($request);
    }
}
