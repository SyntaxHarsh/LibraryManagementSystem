<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
         import="java.sql.*, com.library.util.DBUtil" errorPage="error.jsp" %>
<%@ include file="includes/header.jsp" %>

<%
  String msg = null, errorMsg = null;
  String v_id = "", v_name = "", v_author = "", v_pub = "", v_qty = "1";

  if ("POST".equalsIgnoreCase(request.getMethod())) {
    v_id     = request.getParameter("bookId")    != null ? request.getParameter("bookId").trim()    : "";
    v_name   = request.getParameter("bookName")  != null ? request.getParameter("bookName").trim()  : "";
    v_author = request.getParameter("author")    != null ? request.getParameter("author").trim()    : "";
    v_pub    = request.getParameter("publisher") != null ? request.getParameter("publisher").trim()  : "";
    v_qty    = request.getParameter("quantity")  != null ? request.getParameter("quantity").trim()   : "1";

    if (v_id.isEmpty() || v_name.isEmpty() || v_author.isEmpty() || v_qty.isEmpty()) {
      errorMsg = "Please fill in all mandatory fields (Book ID, Title, Author, Quantity).";
    } else {
      try {
        int qty = Integer.parseInt(v_qty);
        if (qty < 0) throw new NumberFormatException();
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(
               "INSERT INTO Books (Book_ID, Book_Name, Author, Publisher, Quantity) VALUES (?, ?, ?, ?, ?)")) {
          ps.setString(1, v_id);
          ps.setString(2, v_name);
          ps.setString(3, v_author);
          ps.setString(4, v_pub);
          ps.setInt(5, qty);
          ps.executeUpdate();
          msg = "Book \"" + v_name + "\" (ID: " + v_id + ") registered successfully in the digital catalog!";
          v_id = v_name = v_author = v_pub = ""; v_qty = "1";
        }
      } catch (NumberFormatException e) {
        errorMsg = "Quantity must be a valid non-negative integer.";
      } catch (SQLIntegrityConstraintViolationException e) {
        errorMsg = "Book ID \"" + v_id + "\" already exists. Each catalog identifier must be unique.";
      } catch (Exception e) {
        errorMsg = "Database error: " + e.getMessage();
      }
    }
  }
%>

<main style="padding: calc(var(--header-h) + 2.5rem) 1.5rem 5rem; max-width: 1100px; margin: 0 auto; position: relative; z-index: 10;">
  <!-- Editorial Page Header -->
  <div style="text-align: center; margin-bottom: 2.8rem;">
    <span style="font-size: 0.8rem; text-transform: uppercase; letter-spacing: 2px; color: var(--accent); font-weight: 800;">
      Catalog Intake &middot; Module 02
    </span>
    <h1 style="font-family: var(--font-serif); font-size: clamp(2.2rem, 4vw, 3.2rem); font-weight: 800; color: var(--text-hero); margin-top: 0.4rem;">
      Register New Book
    </h1>
    <p style="color: var(--text-secondary); max-width: 580px; margin: 0.6rem auto 0; font-size: 1.05rem;">
      Enter the architectural metadata for the literary volume. It will be indexed instantly into the live database.
    </p>
  </div>

  <% if (msg != null) { %>
    <div class="alert-banner-3d success" data-auto-dismiss="5000">
      <div class="alert-icon-wrap">✨</div>
      <div class="alert-content-wrap">
        <div class="alert-strong-title">Success</div>
        <%= msg %>
      </div>
    </div>
  <% } %>

  <% if (errorMsg != null) { %>
    <div class="alert-banner-3d error">
      <div class="alert-icon-wrap">⚠️</div>
      <div class="alert-content-wrap">
        <div class="alert-strong-title">Registration Blocked</div>
        <%= errorMsg %>
      </div>
    </div>
  <% } %>

  <!-- Form Panel -->
  <div class="form-panel-3d">
    <form action="addBook.jsp" method="post" novalidate>
      <div class="form-grid-3d">

        <!-- Book ID -->
        <div class="form-field-group">
          <label class="form-label-3d" for="bookId">Book Identifier (ID) <span class="req">*</span></label>
          <div class="input-shell-3d">
            <span class="input-icon-glyph">🏷️</span>
            <input class="input-3d" type="text" id="bookId" name="bookId" value="<%= v_id %>" placeholder="e.g. B105" required>
          </div>
          <span style="font-size: 0.74rem; color: var(--text-muted);">Unique alpha-numeric inventory code</span>
        </div>

        <!-- Quantity -->
        <div class="form-field-group">
          <label class="form-label-3d" for="quantity">Copies in Stock <span class="req">*</span></label>
          <div class="input-shell-3d">
            <span class="input-icon-glyph">🔢</span>
            <input class="input-3d" type="number" id="quantity" name="quantity" min="0" value="<%= v_qty %>" required>
          </div>
          <span style="font-size: 0.74rem; color: var(--text-muted);">Available volume count</span>
        </div>

        <!-- Book Title -->
        <div class="form-field-group span-2">
          <label class="form-label-3d" for="bookName">Book Title <span class="req">*</span></label>
          <div class="input-shell-3d">
            <span class="input-icon-glyph">📚</span>
            <input class="input-3d" type="text" id="bookName" name="bookName" value="<%= v_name %>" placeholder="e.g. Clean Architecture: A Craftsman's Guide" required>
          </div>
        </div>

        <!-- Author -->
        <div class="form-field-group">
          <label class="form-label-3d" for="author">Author <span class="req">*</span></label>
          <div class="input-shell-3d">
            <span class="input-icon-glyph">✍️</span>
            <input class="input-3d" type="text" id="author" name="author" value="<%= v_author %>" placeholder="e.g. Robert C. Martin" required>
          </div>
        </div>

        <!-- Publisher -->
        <div class="form-field-group">
          <label class="form-label-3d" for="publisher">Publisher</label>
          <div class="input-shell-3d">
            <span class="input-icon-glyph">🏢</span>
            <input class="input-3d" type="text" id="publisher" name="publisher" value="<%= v_pub %>" placeholder="e.g. Prentice Hall">
          </div>
        </div>

      </div>

      <div style="display: flex; gap: 1rem; align-items: center; margin-top: 2.2rem; flex-wrap: wrap;">
        <button type="submit" class="tactile-btn primary">
          <span>➕ Add to Catalog</span>
        </button>
        <a href="viewBooks.jsp" class="tactile-btn secondary">
          <span>View Catalog Repository</span>
        </a>
      </div>
    </form>
  </div>
</main>

<%@ include file="includes/footer.jsp" %>
