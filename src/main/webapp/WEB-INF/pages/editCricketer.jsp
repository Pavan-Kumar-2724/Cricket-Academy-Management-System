<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="form"
	uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Edit Cricketer</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<link
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css"
	rel="stylesheet">

<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/style.css">

<style>

body{

background:url('${pageContext.request.contextPath}/images/form-bg.jpg')
no-repeat center center fixed;

background-size:cover;

font-family:'Poppins',sans-serif;

min-height:100vh;

}

.overlay{

background:rgba(0,0,0,.60);

min-height:100vh;

}

.page-content{

padding-top:110px;

padding-bottom:50px;

}

.glass{

background:rgba(255,255,255,.10);

backdrop-filter:blur(18px);

border-radius:25px;

padding:40px;

color:white;

box-shadow:0 20px 40px rgba(0,0,0,.45);

}

.form-control,

.form-select{

background:rgba(255,255,255,.15);

border:none;

color:white;

}

.form-control:focus,

.form-select:focus{

background:rgba(255,255,255,.20);

color:white;

box-shadow:none;

border:1px solid #ffc107;

}

.form-select option{

color:black;

}

label{

font-weight:bold;

margin-bottom:8px;

}

.btn-update{

background:#ffc107;

color:black;

font-weight:bold;

border:none;

padding:12px 30px;

border-radius:30px;

transition:.3s;

}

.btn-update:hover{

background:white;

transform:translateY(-3px);

}

.btn-cancel{

border-radius:30px;

padding:12px 30px;

}

.title{

font-size:34px;

font-weight:bold;

color:#ffc107;

text-align:center;

margin-bottom:30px;

}

</style>

</head>

<body>

<jsp:include page="navbar.jsp"/>

<div class="overlay">

<div class="container page-content">

<div class="row justify-content-center">

<div class="col-lg-8">

<div class="glass">

<h2 class="title">

<i class="fa-solid fa-user-pen"></i>

Edit Cricketer

</h2>

<form:form

action="${pageContext.request.contextPath}/cricketer/update"

method="post"

modelAttribute="cricketer">

<form:hidden path="id"/>

<div class="row">

<div class="col-md-6 mb-3">

<label>

<i class="fa-solid fa-user"></i>

Player Name

</label>

<form:input

path="playerName"

class="form-control"/>

</div>

<div class="col-md-6 mb-3">

<label>

<i class="fa-solid fa-cake-candles"></i>

Age

</label>

<form:input

path="age"

type="number"

class="form-control"/>

</div>

</div>

<div class="row">

<div class="col-md-6 mb-3">

<label>

<i class="fa-solid fa-baseball-bat-ball"></i>

Role

</label>

<form:select

path="role"

class="form-select">

<form:option value="Batsman">Batsman</form:option>

<form:option value="Bowler">Bowler</form:option>

<form:option value="All Rounder">All Rounder</form:option>

<form:option value="Wicket Keeper">Wicket Keeper</form:option>

</form:select>

</div>

<div class="col-md-6 mb-3">

<label>

<i class="fa-solid fa-flag"></i>

Country

</label>

<form:input

path="country"

class="form-control"/>

</div>

</div>

<div class="row">

<div class="col-md-4 mb-3">

<label>Matches</label>

<form:input

path="matches"

type="number"

class="form-control"/>

</div>

<div class="col-md-4 mb-3">

<label>Runs</label>

<form:input

path="runs"

type="number"

class="form-control"/>

</div>

<div class="col-md-4 mb-3">

<label>Wickets</label>

<form:input

path="wickets"

type="number"

class="form-control"/>

</div>

</div>

<div class="text-center mt-4">

<button

type="submit"

class="btn btn-update">

<i class="fa-solid fa-floppy-disk"></i>

Update Player

</button>

<a

href="${pageContext.request.contextPath}/cricketer/list"

class="btn btn-secondary btn-cancel">

Back

</a>

<a

href="${pageContext.request.contextPath}/dashboard"

class="btn btn-info btn-cancel">

Dashboard

</a>

</div>

</form:form>

</div>

</div>

</div>

<footer class="text-center text-white mt-5">

<hr style="border-color:rgba(255,255,255,.25);">

<p>

© 2026 Cricket Academy Management System

</p>

</footer>

</div>

</div>

<script
src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>