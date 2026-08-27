<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Add Cricketer | Cricket Academy</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet">

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

<style>

body{

background:url('${pageContext.request.contextPath}/images/form-bg.jpg') no-repeat center center fixed;

background-size:cover;

min-height:100vh;

}

.overlay{

background:rgba(0,0,0,.55);

min-height:100vh;

}

.page-content{

padding-top:110px;

padding-bottom:50px;

}

.form-box{

max-width:900px;

margin:auto;

background:rgba(255,255,255,.10);

backdrop-filter:blur(15px);

border-radius:20px;

padding:40px;

color:white;

box-shadow:0 20px 40px rgba(0,0,0,.4);

}

.form-control{

background:rgba(255,255,255,.15);

border:none;

color:white;

}

.form-control::placeholder{

color:#dddddd;

}

.form-control:focus{

background:rgba(255,255,255,.20);

color:white;

box-shadow:none;

}

label{

font-weight:600;

margin-bottom:8px;

}

.btn-save{

background:#ffc107;

border:none;

color:black;

font-weight:bold;

padding:12px 35px;

border-radius:40px;

transition:.4s;

}

.btn-save:hover{

background:white;

transform:translateY(-3px);

}

.btn-reset{

border-radius:40px;

padding:12px 35px;

}

</style>

</head>

<body>

<jsp:include page="navbar.jsp"/>

<div class="overlay">

<div class="container page-content">

<div class="form-box">

<h2 class="text-center mb-4">

<i class="fa-solid fa-user-plus text-warning"></i>

Add New Cricketer

</h2>

<form action="${pageContext.request.contextPath}/cricketer/save" method="post">

<div class="row">

<div class="col-md-6 mb-3">

<label>Player Name</label>

<input type="text"

class="form-control"

name="playerName"

placeholder="Enter Player Name"

required>

</div>

<div class="col-md-6 mb-3">

<label>Age</label>

<input type="number"

class="form-control"

name="age"

placeholder="Enter Age"

required>

</div>

</div>

<div class="row">

<div class="col-md-6 mb-3">

<label>Role</label>

<select class="form-control" name="role">

<option>Batsman</option>

<option>Bowler</option>

<option>All Rounder</option>

<option>Wicket Keeper</option>

</select>

</div>

<div class="col-md-6 mb-3">

<label>Country</label>

<input type="text"

class="form-control"

name="country"

placeholder="Enter Country"

required>

</div>

</div>

<div class="row">

<div class="col-md-4 mb-3">

<label>Matches</label>

<input type="number"

class="form-control"

name="matches"

placeholder="0">

</div>

<div class="col-md-4 mb-3">

<label>Runs</label>

<input type="number"

class="form-control"

name="runs"

placeholder="0">

</div>

<div class="col-md-4 mb-3">

<label>Wickets</label>

<input type="number"

class="form-control"

name="wickets"

placeholder="0">

</div>

</div>

<div class="text-center mt-4">

<button type="submit" class="btn btn-save">

<i class="fa-solid fa-floppy-disk"></i>

Save Player

</button>

<button type="reset" class="btn btn-secondary btn-reset">

Reset

</button>

<a href="${pageContext.request.contextPath}/dashboard"

class="btn btn-info btn-reset">

Dashboard

</a>

</div>

</form>

</div>

</div>

<footer class="text-center text-white py-3">

© 2026 Cricket Academy Management System

</footer>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>