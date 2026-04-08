<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Login</title>
    <style>
        body {
            font-family: Arial;
            margin: 0;
            background: linear-gradient(to right, #667eea, #764ba2);
        }

        .container {
            display: flex;
            height: calc(100vh - 70px); /* adjust based on header height */
            justify-content: center;
            align-items: center;
        }

        .login-box {
            background: white;
            padding: 30px;
            border-radius: 10px;
            width: 320px;
            box-shadow: 0 0 15px rgba(0,0,0,0.2);
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
        }

        label {
            font-size: 14px;
        }

        input {
            width: 100%;
            padding: 10px;
            margin: 8px 0 15px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        button {
            width: 100%;
            padding: 10px;
            background: #667eea;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .error {
            color: red;
            text-align: center;
        }
    </style>
</head>
<body>

<!-- ✅ Header Include -->
<jsp:include page="header.jsp" />

<div class="container">
    <div class="login-box">
        <h2>Admin Login</h2>

<form action="AdminLoginServlet.jsp" method="post" autocomplete="off">

    
    <input type="text" name="fakeuser" style="display:none">
    <input type="password" name="fakepass" style="display:none">

    <label>Username</label>
    <input type="text" name="username" required autocomplete="off">

    <label>Password</label>
    <input type="password" name="password" required autocomplete="new-password">

    <button type="submit">Login</button>
</form>
        

        <div class="error">
            <%
                String error = (String) request.getAttribute("error");
                if(error != null){
                    out.print(error);
                }
            %>
        </div>
    </div>
</div>

</body>
</html>