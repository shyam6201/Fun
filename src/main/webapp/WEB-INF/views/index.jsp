<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="ISO-8859-1">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Webpage Design</title>
  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
  <!-- Main container with background image and dark overlay -->
  <div class="position-relative" style="min-height: 100vh; background-image: url('1.jpg'); background-size: cover; background-position: center;">
    <!-- Dark overlay to mimic the gradient effect -->
    <div class="position-absolute top-0 start-0 w-100 h-100" style="background-color: rgba(0,0,0,0.5);"></div>
    
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark">
      <div class="container">
        <!-- Logo (using Bootstrap text-warning for an orange hue) -->
        <a class="navbar-brand fs-3 fw-bold text-warning" href="#">AIIMS</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
          <span class="navbar-toggler-icon"></span>
        </button>
       <div class="collapse navbar-collapse" id="navbarNav">
  <ul class="navbar-nav ms-auto"> <!-- Moves nav items to the right -->
    <li class="nav-item "><a class="nav-link text-white fw-bold" href="#">HOME</a></li>
    <li class="nav-item "><a class="nav-link text-white fw-bold" href="#">ABOUT</a></li>
    <li class="nav-item "><a class="nav-link text-white fw-bold" href="#">SERVICE</a></li>
    <li class="nav-item "><a class="nav-link text-white fw-bold" href="#">DESIGN</a></li>
    <li class="nav-item "><a class="nav-link text-white fw-bold" href="#">CONTACT</a></li>
  </ul>
  <!-- Search form -->
  <form class="d-flex ms-3"> <!-- Adds some spacing between nav and search -->
    <input class="form-control me-2" type="search" placeholder="Type To text">
    <button class="btn btn-warning" type="submit">Search</button>
  </form>
</div>

      </div>
    </nav>
    
    <!-- Content (z-index ensures it appears above the overlay) -->
    <div class="container position-relative" style="z-index: 1;">
      <div class="row align-items-center" style="min-height: calc(100vh - 75px);">
        <!-- Left side: Heading, paragraph, and Join Us button -->
        <div class="col-lg-8 text-white">
          <h1 class="display-4 fw-bold">
            Web Design &<br>
            <span class="text-warning" style="font-size: 65px;">Development</span><br>
            Course
          </h1>
          <p class="lead">
            Lorem ipsum dolor sit amet consectetur adipisicing elit. Sunt neque expedita atque eveniet quis nesciunt. Quos nulla vero consequuntur, fugit nemo ad delectus a quae totam ipsa illum minus laudantium?
          </p>
          <a class="btn btn-warning" href="#">JOIN US</a>
        </div>
        
        <!-- Right side: Login form -->
        <div class="col-lg-4 mt-4 mt-lg-0">
          <div class="card bg-transparent border-0">
            <div class="card-body p-4" style="background: rgba(0,0,0,0.8); border-radius: 10px;">
              <h2 class="card-title text-center text-warning">Login Here</h2>
              <form>
                <div class="mb-3">
                  <input type="email" class="form-control  border-warning" placeholder="Enter Email">
                </div>
                <div class="mb-3">
                  <input type="password" class="form-control border-warning" placeholder="Enter Password">
                </div>
                <button type="submit" class="btn btn-warning w-100">Login</button>
                <p class="text-center  text-white mt-3">
                  Don't have an account?<br>
                  <a href="#" class="text-warning">Sign up</a> here
                </p>
                <p class="text-center   text-white mb-2">Log in with</p>
                <div class="d-flex justify-content-center">
                  <a href="#" class="text-white mx-1"><ion-icon name="logo-facebook"></ion-icon></a>
                  <a href="#" class="text-white mx-1"><ion-icon name="logo-instagram"></ion-icon></a>
                  <a href="#" class="text-white mx-1"><ion-icon name="logo-twitter"></ion-icon></a>
                  <a href="#" class="text-white mx-1"><ion-icon name="logo-google"></ion-icon></a>
                  <a href="#" class="text-white mx-1"><ion-icon name="logo-skype"></ion-icon></a>
                </div>
              </form>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>

  <!-- Ionicons (for social icons) -->
  <script src="https://unpkg.com/ionicons@5.4.0/dist/ionicons.js"></script>
  <!-- Bootstrap JS Bundle -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
