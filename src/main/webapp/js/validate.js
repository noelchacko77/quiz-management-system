function validateRegisterForm() {
  var name = document.getElementById("name").value.trim();
  var email = document.getElementById("email").value.trim();
  var password = document.getElementById("password").value;
  var confirmPassword = document.getElementById("confirmPassword").value;
  var errorBox = document.getElementById("clientError");

  var emailPattern = /^[\w.+-]+@[\w-]+\.[a-zA-Z]{2,}$/;

  if (name.length === 0) {
    return showError(errorBox, "Please enter your name.");
  }
  if (!emailPattern.test(email)) {
    return showError(errorBox, "Please enter a valid email address.");
  }
  if (password.length < 6) {
    return showError(errorBox, "Password must be at least 6 characters.");
  }
  if (password !== confirmPassword) {
    return showError(errorBox, "Passwords do not match.");
  }

  errorBox.style.display = "none";
  return true;
}

function showError(box, message) {
  box.textContent = message;
  box.style.display = "block";
  return false;
}
