<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Donation Page</title>

<style>

body{
    font-family:'Segoe UI';
    background:#eef2f7;
    margin:0;
}

.container{
    width:90%;
    margin:auto;
    padding:30px;
}

.card{
    background:white;
    max-width:750px;
    margin:auto;
    padding:35px;
    border-radius:15px;
    box-shadow:0 5px 15px rgba(0,0,0,0.1);
}

h2{
    text-align:center;
    color:#2563eb;
}

label{
    font-weight:bold;
}

input, select, textarea{
    width:100%;
    padding:12px;
    margin-top:10px;
    margin-bottom:15px;
    border-radius:10px;
    border:1px solid #ccc;
}

.section{
    display:none;
    margin-top:20px;
}

button{
    width:100%;
    padding:14px;
    background:#16a34a;
    color:white;
    border:none;
    border-radius:10px;
    font-size:18px;
    cursor:pointer;
}

.qr{
    width:220px;
    display:block;
    margin:auto;
    margin-top:15px;
    border:3px solid #2563eb;
    border-radius:10px;
    padding:5px;
}

</style>

<script>

function showDonationType(){

    let type = document.getElementById("donation_type").value;

    document.getElementById("moneySection").style.display = "none";
    document.getElementById("itemSection").style.display = "none";

    if(type === "MONEY"){
        document.getElementById("moneySection").style.display = "block";
    }

    if(type === "ITEM"){
        document.getElementById("itemSection").style.display = "block";
    }
}

</script>

</head>

<body>
<jsp:include page="unavbar.jsp"/>

<div class="container">

<div class="card">

<h2>Donation Form</h2>

<form action="donation" method="post">

<!-- HIDDEN -->
<input type="hidden" name="event_id" value="<%=request.getParameter("event_id")%>">
<input type="hidden" name="user_id" value="<%=session.getAttribute("user_id").toString()%>">
<input type="hidden" name="donor_name" value="<%= session.getAttribute("name").toString()%>">
<input type="hidden" name="mobile" value=" <%= session.getAttribute("mobile").toString()%> ">

<!-- DONATION TYPE -->

<label>Select Donation Type</label>

<select name="donation_type"
        id="donation_type"
        onchange="showDonationType()"
        required>

    <option value="">Select</option>

    <option value="MONEY">
        Donation Amount
    </option>

    <option value="ITEM">
        Item Donation
    </option>

</select>

<!-- ================= MONEY DONATION ================= -->

<div id="moneySection" class="section">

    <h3>Money Donation</h3>

    <!-- QR IMAGE -->

    <img src="./images/QRSPNJ2.jpg" class="qr">
        

    <label>Enter Amount</label>

    <input type="number"
           name="amount"
           placeholder="Enter Amount"
           min="1"
           required>

    <label>Enter Transaction ID</label>

    <input type="text"
           name="payment_proof"
           placeholder="Transaction ID">

    <input type="hidden"
           name="item_category"
           value="Money Donation">

    <input type="hidden"
           name="item_description"
           value="Online Payment">

    <button type="submit">

        Submit Donation

    </button>

</div>

<!-- ================= ITEM DONATION ================= -->

<div id="itemSection" class="section">

    <h3>Item Donation</h3>

    <input type="text"
           name="house_no"
           placeholder="House No">

    <input type="text"
           name="street"
           placeholder="Street">

    <input type="text"
           name="city"
           placeholder="City">

    <input type="text"
           name="district"
           placeholder="District">

    <input type="text"
           name="state"
           placeholder="State">

    <input type="number"
           name="quantity"
           placeholder="Quantity">

    <input type="text"
           name="item_category"
           placeholder="Item Category">

    <textarea name="item_description"
              placeholder="Item Description"></textarea>

    <button type="submit">

        Submit Item Donation

    </button>

</div>

</form>

</div>

</div>

</body>
</html>