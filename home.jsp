<html>
  <head>
    <title>Blood Connect Portal</title>
    <style>
      .logo {
        width: 85px; /* Set the width of the logo */
        height: 90px; /* Maintain aspect ratio */
        border-radius: 10px; /* Rounded corners */
        transition: transform 0.3s ease; /* Smooth transition for hover effect */
      }

      .logo:hover {
        transform: scale(1.05); /* Slightly enlarge the logo on hover */
        box-shadow: 0 4px 10px rgba(0, 0, 0, 0.3); /* Add shadow effect on hover */
      }

      * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
      }

      body {
        font-family: Arial, sans-serif;
      }

      /* Background Image CSS */
      body {
        background: url("images/bg.jpg") no-repeat center center fixed;
        background-size: cover; /* This will make the background cover the entire page */
      }

      .navbar {
        padding: 10px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        border-radius: 10px;
        margin-bottom: 10px;
        background-color: rgba(
          0,
          0,
          0,
          0.7
        ); /* Semi-transparent background for the navbar */
      }

      .navbar ul {
        list-style: none;
        margin: 0;
        padding: 0;
        display: flex;
        gap: 15px;
      }

      .navbar a {
        text-decoration: none;
        color: white;
        font-weight: bold;
        padding: 10px 20px;
        border-radius: 5px;
        transition: background-color 0.3s ease;
      }

      .navbar a:hover {
        background-color: #e74c3c;
      }

      .profile-container {
        display: flex;
        align-items: center;
        gap: 10px;
      }

      .profile {
        width: 40px;
        height: 40px;
        border-radius: 50%;
      }
    
      .three-line-button {
        display: inline-block;
        cursor: pointer;
        width: 30px;
        height: 25px;
        position: relative;
      }

      .three-line-button div {
        background-color: white; /* Set the lines to white color */
        height: 3px;
        margin: 5px 0;
        width: 100%;
        transition: all 0.3s ease; /* Smooth transition */
      }

      .three-line-button:hover div {
        background-color: #e74c3c; /* Change color on hover */
      }

      .dropdown-content {
        display: none;
        position: absolute;
        background-color: #f9f9f9;
        min-width: 160px;
        box-shadow: 0px 8px 16px rgba(0, 0, 0, 0.2);
        z-index: 1;
        right: 0;
        border-radius: 5px;
      }

      .dropdown-content a {
        color: black;
        padding: 12px 16px;
        text-decoration: none;
        display: block;
        border-radius: 5px;
        transition: background-color 0.3s ease;
      }

      .dropdown-content a:hover {
        background-color: #e74c3c;
        color: white;
      }

      .show {
        display: block;
      }

      h1 {
        color: black;
        font-size: 4em;
        text-align: left;
        text-transform: uppercase;
        letter-spacing: 5px;
        font-family: wide latin;
        margin: 0;
      }

      .title-search-container {
        display: flex;
        align-items: center; /* Center align items vertically */
        justify-content: space-between; /* Space between title and search image */
        margin-bottom: 20px; /* Add space below the header */
      }

      .header-container {
        padding: 20px; /* Add some padding around the header */
      }

      .search-container {
        position: relative; /* Position relative for the absolute positioning of the search image */
        display: flex; /* Use flex to center align the image */
        align-items: center; /* Center align the image vertically */
      }

      .search-image {
        width: 350px; /* Set width for the search image */
        height: 250px; /* Maintain aspect ratio */
        cursor: pointer; /* Change cursor to pointer */
        position: absolute; /* Absolute positioning */
        right: 0; /* Align to the right */
        transition: transform 1s ease; /* Transition for the image */
        transform: translateX(100%); /* Start off-screen */
      }

      .search-image.visible {
        transform: translateX(-270px); /* Move to 370px left */
      }

      .buttons {
        text-align: center;
        margin-top: 30px;
      }

      .buttons button {
        padding: 10px 20px;
		width:300px;
		height:50px;
        margin: 10px;
        font-size: 15px;
        border: none;
        border-radius: 5px;
        background-color: blueviolet;
        color: white;
        cursor: pointer;
      }

      .buttons button:hover {
        background-color: darkviolet;
      }
      /* Blood Bank Dropdown */
      .dropdown-bloodbank {
        display: inline-block;
        position: relative;
      }

      .dropdown-content-bloodbank {
        display: none;
        position: absolute;
        background-color: #f9f9f9;
        min-width: 200px;
        box-shadow: 0px 8px 16px rgba(0, 0, 0, 0.2);
        z-index: 1;
        border-radius: 5px;
        text-align: left;
      }

      .dropdown-content-bloodbank a {
        color: black;
        padding: 12px 16px;
        text-decoration: none;
        display: block;
        transition: background-color 0.3s ease;
        border-radius: 5px;
      }

      .dropdown-content-bloodbank a:hover {
        background-color: #e74c3c;
        color: white;
      }

      .show-bloodbank {
        display: block;
      }
      .content-section {
        max-width: 900px;
        margin: 40px auto;
        padding: 20px;
        background-color: rgba(255, 255, 255, 0.8); /* Add some transparency */
        border-radius: 10px;
        text-align: left;
        color: black;
      }

      .content-section h2 {
        font-size: 2.5em;
        margin-bottom: 20px;
      }

      .content-section p {
        font-size: 1.2em;
        line-height: 1.8;
        margin-bottom: 20px;
      }

      .content-section img {
        width: 100%;
        height: auto;
        border-radius: 10px;
        margin-top: 20px;
      }
      .footer {
    background-color: #1b1b1b;
    color: white;
    padding: 30px 0;
    text-align: center;
    margin-top: 50px;
    width: 100%;
}

