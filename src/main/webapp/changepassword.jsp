<%@ page language="java" contentType="text/html; charset=UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Reset Password</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{
    font-family:'Segoe UI';
    background:#eef2f7;
}

/* BOX */

.container{
    width:400px;
    margin:80px auto;
    background:white;
    padding:30px;
    border-radius:15px;
    box-shadow:0 5px 15px rgba(0,0,0,0.1);
}

/* TITLE */

h2{
    text-align:center;
    color:#7c3aed;
    margin-bottom:25px;
}

/* INPUTS */

input{
    width:100%;
    padding:12px;
    margin:12px 0;
    border:1px solid #ccc;
    border-radius:8px;
    font-size:15px;
}

/* BUTTON */

.submit-btn{
    width:100%;
    padding:12px;
    border:none;
    background:#7c3aed;
    color:white;
    border-radius:8px;
    font-size:16px;
    font-weight:bold;
    cursor:pointer;
}

.submit-btn:hover{
    background:#6d28d9;
}

</style>
</head>

<body>

<div class="container">

    <h2>Reset Password</h2>

    <form action="updatepassword.jsp" method="post">

        <!-- CURRENT PASSWORD -->

        <input type="password"
               name="oldPassword"
               placeholder="Enter Current Password"
               required>

        <!-- NEW PASSWORD -->

        <input type="password"
               name="newPassword"
               placeholder="Enter New Password"
               required>

        <!-- CONFIRM PASSWORD -->

        <input type="password"
               name="confirmPassword"
               placeholder="Confirm New Password"
               required>

        <!-- SUBMIT BUTTON -->

        <button type="submit" class="submit-btn">
            Submit
        </button>

    </form>

</div>

</body>
</html>