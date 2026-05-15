<!-- AddEvent.jsp -->

<%@ page language="java"
contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Add Event</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{
    font-family:'Segoe UI',sans-serif;
    background:linear-gradient(135deg,#6dd5ed,#2193b0);
    min-height:100vh;
}

.main-content{
    display:flex;
    justify-content:center;
    align-items:center;
    padding:40px 20px;
}

.container{
    width:100%;
    max-width:1000px;
    background:rgba(255,255,255,0.18);
    backdrop-filter:blur(14px);
    border-radius:28px;
    padding:40px;
    box-shadow:0 12px 35px rgba(0,0,0,0.25);
    border:1px solid rgba(255,255,255,0.3);
}

.top-title{
    text-align:center;
    margin-bottom:35px;
}

.top-title h2{
    color:white;
    font-size:36px;
    margin-bottom:8px;
}

.top-title p{
    color:#eef7ff;
    font-size:15px;
}

.form-grid{
    display:grid;
    grid-template-columns:1fr 1fr;
    gap:24px;
}

.field{
    display:flex;
    flex-direction:column;
}

.full{
    grid-column:span 2;
}

label{
    margin-bottom:8px;
    color:white;
    font-weight:600;
    font-size:14px;
}

input,
textarea,
select{
    width:100%;
    padding:14px;
    border:none;
    border-radius:14px;
    outline:none;
    font-size:14px;
    background:rgba(255,255,255,0.95);
    transition:0.3s;
}

input:focus,
textarea:focus,
select:focus{
    transform:scale(1.02);
    box-shadow:0 0 10px rgba(255,255,255,0.5);
}

textarea{
    resize:none;
    min-height:110px;
}

.note{
    margin-top:6px;
    font-size:12px;
    color:#f5f5f5;
}

.upload-box{
    background:rgba(255,255,255,0.12);
    border:2px dashed rgba(255,255,255,0.4);
    border-radius:16px;
    padding:20px;
    text-align:center;
}

.upload-box input{
    background:white;
}

.submit-btn{
    width:100%;
    padding:16px;
    border:none;
    border-radius:16px;
    background:linear-gradient(45deg,#00c853,#64dd17);
    color:white;
    font-size:17px;
    font-weight:bold;
    cursor:pointer;
    transition:0.3s;
    box-shadow:0 8px 20px rgba(0,0,0,0.2);
}

.submit-btn:hover{
    transform:translateY(-3px);
    background:linear-gradient(45deg,#00b248,#43c000);
}

.icon{
    margin-right:6px;
}

@media(max-width:850px){

    .form-grid{
        grid-template-columns:1fr;
    }

    .full{
        grid-column:span 1;
    }

    .container{
        padding:25px;
    }

    .top-title h2{
        font-size:28px;
    }
}

</style>

</head>

<body>

<%@ include file="navbar.jsp" %>

<div class="main-content">

<div class="container">

<div class="top-title">

<h2>✨ Create New Event</h2>

<p>
Add orphanage events with schedule, QR code and details
</p>

</div>

<form action="AddEvent"
      method="post"
      enctype="multipart/form-data">

<div class="form-grid">

<div class="field">

<label>
<span class="icon">📌</span>
Event Name
</label>

<input type="text"
       name="event_name"
       placeholder="Enter event name"
       required>

</div>

<div class="field">

<label>
<span class="icon">💰</span>
Budget
</label>

<input type="number"
       name="budget"
       placeholder="Enter budget amount"
       required>

</div>

<div class="field full">

<label>
<span class="icon">📝</span>
Description
</label>

<textarea name="description"
placeholder="Enter complete event description..."
required></textarea>

</div>

<div class="field">

<label>
<span class="icon">📅</span>
Event Date & Time
</label>

<input type="datetime-local"
       name="event_date"
       id="event_date"
       required>

<div class="note">
Past date and time not allowed
</div>

</div>

<div class="field">

<label>
<span class="icon">📍</span>
Location
</label>

<input type="text"
       name="location"
       placeholder="Enter event location"
       required>

</div>

<div class="field">

<label>
<span class="icon">⚡</span>
Status
</label>

<select name="is_active">

<option value="true">
Enable
</option>

<option value="false">
Disable
</option>

</select>

<div class="note">
Completed events become disabled automatically
</div>

</div>

<div class="field full">

<label>
<span class="icon">🖼️</span>
Upload QR Image
</label>

<div class="upload-box">

<input type="file"
       name="qr_code_path"
       accept="image/*"
       required>

</div>

</div>

<div class="full">

<button type="submit"
        class="submit-btn">

🚀 Create Event

</button>

</div>

</div>

</form>

</div>

</div>

<script>

window.onload = function(){

    let now = new Date();

    now.setMinutes(
    now.getMinutes()
    - now.getTimezoneOffset()
    );

    let current =
    now.toISOString().slice(0,16);

    document.getElementById(+
    "event_date"
    ).min = current;
};

</script>

</body>

</html>