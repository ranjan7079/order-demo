<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\OrderController;
use Illuminate\Support\Facades\Mail;
/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
|
| Here is where you can register API routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| is assigned the "api" middleware group. Enjoy building your API!
|
*/

Route::middleware('auth:sanctum')->get('/user', function (Request $request) {
    return $request->user();
});
Route::post('/orders', [OrderController::class, 'store']);


Route::get('/test-mail', function () {
    Mail::raw('This is a test email using Mailtrap!', function ($message) {
        $message->to('sharmaranjan7079@gmail.com')
                ->subject('Mailtrap Test');
    });

    return 'Mail sent!';
});
