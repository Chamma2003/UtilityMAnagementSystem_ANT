<!DOCTYPE html>
<html>
<head>
    <title>Login | Utility Management System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<div class="container">
    <div class="card" style="max-width:400px;margin:auto;margin-top:100px;">

        <h2 style="text-align:center;">System Login</h2>

        <form action="LoginServlet" method="post">

            <label>Username</label>
            <input type="text" name="username" required>

            <label>Password</label>
            <input type="password" name="password" required>

            <button>Login</button>

        </form>

        <p style="text-align:center;color:red;">
            <%= request.getParameter("error") != null ? "Invalid login!" : "" %>
        </p>

    </div>
</div>

</body>
</html>
