<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Aadhaar Login</title>

<style>
body {
    background: #f2f2f2;
    font-family: Arial;
}
.box {
    width: 350px;
    margin: 100px auto;
    background: white;
    padding: 20px;
    border-radius: 10px;
    box-shadow: 0 0 10px gray;
}
h2 {
    text-align: center;
}
label {
    font-weight: bold;
}
input {
    width: 100%;
    padding: 8px;
    margin-top: 8px;
}
button {
    width: 100%;
    padding: 10px;
    background: green;
    color: white;
    border: none;
    margin-top: 15px;
}
.error {
    color: red;
    text-align: center;
    margin-top: 10px;
}
</style>

</head>
<body>

<div class="box">
    <h2>Aadhaar Login</h2>

   
    <%
        String msg = (String) request.getAttribute("error");
        if (msg != null) {
    %>
        <div class="error"><%= msg %></div>
    <%
        }
    %>

    <form action="loginData" method="post">
        <label>Aadhaar Number</label>
        <input type="text" name="aadhaar" required>

        <label>Mobile Number</label>
        <input type="text" name="mobile" required>

        <label>Password</label>
        <input type="password" name="password" required>

        <button type="submit">Login</button>
    </form>
</div>

</body>
</html>
