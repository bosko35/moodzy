<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;

class CheckHeader
{
    public function handle(Request $request, Closure $next)
    {
        $apiKey = $request->header('apiKey');

        if (!$apiKey || $apiKey !== env('API_KEY')) {
            return response()->json([
                'status' => false,
                'message' => 'Invalid or missing API key.',
            ], 401);
        }


        return $next($request);
    }
}
