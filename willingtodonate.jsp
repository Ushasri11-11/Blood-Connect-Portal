<!DOCTYPE html>
<html lang="en">
<style>
/* General body and form styling */
body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #f9f9f9, #e0e0e0);
    margin: 0;
    padding: 0;
    display: flex;
    flex-direction: column;
    align-items: center;
    min-height: 100vh;
}

.welcome-message {
    text-align: center;
    margin-top: 20px;
}

.welcome-message h1 {
    color: #e74c3c;
    font-size: 32px;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: 2px;
}

form {
    width: 50%;
    margin: 20px auto;
    padding: 30px;
    background-color: #ffffff;
    border-radius: 15px;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

form:hover {
    transform: translateY(-5px);
    box-shadow: 0 15px 40px rgba(0, 0, 0, 0.2);
}

h1 {
    text-align: center;
    color: #e74c3c;
    margin-bottom: 30px;
    font-size: 28px;
    font-weight: 600;
}

.form-section {
    margin-bottom: 20px;
}

.form-section label {
    font-size: 14px;
    color: #555;
    display: block;
    margin-bottom: 8px;
    font-weight: 600;
}

input[type="text"],
input[type="email"],
input[type="tel"],
input[type="number"],
input[type="date"],
select {
    width: 100%;
    padding: 10px;
    margin-bottom: 15px;
    border: 1px solid #ccc;
    border-radius: 8px;
    box-sizing: border-box;
    font-size: 14px;
    transition: border-color 0.3s ease, box-shadow 0.3s ease;
}

input[type="text"]:focus,
input[type="email"]:focus,
input[type="tel"]:focus,
input[type="number"]:focus,
input[type="date"]:focus,
select:focus {
    border-color: #e74c3c;
    box-shadow: 0 0 8px rgba(231, 76, 60, 0.2);
    outline: none;
}
.radio-group {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 10px; /* Adjust the gap between columns */
    margin-bottom: 20px;
}

.radio-group label {
    font-size: 14px;
    color: #333;
    display: inline-flex;
    align-items: center;
}
/* Inline groups for labels and fields */
.inline-group {
    display: flex;
    align-items: center;
    gap: 10px;
    margin-bottom: 15px;
}

.inline-group label {
    margin-bottom: 0;
    min-width: 120px;
}

/* Gender group styling */
.gender-group {
    display: flex;
    gap: 15px;
}

/* Submit button styling */
input[type="submit"] {
    width: 100%;
    background-color: #e74c3c;
    color: white;
    padding: 15px;
    border: none;
    border-radius: 8px;
    font-size: 16px;
    font-weight: 600;
    cursor: pointer;
    transition: background-color 0.3s ease, transform 0.3s ease;
}

input[type="submit"]:hover {
    background-color: #c0392b;
    transform: translateY(-2px);
}
/* Ensure streetAddress field matches other fields */
#streetAddress {
    width: 100%;
    padding: 10px;
    margin-bottom: 15px;
    border: 1px solid #ccc;
    border-radius: 8px;
    box-sizing: border-box;
    font-size: 14px;
    transition: border-color 0.3s ease, box-shadow 0.3s ease;
}

#streetAddress:focus {
    border-color: #e74c3c;
    box-shadow: 0 0 8px rgba(231, 76, 60, 0.2);
    outline: none;
}

/* Donated Previously Section - Same as Gender Section */
.donated-previously-group {
    display: flex;
    gap: 15px;
    align-items: center;
}

.donated-previously-group label {
    margin-bottom: 0;
}
/* Media queries for responsiveness */
@media (max-width: 768px) {
    form {
        width: 90%;
    }

    .inline-group {
        flex-direction: column;
        align-items: flex-start;
    }

    .inline-group label {
        min-width: auto;
    }
}
</style>

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Blood Donation Form</title>
    <link rel="stylesheet" href="styles.css"> <!-- Link to external CSS -->