.footer .social-icons-container {
    display: flex;
    justify-content: center;
    margin-bottom: 10px;
}

.footer .social-icons {
    display: flex;
    gap: 15px;
}

.footer .footer-content {
    margin-top: 10px; /* Adds space between icons and text */
}

.footer .footer-links {
    display: flex;
    justify-content: center;
    gap: 15px;
    margin-bottom: 10px;
}

.footer .footer-links a {
    text-decoration: none;
    color: white;
    font-size: 14px;
}

.footer p {
    font-size: 14px;
    margin: 5px 0;
}
/* Style the username container */
.username-container {
    display: flex;
    align-items: center;
    position: absolute;
    top: 30px;
    right: 100px;
    background: rgba(255, 255, 255, 0.1);
    padding: 10px 15px;
    border-radius: 25px;
    box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
    font-family: 'Poppins', sans-serif;
}

/* Style the username text */
.username-container p {
    font-size: 20px;
    color: white;
    font-weight: bold;
    margin: 0;
}

    </style>
    <script>
      function toggleDropdown() {
        const dropdown = document.getElementById("dropdownMenu");
        dropdown.classList.toggle("show");
      }

      // Function to show the search image
      function showSearchImage() {
        const searchImage = document.querySelector(".search-image");
        searchImage.classList.add("visible");
      }

      // Show search image after 500ms
      setTimeout(showSearchImage, 500);

      function toggleDropdownBloodBank() {
        const dropdown = document.getElementById("dropdownBloodBank");
        dropdown.classList.toggle("show-bloodbank");
      }

      window.onclick = function (event) {
    if (!event.target.matches('.three-line-button') && !event.target.closest('.dropdown-content') &&
        !event.target.matches('button')) {
      const dropdown = document.getElementById("dropdownMenu");
      const dropdownBloodBank = document.getElementById("dropdownBloodBank");
      if (dropdown.classList.contains('show')) {
        dropdown.classList.remove('show');
      }
      if (dropdownBloodBank.classList.contains('show-bloodbank')) {
        dropdownBloodBank.classList.remove('show-bloodbank');
      }
    }
  };
  
    </script>
  </head>

  <body>
    <!-- Navigation Bar -->
    <nav class="navbar">
      <div class="logo">
        <img src="images/finallogo.jpeg" alt="Logo" class="logo" />
      </div>
      <ul>
        <li><a href="home.jsp">Home</a></li>
        <li><a href="#about">About</a></li>
        <li><a href="campsnavsearch.jsp">Camps</a></li>
        <li><a href="BBinformation.html">Blood Banks</a></li>
        <li><a href="contact.html">Contact</a></li>
      </ul>
      <div class="username-container">
        <p>Hello, <%= session.getAttribute("username") != null ? session.getAttribute("username") : "Guest" %>!</p>
      </div>
      <div class="profile-container">
        <img src="images/profile.png" alt="Profile" class="profile" />
        <div class="three-line-button" onclick="toggleDropdown()">
          <div></div>
          <div></div>
          <div></div>
        </div>
        <div class="dropdown-content" id="dropdownMenu">
          
          
          <a href="intropage.html">Logout</a>
        </div>
      </div>
    </nav>
