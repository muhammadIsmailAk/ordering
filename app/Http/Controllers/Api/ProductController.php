<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Http;


class ProductController extends Controller
{
    public function fetchFakeProducts($id)
    {
         $response = Http::get("https://fakestoreapi.com/products/{$id}");
          if ($response->failed()) {
            return response()->json([ 'error' => 'Product not found'  ], 404);
        }
         return $response->json();
    }
}



