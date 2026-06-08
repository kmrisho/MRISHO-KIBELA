function validateForm() {
    let name = document.getElementById("fullname").value;
    let email = document.getElementById("email").value;
    let marks = document.getElementById("marks").value;
	
    if (name === "" || email === "" || marks === "") {
        alert("All fields are required!");
        return false;
    }

    if (marks < 0 || marks > 100) {
        alert("Marks must be between 0 and 100");
        return false;
    }

    return true;
}
