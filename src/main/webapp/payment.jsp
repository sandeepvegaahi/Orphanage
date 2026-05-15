<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>QR Payment</title>

<style>
body{
    font-family:'Segoe UI';
    background:#eef2f7;
}

.card{
    max-width:500px;
    margin:auto;
    margin-top:50px;
    background:white;
    padding:30px;
    border-radius:15px;
    text-align:center;
    box-shadow:0 5px 15px rgba(0,0,0,0.1);
}

.qr-image{
    width:220px;
    height:220px;
    border:4px solid #16a34a;
    border-radius:15px;
    padding:10px;
    margin-top:15px;
    background:white;
}

label{
    display:block;
    margin-top:15px;
    text-align:left;
    font-weight:bold;
    color:#2563eb;
}

input{
    width:100%;
    padding:12px;
    margin-top:10px;
    border:1px solid #ccc;
    border-radius:10px;
    font-size:16px;
}

button{
    width:100%;
    margin-top:20px;
    padding:14px;
    background:green;
    color:white;
    border:none;
    border-radius:10px;
    font-size:18px;
    cursor:pointer;
}
</style>
</head>

<body>

<div class="card">

<h2>Scan QR & Pay</h2>

<!-- ✅ CORRECT QR IMAGE PATH -->
<img src=".images/QRSPNJ2.jpg"
     alt="QR Code"
     class="qr-image">

<form action="donation" method="post">

    <!-- HIDDEN VALUES -->
    <input type="hidden"
           name="event_id"
           value="<%=request.getParameter("event_id")%>">

    <input type="hidden"
           name="user_id"
           value="<%=request.getParameter("user_id")%>">

    <input type="hidden"
           name="donation_type"
           value="MONEY">

    <input type="hidden"
           name="amount"
           value="<%=request.getParameter("amount")%>">

    <!-- TRANSACTION ID -->
    <label>Transaction ID</label>

    <input type="text"
           name="payment_proof"
           placeholder="Enter Transaction ID"
           required>

    <button type="submit">
        Submit Payment
    </button>

</form>

</div>

</body>
</html>