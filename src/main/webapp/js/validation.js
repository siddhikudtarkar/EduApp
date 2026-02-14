function validateForm() {
    var mobile = document.getElementById("mobile").value;
    var email = document.getElementById("email").value;

    // Mobile Validation: Must be numbers and exactly 10 digits 
    if (isNaN(mobile)) {
        alert("Mobile number must contain only digits.");
        return false;
    }
    if (mobile.length !== 10) {
        alert("Mobile number must be exactly 10 digits.");
        return false;
    }

    // Email Pattern Validation (Basic check) [cite: 53]
    var emailPattern = /^[a-zA-Z0-9._-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,6}$/;
    if (!emailPattern.test(email)) {
        alert("Please enter a valid email address.");
        return false;
    }

    return true; // Form is valid, proceed to Servlet
	
	
	
}