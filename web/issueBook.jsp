<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
         import="java.sql.*, java.time.LocalDate, com.library.util.DBUtil" errorPage="error.jsp" %>
<%@ include file="includes/header.jsp" %>

<%
  String preBookId = request.getParameter("bookId") != null ? request.getParameter("bookId").trim() : "";
  String msg = null, errorMsg = null;

  if ("POST".equalsIgnoreCase(request.getMethod())) {
    String rollNo     = request.getParameter("rollNo");
    String bookId     = request.getParameter("bookId");
    String issueDateS = request.getParameter("issueDate");

    rollNo     = rollNo     != null ? rollNo.trim()     : "";
    bookId     = bookId     != null ? bookId.trim()     : "";
    issueDateS = issueDateS != null ? issueDateS.trim() : "";

    if (rollNo.isEmpty() || bookId.isEmpty() || issueDateS.isEmpty()) {
      errorMsg = "Please supply all required parameters (Student Roll Number, Book ID, Issue Date).";
    } else {
      try (Connection con = DBUtil.getConnection()) {
        con.setAutoCommit(false); // Atomic circulation transaction

        int currentQty = -1;
        String bookTitle = "";

        try (PreparedStatement checkStmt = con.prepareStatement(
               "SELECT Book_Name, Quantity FROM Books WHERE Book_ID = ? FOR UPDATE")) {
          checkStmt.setString(1, bookId);
          try (ResultSet rs = checkStmt.executeQuery()) {
            if (rs.next()) {
              bookTitle = rs.getString("Book_Name");
              currentQty = rs.getInt("Quantity");
            }
          }
        }

        if (currentQty == -1) {
          con.rollback();
          errorMsg = "Book ID \"" + bookId + "\" was not found in the catalog.";
        } else if (currentQty <= 0) {
          con.rollback();
          errorMsg = "All copies of \"" + bookTitle + "\" are currently checked out (Stock Depleted).";
        } else {
          int generatedIssueId = 0;
          try (PreparedStatement issueStmt = con.prepareStatement(
                 "INSERT INTO Issue (Roll_No, Book_ID, Issue_Date) VALUES (?, ?, ?)",
                 Statement.RETURN_GENERATED_KEYS)) {
            issueStmt.setString(1, rollNo);
            issueStmt.setString(2, bookId);
            issueStmt.setDate(3, Date.valueOf(issueDateS));
            issueStmt.executeUpdate();

            try (ResultSet gk = issueStmt.getGeneratedKeys()) {
              if (gk.next()) generatedIssueId = gk.getInt(1);
            }
          }

          try (PreparedStatement updateStmt = con.prepareStatement(
                 "UPDATE Books SET Quantity = Quantity - 1 WHERE Book_ID = ?")) {
            updateStmt.setString(1, bookId);
            updateStmt.executeUpdate();
          }

          con.commit();
          msg = "Issue #" + generatedIssueId + " recorded: \"" + bookTitle + "\" checked out to Roll No: " + rollNo + ". Inventory updated.";
          preBookId = "";
        }
      } catch (Exception e) {
        errorMsg = "Transaction failed: " + e.getMessage();
      }
    }
  }
%>

