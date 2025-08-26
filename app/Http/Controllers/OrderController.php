<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Jobs\ProcessOrderJob;
use App\Models\Order;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\Rule;
use Illuminate\Support\Facades\Validator;


class OrderController extends Controller
{
    //

    public function store(Request $request)
    {
    
    $rules = [
        'user_id'        => ['required','integer'],
        'amount'         => ['required','numeric','min:1'],
        'customer_email' => ['required','email'],
        'meta'           => ['array','nullable'],
    ];

    $messages = [
        'user_id.required' => 'User ID is required',
        'amount.required'  => 'Amount is required',
        'amount.numeric'   => 'Amount must be a number',
        'customer_email.required' => 'Ecustomer_email is required',
        'customer_email.email'    => 'customer_email format is invalid',
    ];

    $validator = Validator::make($request->all(), $rules, $messages);

    if ($validator->fails()) {
        return response()->json([
            'status'  => 'warning',
            'message' => $validator->errors()->first()
        ], 422); 
    }
    $data = $validator->validated();
    
    // Create order in transaction
    $order = DB::transaction(function () use ($data) {
        return Order::create([
            'user_id'        => $data['user_id'],
            'amount'         => $data['amount'],
            'status'         => 'pending',
            'customer_email' => $data['customer_email'], 
            'meta'           => $data['meta'] ?? null,
        ]);
    });
    
    // Dispatch async processing AFTER commit
    ProcessOrderJob::dispatch($order->id)->afterCommit();
    return response()->json([
        'success' => true,
        'order_id' => $order->id,
        'customer_email' => $order->customer_email,
        'status' => $order->status,
        'message' => 'Order created and processing started.'
    ], 201);
}

}
