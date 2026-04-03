<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Success</title>
</head>
<body>

<h2>Login Successful ✅</h2>

<p><b>Aadhaar Number:</b> <%= request.getAttribute("aadhaar") %></p>
<p><b>Mobile Number:</b> <%= request.getAttribute("mobile") %></p>



</body>
</html>