</head>
<body>
    <div class="welcome-message">
 <h1 id="welcomeText">
            Hii!! 
            <%
                // Fetch the username from the session
                HttpSession userSession = request.getSession(false); // Get the existing session
                if (userSession != null && userSession.getAttribute("username") != null) {
                    String username = (String) userSession.getAttribute("username");
                    out.println(username); // Display the username
                } else {
                    out.println("Guest"); // Default message if no user is logged in
                }
            %>
        </h1>    </div>
    <form action="willingtodonate2.jsp" method="post">
        <h1>Blood Donation Form</h1>
        
        <!-- Blood Type Section -->
        <div class="form-section">
            <label for="bloodType"><strong>What is your blood type?</strong></label>
            <div class="radio-group">
                <label><input type="radio" id="bloodTypeOPositive" name="bloodType" value="O+" required> O+</label>
                <label><input type="radio" id="bloodTypeONegative" name="bloodType" value="O-" required> O-</label>
                <label><input type="radio" id="bloodTypeAPositive" name="bloodType" value="A+" required> A+</label>
                <label><input type="radio" id="bloodTypeANegative" name="bloodType" value="A-" required> A-</label>
                <label><input type="radio" id="bloodTypeBPositive" name="bloodType" value="B+" required> B+</label>
                <label><input type="radio" id="bloodTypeBNegative" name="bloodType" value="B-" required> B-</label>
                <label><input type="radio" id="bloodTypeABPositive" name="bloodType" value="AB+" required> AB+</label>
                <label><input type="radio" id="bloodTypeABNegative" name="bloodType" value="AB-" required> AB-</label>
            </div>
        </div>
        
        <!-- Full Name Section -->
        <div class="form-section">
            <label for="fullName"><strong>Full Name:</strong></label>
            <div class="name-group">
                <input type="text" id="firstName" name="firstName" placeholder="First Name" required>
                <input type="text" id="lastName" name="lastName" placeholder="Last Name" required>
            </div>
        </div>
        
        <!-- Birth Date Section -->
        <div class="form-section">
            <label for="birthDate">Birth Date:</label>
            <input type="date" id="birthDate" name="birthDate" required>
        </div>
        
        <!-- Gender and Occupation Section -->
        <div class="form-section">
            <div class="inline-group">
                <label for="gender">Gender:</label>
                <div class="gender-group">
                    <label><input type="radio" id="genderMale" name="gender" value="Male" required> Male</label>
                    <label><input type="radio" id="genderFemale" name="gender" value="Female" required> Female</label>
                </div>
            </div>
            <div class="inline-group">
                <label for="occupation">Occupation:</label>
                <input type="text" id="occupation" name="occupation">
            </div>
        </div>
        
        <!-- Phone Number and Email Section -->
        <div class="form-section">
            <div class="inline-group">
                <label for="phoneNumber">Phone Number:</label>
                <input type="tel" id="phoneNumber" name="phoneNumber" required pattern="[0-9]{10}">
            </div>
            <div class="inline-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" required>
            </div>
        </div>
        
        <!-- Address Section -->
        <div class="inline-group">
            <label for="streetAddress">Street Address:</label>
            <input type="text" id="streetAddress" name="streetAddress" required>
        </div>
        <div class="form-section">
            <div class="inline-group">
                <label for="city">City:</label>
                <input type="text" id="city" name="city" required>
            </div>
            <div class="inline-group">
                <label for="stateProvince">State/Province:</label>
                <input type="text" id="stateProvince" name="stateProvince" required>
            </div>
            <div class="inline-group">
                <label for="postalCode">Postal/Zip Code:</label>
                <input type="text" id="postalCode" name="postalCode" required>
            </div>
        </div>
        
        <!-- Health Details Section -->
        <div class="form-section">
            <div class="inline-group">
                <label for="weight">Weight (kg):</label>
                <input type="number" id="weight" name="weight" required>
            </div>
            <div class="inline-group">
                <label for="pulse">Pulse:</label>
                <input type="number" id="pulse" name="pulse" required>
            </div>
            <div class="inline-group">
                <label for="hb">Hb (Hemoglobin):</label>
                <input type="number" id="hb" name="hb" required>
            </div>
            <div class="inline-group">
                <label for="bp">BP:</label>
                <input type="text" id="bp" name="bp" required>
            </div>
            <div class="inline-group">
                <label for="temperature">Temperature (°C):</label>
                <input type="number" id="temperature" name="temperature" required>
            </div>
        </div>
         <!-- Donated Previously Section -->
