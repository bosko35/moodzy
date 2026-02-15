<?php

namespace App\Http\Middleware;

use App\Models\UserAuthToken;
use Closure;
use Illuminate\Http\Request;

class AuthorizeUser
{
    /**
     * Handle an incoming request.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  \Closure(\Illuminate\Http\Request): (\Illuminate\Http\Response|\Illuminate\Http\RedirectResponse)  $next
     * @return \Illuminate\Http\Response|\Illuminate\Http\RedirectResponse
     */
    public function handle(Request $request, Closure $next)
    {
        $authToken = $request->header('authToken');

        if (!$authToken) {
            return response()->json([
                'status' => false,
                'message' => 'Auth Token is missing.',
            ], 401);
        }

        $authTokenRecord = UserAuthToken::where('auth_token', $authToken)->first();

        if (!$authTokenRecord) {
            return response()->json([
                'status' => false,
                'message' => 'Invalid Auth Token.',
            ], 401);
        }

        return $next($request);
    }

}
