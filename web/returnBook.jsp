<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
         import="java.sql.*, java.time.LocalDate, com.library.util.DBUtil" errorPage="error.jsp" %>
<%@ include file="includes/header.jsp" %>

<%
  String preIssueId = request.getParameter("issueId") != null ? request.getParameter("issueId").trim() : "";
  String msg = null, errorMsg = null;

  if ("POST".equalsIgnoreCase(request.getMethod())) {
    String issueIdS    = request.getParameter("issueId");
    String bookId      = request.getParameter("bookId");
    String returnDateS = request.getParameter("returnDate");

    issueIdS    = issueIdS    != null ? issueIdS.trim()    : "";
    bookId      = bookId      != null ? bookId.trim()      : "";
    returnDateS = returnDateS != null ? returnDateS.trim() : "";

    if (issueIdS.isEmpty() && bookId.isEmpty()) {
      errorMsg = "Please provide either an Issue ID or a Book ID to identify the return.";
    } else if (returnDateS.isEmpty()) {
      errorMsg = "Return date is mandatory.";
    } else {
      try (Connection con = DBUtil.getConnection()) {
        con.setAutoCommit(false); // Atomic return transaction

        int targetIssueId = -1;
        String targetBookId = "";

        if (!issueIdS.isEmpty()) {
          try (PreparedStatement ps = con.prepareStatement(
                 "SELECT Issue_ID, Book_ID FROM Issue WHERE Issue_ID = ? AND Return_Date IS NULL")) {
            ps.setInt(1, Integer.parseInt(issueIdS));
            try (ResultSet rs = ps.executeQuery()) {
              if (rs.next()) {
                targetIssueId = rs.getInt("Issue_ID");
                targetBookId = rs.getString("Book_ID");
              }
            }
          }
        } else if (!bookId.isEmpty()) {
          try (PreparedStatement ps = con.prepareStatement(
                 "SELECT Issue_ID, Book_ID FROM Issue WHERE Book_ID = ? AND Return_Date IS NULL ORDER BY Issue_Date ASC LIMIT 1")) {
            ps.setString(1, bookId);
            try (ResultSet rs = ps.executeQuery()) {
              if (rs.next()) {
                targetIssueId = rs.getInt("Issue_ID");
                targetBookId = rs.getString("Book_ID");
              }
            }
          }
        }

        if (targetIssueId == -1) {
          con.rollback();
          errorMsg = "No active (unreturned) borrowing record exists for the provided criteria.";
        } else {
          // 1. Update Return_Date in Issue table
          try (PreparedStatement updateIssue = con.prepareStatement(
                 "UPDATE Issue SET Return_Date = ? WHERE Issue_ID = ?")) {
            updateIssue.setDate(1, Date.valueOf(returnDateS));
            updateIssue.setInt(2, targetIssueId);
            updateIssue.executeUpdate();
          }

          // 2. Increment Quantity in Books table
          try (PreparedStatement updateBook = con.prepareStatement(
                 "UPDATE Books SET Quantity = Quantity + 1 WHERE Book_ID = ?")) {
            updateBook.setString(1, targetBookId);
            updateBook.executeUpdate();
          }

          con.commit();
          msg = "Issue #" + targetIssueId + " cleared! Book (ID: " + targetBookId + ") returned and inventory restored (+1).";
          preIssueId = "";
        }
      } catch (Exception e) {
        errorMsg = "Return clearance failed: " + e.getMessage();
      }
    }
  }
%>

