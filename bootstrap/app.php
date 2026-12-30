<?php

use App\Http\Middleware\BlockEnvironmentQuery;
use Illuminate\Foundation\Application;
use Illuminate\Foundation\Configuration\Exceptions;
use Illuminate\Foundation\Configuration\Middleware;
use App\Http\Middleware\IsAdmin;
use App\Http\Middleware\SecurityHeaders;
use App\Http\Middleware\ForceHttps;

return Application::configure(basePath: dirname(__DIR__))
    ->withRouting(
        web: __DIR__ . '/../routes/web.php',
        api: __DIR__ . '/../routes/api.php',
        commands: __DIR__ . '/../routes/console.php',
        health: '/up',
    )
    ->withMiddleware(function (Middleware $middleware) {
        $middleware->prepend(BlockEnvironmentQuery::class);
        $middleware->statefulApi();
        $middleware->web(prepend: [ForceHttps::class, SecurityHeaders::class]);
        $middleware->api(prepend: [ForceHttps::class, SecurityHeaders::class]);
        $middleware->alias([
            'admin' => IsAdmin::class,
            'security.headers' => SecurityHeaders::class,
            'force.https' => ForceHttps::class,
        ]);
    })
    ->withExceptions(function (Exceptions $exceptions) {
        //
    })->create();
