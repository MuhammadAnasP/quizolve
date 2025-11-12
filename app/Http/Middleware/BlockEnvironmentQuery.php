<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;

class BlockEnvironmentQuery
{
    /**
     * Block attempts to manipulate APP_ENV or APP_DEBUG via query string.
     * Mitigates CVE-2024-52301.
     */
    public function handle(Request $request, Closure $next)
    {
        // List of sensitive env variables that should never be in query string
        $blockedParams = ['APP_ENV', 'APP_DEBUG', 'APP_KEY', 'DB_PASSWORD', 'DB_HOST'];

        foreach ($blockedParams as $param) {
            if ($request->query($param) !== null) {
                abort(400, 'Invalid request');
            }
        }

        return $next($request);
    }
}
