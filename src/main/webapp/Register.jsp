<!DOCTYPE html>
<html>
<head>
    <title>Register</title>

<style>

body{
    font-family:'Segoe UI', Arial;
    margin:0;
    background:linear-gradient(135deg,#667eea,#764ba2);
}

/* MAIN */

.main-container{
    display:flex;
    justify-content:center;
    align-items:center;
    min-height:calc(100vh - 80px);
    padding:20px;
}

/* FORM BOX */

.container{
    width:400px;
    padding:30px;
    background:rgba(255,255,255,0.95);
    border-radius:15px;
    box-shadow:0 8px 20px rgba(0,0,0,0.2);
}

.container h2{
    text-align:center;
    margin-bottom:20px;
    color:#333;
}

/* INPUTS */

input,
textarea{
    width:100%;
    padding:12px;
    margin:10px 0;
    border:1px solid #ccc;
    border-radius:8px;
    font-size:15px;
    box-sizing:border-box;
}

textarea{
    resize:none;
    height:80px;
}

/* BUTTON */

button{
    width:100%;
    padding:12px;
    background:#4f46e5;
    color:white;
    border:none;
    border-radius:8px;
    font-size:16px;
    cursor:pointer;
}

button:hover{
    background:#4338ca;
}

</style>

</head>

<body>

<jsp:include page="navbar.jsp"/>

<div class="main-container">

<div class="container">

<h2>User Registration</h2>

<form action="register" method="post">

    <input type="number" name="userid" placeholder="Enter User ID" required />

    <input type="text" name="name" placeholder="Enter Name" required />

    <input type="email" name="email" placeholder="Enter Email" required />

    <input type="text" name="mobile" placeholder="Enter Mobile Number" required />

    <input type="password" name="password" placeholder="Enter Password" required />

    <textarea name="address" placeholder="Enter Address" required></textarea>

    <button type="submit">Register</button>

</form>

</div>
</div>

</body>
</html>