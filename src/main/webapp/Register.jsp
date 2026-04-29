<!DOCTYPE html>
<html>
<head>
    <title>Register</title>

    <style>
        body {
            font-family: 'Segoe UI', Arial;
            margin: 0;
            background: linear-gradient(135deg, #4facfe, #00f2fe);
        }

        /* CENTER FORM */
        .main-container {
            display: flex;
            justify-content: center;
            align-items: center;
            height: calc(100vh - 80px);
        }

        .container {
            width: 360px;
            padding: 25px;
            background: rgba(255, 255, 255, 0.9);
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            backdrop-filter: blur(10px);
        }

        h2 {
            text-align: center;
            color: #2563eb;
            margin-bottom: 20px;
        }

        input, textarea {
            width: 100%;
            padding: 10px;
            margin: 10px 0;
            border-radius: 8px;
            border: 1px solid #ccc;
        }

        button {
            width: 100%;
            padding: 12px;
            background: linear-gradient(135deg, #2563eb, #1d4ed8);
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
        }

        /* LOGIN LINK */
       
    </style>
</head>

<body>

<!-- ✅ NAVBAR -->
<jsp:include page="navbar.jsp"/>

<div class="main-container">

    <div class="container">

        <h2>Register</h2>

        <form action="register" method="post">
            <input type="text" name="name" placeholder="Name" required />
            <input type="email" name="email" placeholder="Email" required />
            <input type="text" name="mobile" placeholder="Mobile" required />
            <input type="password" name="password" placeholder="Password" required />
            <textarea name="address" placeholder="Address"></textarea>
            <button type="submit">Register</button>
        </form>
<a href="login.jsp" class="login-link">Login</a>
    </div>

</div>

</body>
</html>