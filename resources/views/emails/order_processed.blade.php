<!DOCTYPE html>
<html>
<head>
    <title>Order Confirmation</title>
</head>
<body>
    <h2>Thank you for your order!</h2>
    <p>Your order <strong>#{{ $order->id }}</strong> has been processed successfully.</p>
    <p>Status: {{ ucfirst($order->status) }}</p>
</body>
</html>