<div class="form-section">
    <label>Have you donated blood previously?</label>
    <div class="donated-previously-group">
        <label><input type="radio" name="donatedPreviously" value="Yes" required> Yes</label>
        <label><input type="radio" name="donatedPreviously" value="No" required> No</label>
    </div>
</div>
        </div>
        <!-- Last Donation Section -->
        <div class="form-section">
            <label for="lastDonationDate">Last Donation Date:</label>
            <input type="date" id="lastDonationDate" name="lastDonationDate">
        </div>
		
          <div class="form-section">
            <h3>In the last six months, have you had any of the following?</h3>
            <div class="checkbox-group">
                <input type="checkbox"  name="tattooing"> tattooing <br>
                <input type="checkbox"  name="earPiercing"> earpiercing <br>
                <input type="checkbox"  name="dentalExtraction"> dentalExtraction <br>
            </div>
        </div>

        <div class="form-section">
            <h3>Do you suffer from or have suffered from any of the following diseases?</h3>
            <div class="checkbox-group">
                <input type="checkbox" name="heartDisease"> heartdiseases <br>
                <input type="checkbox" name="cancer"> cancer <br>
                <input type="checkbox" name="diabetes"> diabetes <br>
                <input type="checkbox" name="hepatitisBC"> Hepatitis B/C <br>
                <input type="checkbox" name="sexuallyTransmittedDiseases"> Sexually Transmitted Diseases <br>
                <input type="checkbox" name="typhoid"> Typhoid (last one year) <br>
                <input type="checkbox" name="lungDisease"> Lung Disease <br>
                <input type="checkbox" name="tuberculosis"> Tuberculosis <br>
                <input type="checkbox" name="allergicDisease"> Allergic Disease <br>
                <input type="checkbox" name="kidneyDisease"> Kidney Disease <br>
                <input type="checkbox" name="epilepsy"> Epilepsy <br>
                <input type="checkbox" name="abnormalBleedingTendency"> Abnormal Bleeding Tendency <br>
                <input type="checkbox" name="jaundice"> Jaundice (last one year) <br>
                <input type="checkbox" name="malaria"> Malaria (six months) <br>
                <input type="checkbox" name="faintingSpells"> Fainting Spells <br>
                <input type="checkbox" name="Other"> Other<br>
                <input type="checkbox" name="None"> None
            </div>
        </div>
        <div class="form-section"></div>
            <h3>Are you taking or have you taken any of these in the past 72 hours?</h3>
            <div class="checkbox-group">
                <input type="checkbox" name="antibiotics"> Antibiotics <br> 
                <input type="checkbox" name="steroids"> Steroids <br> 
                <input type="checkbox" name="aspirin"> Aspirin <br> 
                <input type="checkbox" name="vaccinations"> Vaccinations <br>
                <input type="checkbox" name="alcohol"> Alcohol <br>
                <input type="checkbox" name="dogBiteRabiesVaccine"> Dog bite Rabies vaccine (1 year) <br>
                <input type="checkbox" name="Other"> Other<br>
                <input type="checkbox" name="None"> None<br>
            </div>
        </div>

        <div class="form-section">
            <h3>Is there any history of surgery or blood transfusion in the past six months?</h3>
            <div class="checkbox-group">
                <input type="checkbox" name="majorSurgery"> Major Surgery <br> 
                <input type="checkbox" name="minorSurgery"> Minor Surgery <br> 
                <input type="checkbox" name="bloodTransfusion"> Blood Transfusion <br>
                <input type="checkbox" name="Other"> Other<br>
                <input type="checkbox" name="None"> None
            </div>
        </div>
        <!-- Submit Button -->
        <input type="submit" value="Submit">
    </form>
</body>
</html>