<main style="padding: calc(var(--header-h) + 2.5rem) 2rem 5rem; max-width: 1280px; margin: 0 auto; position: relative; z-index: 10;">
  <!-- Editorial Page Header -->
  <div style="text-align: center; margin-bottom: 2.8rem;">
    <span style="font-size: 0.8rem; text-transform: uppercase; letter-spacing: 2px; color: var(--accent); font-weight: 800;">
      Inventory Restitution &middot; Module 06
    </span>
    <h1 style="font-family: var(--font-serif); font-size: clamp(2.2rem, 4vw, 3.2rem); font-weight: 800; color: var(--text-hero); margin-top: 0.4rem;">
      Return Book & Clearance
    </h1>
    <p style="color: var(--text-secondary); max-width: 580px; margin: 0.6rem auto 0; font-size: 1.05rem;">
      Process literary returns to close loan obligations and replenish available library shelf counts.
    </p>
  </div>

  <% if (msg != null) { %>
    <div class="alert-banner-3d success" data-auto-dismiss="5000">
      <div class="alert-icon-wrap">✨</div>
      <div class="alert-content-wrap">
        <div class="alert-strong-title">Return Completed</div>
        <%= msg %>
      </div>
    </div>
  <% } %>

  <% if (errorMsg != null) { %>
    <div class="alert-banner-3d error">
      <div class="alert-icon-wrap">⚠️</div>
      <div class="alert-content-wrap">
        <div class="alert-strong-title">Clearance Rejected</div>
        <%= errorMsg %>
      </div>
    </div>
  <% } %>

  <!-- Return Form Panel -->
  <div class="form-panel-3d" style="max-width: 680px; margin-bottom: 3.5rem;">
    <form action="returnBook.jsp" method="post" novalidate>
      <div class="form-grid-3d">

        <!-- Issue ID -->
        <div class="form-field-group">
          <label class="form-label-3d" for="issueId">Issue Transaction ID</label>
          <div class="input-shell-3d">
            <span class="input-icon-glyph">#</span>
            <input class="input-3d" style="font-family: var(--font-mono);" type="number" id="issueId" name="issueId" value="<%= preIssueId %>" placeholder="e.g. 1">
          </div>
          <span style="font-size: 0.74rem; color: var(--text-muted);">From checkout receipt or list below</span>
        </div>

        <!-- Book ID -->
        <div class="form-field-group">
          <label class="form-label-3d" for="bookId">Book ID <span style="font-weight:400; color:var(--text-muted);">(optional)</span></label>
          <div class="input-shell-3d">
            <span class="input-icon-glyph">🏷️</span>
            <input class="input-3d" type="text" id="bookId" name="bookId" placeholder="e.g. B101">
          </div>
          <span style="font-size: 0.74rem; color: var(--text-muted);">Alternative identifier</span>
        </div>

        <!-- Return Date -->
        <div class="form-field-group span-2">
          <label class="form-label-3d" for="returnDate">Return Date <span class="req">*</span></label>
          <div class="input-shell-3d">
            <span class="input-icon-glyph">📅</span>
            <input class="input-3d" type="date" id="returnDate" name="returnDate" value="<%= LocalDate.now().toString() %>" required>
          </div>
        </div>

      </div>

      <div style="display: flex; gap: 1rem; align-items: center; margin-top: 2rem; flex-wrap: wrap;">
        <button type="submit" class="tactile-btn primary">
          <span>Confirm Return</span>
        </button>
        <a href="viewBooks.jsp" class="tactile-btn secondary">
          <span>View Catalog</span>
        </a>
      </div>
    </form>
  </div>

  <!-- Pending Clearances Matrix (Active Checkouts) -->
  <div class="data-panel-3d">
    <div class="panel-header-3d">
      <div class="panel-title-group">
        <div class="panel-icon-badge" style="background: var(--warning-bg); color: var(--warning);">⏳</div>
        <div>
          <div class="panel-main-title">Pending Return Obligations</div>
          <div class="panel-sub-title">Click "Select" to auto-populate the transaction ID above</div>
        </div>
      </div>
    </div>

    <div class="table-responsive-wrapper">
      <table class="table-3d">
        <thead>
          <tr>
            <th>Issue ID</th>
            <th>Student Roll No</th>
            <th>Book ID</th>
            <th>Book Title</th>
            <th>Checkout Date</th>
            <th>Action</th>
          </tr>
        </thead>
        <tbody>
          <%
            int pendingCount = 0;
            try (Connection con = DBUtil.getConnection();
                 Statement st = con.createStatement();
                 ResultSet rs = st.executeQuery(
                   "SELECT i.Issue_ID, i.Roll_No, i.Book_ID, b.Book_Name, i.Issue_Date " +
                   "FROM Issue i JOIN Books b ON i.Book_ID = b.Book_ID " +
                   "WHERE i.Return_Date IS NULL ORDER BY i.Issue_Date DESC")) {
              while (rs.next()) {
                pendingCount++;
                int iId = rs.getInt("Issue_ID");
                String rNo = rs.getString("Roll_No");
                String bId = rs.getString("Book_ID");
                String bName = rs.getString("Book_Name");
                Date iDate = rs.getDate("Issue_Date");
          %>
          <tr>
            <td style="font-family: var(--font-mono); font-weight: 700; color: var(--text-muted);">#<%= iId %></td>
            <td><strong><%= rNo %></strong></td>
            <td><span class="book-id-chip"><%= bId %></span></td>
            <td><%= bName %></td>
            <td style="color: var(--text-muted);"><%= iDate %></td>
            <td>
              <a href="returnBook.jsp?issueId=<%= iId %>" class="tactile-btn secondary" style="padding: 0.35rem 0.85rem; font-size: 0.8rem; border-color: var(--accent);">
                Select
              </a>
            </td>
          </tr>
          <%
              }
            } catch (Exception e) {
          %>
          <tr>
            <td colspan="6" style="color: var(--danger); padding: 1.5rem;">Error querying pending loans: <%= e.getMessage() %></td>
          </tr>
          <%
            }
            if (pendingCount == 0) {
          %>
          <tr>
            <td colspan="6" style="text-align: center; color: var(--text-muted); padding: 3rem;">
              All loaned books have been returned. Zero pending clearances.
            </td>
          </tr>
          <% } %>
        </tbody>
      </table>
    </div>
  </div>
</main>

<%@ include file="includes/footer.jsp" %>
