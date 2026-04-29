<!DOCTYPE html>
<html>
<head>
    <title>Login</title>

<style>
    body {
        font-family: 'Segoe UI', Arial;
        margin: 0;
        background: linear-gradient(135deg, #667eea, #764ba2);
    }

    /* CENTER CONTENT BELOW NAVBAR */
    .main-container {
        display: flex;
        justify-content: center;
        align-items: center;
        height: calc(100vh - 80px);
    }

    .container {
        width: 350px;
        padding: 25px;
        background: rgba(255,255,255,0.95);
        border-radius: 15px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.2);
    }

    h2 {
        text-align: center;
        margin-bottom: 20px;
    }

    input {
        width: 100%;
        padding: 10px;
        margin: 10px 0;
        border-radius: 8px;
        border: 1px solid #ccc;
    }

    button {
        width: 100%;
        padding: 12px;
        border: none;
        border-radius: 8px;
        color: white;
        cursor: pointer;
    }

    #loginForm button {
        background: linear-gradient(135deg, #4f46e5, #4338ca);
    }

    #forgotForm button {
        background: linear-gradient(135deg, #16a34a, #15803d);
    }

    .link {
        text-align: center;
        display: block;
        margin-top: 10px;
        color: #4f46e5;
        cursor: pointer;
    }

    .back-btn {
        margin-top: 10px;
        background: linear-gradient(135deg, #2563eb, #1d4ed8);
    }
</style>

<script>
    function showForgot() {
        document.getElementById("loginForm").style.display = "none";
        document.getElementById("forgotForm").style.display = "block";
    }

    function showLogin() {
        document.getElementById("forgotForm").style.display = "none";
        document.getElementById("loginForm").style.display = "block";
    }
</script>

</head>

<body>

<!-- ✅ NAVBAR INCLUDED -->
<jsp:include page="navbar.jsp"/>

<div class="main-container">

<div class="container">

<!-- LOGIN FORM -->
<div id="loginForm">
    <h2>Login</h2>

    <form action="login" method="post">
        <input type="email" name="email" placeholder="Email" required />
        <input type="password" name="password" placeholder="Password" required />
        <button type="submit">Login</button>
    </form>

    <span class="link" onclick="showForgot()">Forgot Password</span>

    <form action="index.jsp">
      
    </form>
</div>

<!-- FORGOT PASSWORD -->
<div id="forgotForm" style="display:none;">
    <h2>Reset Password</h2>

    <form action="forgot" method="post">
        <input type="email" name="email" placeholder="Enter Email" required />
        <input type="password" name="newPassword" placeholder="New Password" required />
        <button type="submit">Reset Password</button>
    </form>

    <span class="link" onclick="showLogin()">Back to Login</span>
</div>

</div>

</div>

</body>
</html>