<main style="padding: calc(var(--header-h) + 2.5rem) 2rem 5rem; max-width: 1280px; margin: 0 auto; position: relative; z-index: 10;">
  <!-- Editorial Page Header -->
  <div style="text-align: center; margin-bottom: 2.8rem;">
    <span style="font-size: 0.8rem; text-transform: uppercase; letter-spacing: 2px; color: var(--accent); font-weight: 800;">
      Circulation Desk &middot; Module 05
    </span>
    <h1 style="font-family: var(--font-serif); font-size: clamp(2.2rem, 4vw, 3.2rem); font-weight: 800; color: var(--text-hero); margin-top: 0.4rem;">
      Issue Book to Student
    </h1>
    <p style="color: var(--text-secondary); max-width: 580px; margin: 0.6rem auto 0; font-size: 1.05rem;">
      Record an authorized literary checkout. The active copy count will decrement automatically by 1.
    </p>
  </div>

  <% if (msg != null) { %>
    <div class="alert-banner-3d success" data-auto-dismiss="5000">
      <div class="alert-icon-wrap">✨</div>
      <div class="alert-content-wrap">
        <div class="alert-strong-title">Checkout Confirmed</div>
        <%= msg %>
      </div>
    </div>
  <% } %>

  <% if (errorMsg != null) { %>
    <div class="alert-banner-3d error">
      <div class="alert-icon-wrap">⚠️</div>
      <div class="alert-content-wrap">
        <div class="alert-strong-title">Checkout Failed</div>
        <%= errorMsg %>
      </div>
    </div>
  <% } %>

  <!-- Two-Column Circulation Stage -->
  <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(360px, 1fr)); gap: 2rem; align-items: start;">

    <!-- Left: Form Panel -->
    <div class="form-panel-3d" style="max-width: 100%;">
      <form action="issueBook.jsp" method="post" novalidate>
        <div class="form-grid-3d full">

          <!-- Student Roll Number -->
          <div class="form-field-group">
            <label class="form-label-3d" for="rollNo">Student Roll Number <span class="req">*</span></label>
            <div class="input-shell-3d">
              <span class="input-icon-glyph">🎓</span>
              <input class="input-3d" type="text" id="rollNo" name="rollNo" placeholder="e.g. 24CS042" required autofocus>
            </div>
            <span style="font-size: 0.74rem; color: var(--text-muted);">Verified institutional identification code</span>
          </div>

          <!-- Book ID -->
          <div class="form-field-group">
            <label class="form-label-3d" for="bookId">Book Identifier (ID) <span class="req">*</span></label>
            <div class="input-shell-3d">
              <span class="input-icon-glyph">🏷️</span>
              <input class="input-3d" type="text" id="bookId" name="bookId" value="<%= preBookId %>" placeholder="e.g. B101" required>
            </div>
            <span style="font-size: 0.74rem; color: var(--text-muted);">Select from table on right or enter directly</span>
          </div>

          <!-- Issue Date -->
          <div class="form-field-group">
            <label class="form-label-3d" for="issueDate">Circulation Date <span class="req">*</span></label>
            <div class="input-shell-3d">
              <span class="input-icon-glyph">📅</span>
              <input class="input-3d" type="date" id="issueDate" name="issueDate" value="<%= LocalDate.now().toString() %>" required>
            </div>
          </div>

        </div>

        <div style="display: flex; gap: 1rem; align-items: center; margin-top: 2rem; flex-wrap: wrap;">
          <button type="submit" class="tactile-btn primary">
            <span>Confirm Issue</span>
          </button>
          <a href="viewBooks.jsp" class="tactile-btn secondary">
            <span>Check Inventory</span>
          </a>
        </div>
      </form>
    </div>

    <!-- Right: Available Books Quick Selection -->
    <div class="data-panel-3d" style="margin-bottom: 0;">
      <div class="panel-header-3d" style="padding: 1.25rem 1.6rem;">
        <div class="panel-title-group">
          <div class="panel-icon-badge" style="width: 36px; height: 36px; font-size: 1rem;">✅</div>
          <div>
            <div class="panel-main-title" style="font-size: 1.1rem;">Ready for Issue</div>
            <div class="panel-sub-title">Click "Select" to auto-fill the Book ID</div>
          </div>
        </div>
      </div>

      <div class="table-responsive-wrapper">
        <table class="table-3d" style="font-size: 0.85rem;">
          <thead>
            <tr>
              <th>ID</th>
              <th>Book Title</th>
              <th>Stock</th>
              <th>Action</th>
            </tr>
          </thead>
          <tbody>
            <%
              try (Connection con = DBUtil.getConnection();
                   Statement st = con.createStatement();
                   ResultSet rs = st.executeQuery(
                     "SELECT Book_ID, Book_Name, Quantity FROM Books WHERE Quantity > 0 ORDER BY Book_Name ASC LIMIT 6")) {
                int count = 0;
                while (rs.next()) {
                  count++;
                  String availId = rs.getString("Book_ID");
                  String availName = rs.getString("Book_Name");
                  int availQty = rs.getInt("Quantity");
            %>
            <tr>
              <td><span class="book-id-chip"><%= availId %></span></td>
              <td style="max-width: 180px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap;">
                <strong><%= availName %></strong>
              </td>
              <td><span class="status-pill success"><%= availQty %></span></td>
              <td>
                <a href="issueBook.jsp?bookId=<%= availId %>" class="tactile-btn secondary" style="padding: 0.3rem 0.75rem; font-size: 0.76rem;">
                  Select
                </a>
              </td>
            </tr>
            <%
                }
                if (count == 0) {
            %>
            <tr>
              <td colspan="4" style="text-align: center; color: var(--text-muted); padding: 2rem;">No books currently in stock to issue.</td>
            </tr>
            <%
                }
              } catch (Exception e) {
            %>
            <tr><td colspan="4" style="color: var(--danger); padding: 1rem;">Query error: <%= e.getMessage() %></td></tr>
            <% } %>
          </tbody>
        </table>
      </div>
    </div>

  </div>
</main>

<%@ include file="includes/footer.jsp" %>