<br>
<br>
    <!-- Header -->
    <div class="header-container">
      <div class="title-search-container">
        <h1>
          Blood <br />
          Connect <br />Portal
        </h1>
        <div class="search-container">
          <a href="search.html"></a>
          <img src="images/redseach.jpeg" alt="Search" class="search-image" />
        </div>
      </div>
    </div>
    <!-- Buttons -->
    <div class="buttons">
      <button onclick="window.location.href='willingtodonate.jsp'">Willing to donate</button>
      <button onclick="window.location.href='campss.jsp'">Organise Camps</button>
      <div class="dropdown-bloodbank">
        <button onclick="toggleDropdownBloodBank()">
          Tracking
        </button>
        <div class="dropdown-content-bloodbank" id="dropdownBloodBank">
          <a href="donartracking.jsp">Donor</a>
          <a href="bbtracking.jsp">Blood bank</a>
        </div>
      </div>
      <button onclick="window.location.href='BBinformation.html'">Blood Bank login</button>
      <button onclick="window.location.href='requestpage.jsp'">Post Blood request</button>
    </div>
    <br />
    <br />
    <br />
    <br />
    <br />
    <!-- New Content Section -->
    <div class="content-section" id="about">
      <h2>Why is Blood Donation Important?</h2>
      <p>
        Blood donation plays a critical role in saving lives, providing
        necessary blood during emergencies, and supporting patients with medical
        conditions. Donating blood is one of the noblest contributions one can
        make to society.
      </p>
      <center>
        <img
          src="images/camps.png"
          alt="Blood Donation Camps"
          style="width: 350px; height: 250px"
        />
      </center>
      <h3>Blood Group</h3>
      <p>
        There are mainly four types of blood groups: A, B, AB, and O. Negative O
        blood group is the universal donor, and AB positive is the universal
        recipient.
      </p>
      <h3>Benefits of Blood Donation</h3>
      <ul>
        <li>Preserve Cardiovascular Health</li>
        <li>Reduces your risk of heart attack</li>
        <li>Burn Calories</li>
        <li>Reveals potential health issues</li>
        <li>A Sense of Pride</li>
      </ul>
      <img
        src="images/dd.png"
        alt="World Blood Donor Day"
        style="width: 850px; height: 250px"
      />
    </div>
    </div>
    <footer class="footer">
      <div class="social-icons-container">
          <div class="social-icons">
              <a href="https://facebook.com"><img src="images/ff.jpeg" alt="Facebook" width="30px" height="30px"/></a>
              <a href="https://instagram.com"><img src="images/insta.jpeg" alt="Instagram" width="30px" height="30px"/></a>
              <a href="https://youtube.com"><img src="images/youtube.jpeg" alt="YouTube" width="30px" height="30px"/></a>
              <a href="https://twitter.com"><img src="images/twitter.jpeg" alt="Twitter" width="30px" height="30px"/></a>
              <a href="https://linkedin.com"><img src="images/linked.jpeg" alt="LinkedIn" width="30px" height="30px"/></a>
          </div>
      </div>
      <div class="footer-content">
          <div class="footer-links">
              <a href="#legal">Legal Stuff</a>
              <a href="#privacy">Privacy Policy</a>
              <a href="#security">Security</a>
              <a href="#accessibility">Website Accessibility</a>
              <a href="#cookies">Manage Cookies</a>
          </div>
          <p>© 2024 Blood Connect Portal</p>
      </div>
  </body>
</html>