<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="en" data-theme="indigo" data-mode="dark">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Application Error &middot; LibraryMS</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@600;700;800&family=Plus+Jakarta+Sans:wght@400;500;600;700&family=JetBrains+Mono:wght@400;500&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="css/style.css">
</head>
<body style="display: flex; align-items: center; justify-content: center; min-height: 100vh; padding: 2rem;">

  <div class="form-panel-3d" style="text-align: center; max-width: 580px; width: 100%;">
    <div style="font-size: 3.5rem; margin-bottom: 1rem;">⚠️</div>
    <span style="font-size: 0.76rem; text-transform: uppercase; letter-spacing: 2px; color: var(--danger); font-weight: 800;">
      Exception Caught
    </span>
    <h1 style="font-family: var(--font-serif); font-size: 2rem; font-weight: 800; color: var(--text-hero); margin-top: 0.4rem; margin-bottom: 0.8rem;">
      Unexpected Operation Disruption
    </h1>
    <p style="color: var(--text-secondary); font-size: 0.95rem; margin-bottom: 2rem; line-height: 1.6;">
      An internal system exception occurred during request execution. The error has been captured below.
    </p>

    <% if (exception != null) { %>
      <div style="background: var(--bg-secondary); border: 1px solid var(--surface-border); border-radius: var(--radius-sm); padding: 1.2rem; text-align: left; font-family: var(--font-mono); font-size: 0.8rem; color: var(--danger); margin-bottom: 2rem; overflow-x: auto; word-break: break-all;">
        <strong><%= exception.getClass().getName() %>:</strong><br>
        <%= exception.getMessage() != null ? exception.getMessage() : "No message provided." %>
      </div>
    <% } %>

    <div style="display: flex; gap: 1rem; justify-content: center; flex-wrap: wrap;">
      <a href="index.jsp" class="tactile-btn primary">
        <span>Return to Dashboard</span>
      </a>
      <button onclick="history.back()" class="tactile-btn secondary">
        <span>Go Back</span>
      </button>
    </div>
  </div>

  <script src="js/app3d.js"></script>
</body>
</html>
