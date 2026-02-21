<?php
namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\{Product, Order};
use Illuminate\Support\Facades\DB;

class OrderController extends Controller
{
    public function store(Request $request)
    {
        $request->validate([
            'product_id' => 'required|exists:products,id',
            'quantity' => 'required|integer|min:1'
        ]);

        try {
            $order = DB::transaction(function () use ($request) {

                $product = Product::where('id', $request->product_id)
                    ->lockForUpdate()
                    ->first();

                if (!$product) {
                    return response()->json(['error' => 'Product not found'], 404);
                }

                if ($product->stock < $request->quantity) {
                    return response()->json(['error' => 'Insufficient stock'], 400);
                }

                $product->decrement('stock', $request->quantity);

                $order = Order::create([
                    'product_id' => $product->id,
                    'quantity' => $request->quantity,
                    'total_price' => $product->price * $request->quantity
                ]);

                return $order;
            });

            return response()->json([
                'message' => 'Order created successfully',
                'order' => $order
            ]);

        } catch (\Exception $e) {
            return response()->json(['error' => 'Something went wrong'], 500);
        }
    }

    public function test(){
        dd('sdf');
    }
}
