<?php

namespace App\Jobs;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Mail;
use App\Models\Order;
use App\Mail\OrderProcessedMail;

class ProcessOrderJob implements ShouldQueue
{
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    public $tries = 3;
    public $backoff = 10;
    

    public function __construct(public int $orderId) {
        
    }

    public function handle()
    {
        DB::transaction(function () {
            $order = Order::findOrFail($this->orderId);        
            $order->update(['status' => 'processed']);

            try {            
                Mail::to($order->customer_email)->send(new OrderProcessedMail($order));
            } catch (\Throwable $e) {            
                $order->update(['status' => 'mail_failed']);
                \Log::error("Mail sending failed for Order #{$order->id}: ".$e->getMessage());
                throw $e; 
            }
        });
    }


    public function failed(\Throwable $e): void
    {
        if ($order = Order::find($this->orderId)) {
            $order->update(['status' => 'failed']);
        }
        
        \Log::error("ProcessOrderJob permanently failed for Order #{$this->orderId}. Error: ".$e->getMessage());
    }

}
