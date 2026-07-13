<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>500 Server Error - Patna Municipal Corporation</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="/css/style.css">
</head>
<body class="bg-light">

    <div class="container d-flex flex-column justify-content-center align-items-center" style="min-height: 80vh;">
        <div class="card border-0 shadow p-5 text-center" style="max-width: 550px; border-radius: 24px; background: white;">
            <div style="font-size: 72px; margin-bottom: 20px; line-height: 1;">⚠️</div>
            <h1 class="fw-bold text-warning mb-3 font-monospace">500</h1>
            <h4 class="fw-bold text-dark mb-3">Internal Server Error</h4>
            <p class="text-secondary small mb-4">
                The database or application server encountered an exception while processing your request:
                <br>
                <strong class="text-danger small mt-2 d-block">${not empty errorMessage ? errorMessage : 'Unexpected execution error'}</strong>
            </p>
            <a href="/" class="btn btn-primary px-4 py-2 fw-bold" style="border-radius: 8px; background-color: var(--primary-deep); border: none;">Return to Home</a>
        </div>
    </div>

</body>
</html>
