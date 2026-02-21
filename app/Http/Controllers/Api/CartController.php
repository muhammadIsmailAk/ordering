<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;

class CartController extends Controller
{

public function add(Request $request)
{
    $cart = session()->get('cart', []);
    $id = $request->id;

    if(isset($cart[$id])) {
        $cart[$id]['quantity']++;
    } else {
        $cart[$id] = [
            "name" => $request->name,
            "price" => $request->price,
            "quantity" => 1
        ];
    }
    session()->put('cart', $cart);

    return response()->json(['message' => 'Added to cart']);
    
    }
}
