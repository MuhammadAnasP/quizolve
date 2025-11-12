<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;

class ForceHttps
{
    public function handle(Request $request, Closure $next)
    {
        if (!$request->secure() && app()->environment('production')) {
            $httpsUrl = preg_replace('/^http:/i', 'https:', $request->fullUrl());
            return redirect()->to($httpsUrl, 301);
        }

        return $next($request);
    }
}
