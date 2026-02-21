<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\{OrderController, CartController, ProductController};


Route::post('/orders', [OrderController::class, 'store']);
// Route::get('/test', [OrderController::class, 'test']);

Route::get('/fake-products/{id}', [ProductController::class, 'fetchFakeProducts']);
Route::post('/cart/add', [CartController::class, 'add']);


// Route::get('/user', function (Request $request) {
//     return $request->user();
// })->middleware('auth:sanctum');
