# Student Selection Project

## Project Overview
A small PHP/HTML project for student login and selection. It contains a client-side login page that requires a username and an 8-digit numeric password; successful validation redirects to the main page (`index.html`). This project is intended to run on a local XAMPP (Apache + PHP) environment.

## Prerequisites
- XAMPP (Windows): Apache and PHP enabled
- A browser (Chrome, Firefox, Edge, etc.)

## Installation & Run
1. Place the project folder `selection_student` inside XAMPP's `htdocs` (already here).
2. Start Apache from the XAMPP Control Panel.
3. Open your browser and navigate to:

```
http://localhost/selection_student/login.html
```

The login page validates input client-side and redirects to `index.html` on success.

## Files
- `connect.php` : database connection helper (if used).
- `index.html` : main page displayed after successful login.
- `login.html` : login form (username + 8-digit numeric password client-side validation).
- `register.php` : registration endpoint / sample server handler.
- `script.js` : project JavaScript (if used).
- `style.css` : project styles.

## Usage
- Open `login.html` and enter a username and a password containing exactly 8 digits (numbers only). The page performs client-side validation and then redirects to `index.html`.

## Security Notes
- Client-side validation is convenient for UX but not secure. Always validate and authenticate credentials on the server side (e.g., in `register.php` or a dedicated `login.php`) before granting access.
- Do not store plain-text passwords. Use proper password hashing (e.g., `password_hash()` / `password_verify()` in PHP) and secure database practices.

## Development Notes
- To add server-side login handling, create `login.php` to receive POST data, validate credentials against a database, then start a session and redirect to `index.html` on success.

## License
MIT — feel free to adapt for learning and development.
