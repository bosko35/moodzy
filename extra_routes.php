
Route::get('/test-set', function() {
    session(['test_key' => 'Hello World']);
    return 'Session Set ' . session()->getId();
});
Route::get('/test-get', function() {
    return 'Value: ' . session('test_key', 'Not Found');
});
