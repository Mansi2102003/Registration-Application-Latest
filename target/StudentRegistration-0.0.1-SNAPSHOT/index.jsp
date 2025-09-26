<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Student Registration Form</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f9;
            margin: 0;
            padding: 0;
        }
        .container {
            max-width: 600px;
            margin: 50px auto;
            background: #fff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0px 0px 10px rgba(0,0,0,0.1);
        }
        h2 {
            text-align: center;
            color: #333;
        }
        form {
            display: flex;
            flex-direction: column;
        }
        label {
            margin-top: 15px;
            font-weight: bold;
        }
        input[type="text"],
        input[type="email"],
        input[type="number"] {
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            margin-top: 5px;
            font-size: 14px;
        }
        select {
            padding: 10px;
            border-radius: 4px;
            margin-top: 5px;
            border: 1px solid #ccc;
        }
        input[type="submit"] {
            margin-top: 20px;
            padding: 12px;
            background-color: #4CAF50;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
        }
        input[type="submit"]:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>Student Registration Form</h2>
    <form action="StudentServlet" method="post">
        <label for="name">Student Name</label>
        <input type="text" id="name" name="name" required>

        <label for="fatherName">Father's Name</label>
        <input type="text" id="fatherName" name="fatherName" required>

        <label for="motherName">Mother's Name</label>
        <input type="text" id="motherName" name="motherName" required>

        <label for="email">Email</label>
        <input type="email" id="email" name="email" required>

        <label for="phone">Phone Number</label>
        <input type="text" id="phone" name="phone" required>

        <label for="address">Address</label>
        <input type="text" id="address" name="address">

        <label for="course">Course</label>
        <input type="text" id="course" name="course" required>

        <label for="percentage12">12th Percentage</label>
        <input type="number" id="percentage12" name="percentage12" step="0.01" min="0" max="100">

        <label for="gujCateGrade">GUJCET Grade</label>
        <input type="text" id="gujCateGrade" name="gujCateGrade">

        <label for="jeeGrade">JEE Grade</label>
        <input type="text" id="jeeGrade" name="jeeGrade">

        <input type="submit" value="Register">
    </form>
</div>
</body>
</html>
