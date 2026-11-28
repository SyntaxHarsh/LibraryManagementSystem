<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
         import="java.sql.*, com.library.util.DBUtil" errorPage="error.jsp" %>
<%@ include file="includes/header.jsp" %>

<main style="padding: calc(var(--header-h) + 2.5rem) 2rem 5rem; max-width: 1360px; margin: 0 auto; position: relative; z-index: 10;">
  <!-- Editorial Page Header -->
  <div style="display: flex; align-items: flex-end; justify-content: space-between; flex-wrap: wrap; gap: 1.5rem; margin-bottom: 2.5rem;">
    <div>
      <span style="font-size: 0.8rem; text-transform: uppercase; letter-spacing: 2px; color: var(--accent); font-weight: 800;">
        Catalog Repository &middot; Module 03
      </span>
      <h1 style="font-family: var(--font-serif); font-size: clamp(2.2rem, 3.8vw, 3.2rem); font-weight: 800; color: var(--text-hero); margin-top: 0.4rem;">
        Complete Book Records
      </h1>
      <p style="color: var(--text-secondary); margin-top: 0.4rem; font-size: 1.05rem;">
        Full catalog inventory showing real-time circulation status and stock reserves.
      </p>
    </div>
    <div style="display: flex; gap: 1rem; align-items: center; flex-wrap: wrap;">
      <a href="searchBook.jsp" class="tactile-btn secondary">
        <span>🔍 Search Catalog</span>
      </a>
      <a href="addBook.jsp" class="tactile-btn primary">
        <span>➕ Register Book</span>
      </a>
    </div>
  </div>

  <!-- Data Panel 3D -->
  <div class="data-panel-3d">
    <div class="panel-header-3d">
      <div class="panel-title-group">
        <div class="panel-icon-badge">📖</div>
        <div>
          <div class="panel-main-title">Indexed Literature Catalog</div>
          <div class="panel-sub-title">Synchronized with live relational database</div>
        </div>
      </div>
    </div>

    <div class="table-responsive-wrapper">
      <table class="table-3d">
        <thead>
          <tr>
            <th>Book ID</th>
            <th>Book Title</th>
            <th>Author</th>
            <th>Publisher</th>
            <th>Copies in Stock</th>
            <th>Status</th>
            <th>Action</th>
          </tr>
        </thead>
        <tbody>
          <%
            int recordCount = 0;
            try (Connection con = DBUtil.getConnection();
                 Statement st = con.createStatement();
                 ResultSet rs = st.executeQuery("SELECT * FROM Books ORDER BY Book_ID ASC")) {
              while (rs.next()) {
                recordCount++;
                String bId = rs.getString("Book_ID");
                String bName = rs.getString("Book_Name");
                String bAuthor = rs.getString("Author");
                String bPub = rs.getString("Publisher");
                int qty = rs.getInt("Quantity");
          %>
          <tr>
            <td><span class="book-id-chip"><%= bId %></span></td>
            <td><strong><%= bName %></strong></td>
            <td style="color: var(--text-secondary);"><%= bAuthor %></td>
            <td style="color: var(--text-muted);"><%= bPub != null && !bPub.isEmpty() ? bPub : "—" %></td>
            <td>
              <div class="stock-meter">
                <strong><%= qty %></strong>
                <div class="stock-dots">
                  <% int dots = Math.min(qty, 5); for (int d=0; d<5; d++) { %>
                    <div class="stock-dot <%= d < dots ? "" : "empty" %>"></div>
                  <% } %>
                </div>
              </div>
            </td>
            <td>
              <% if (qty > 2) { %>
                <span class="status-pill success">In Stock</span>
              <% } else if (qty > 0) { %>
                <span class="status-pill warning">Low Stock</span>
              <% } else { %>
                <span class="status-pill danger">Out of Stock</span>
              <% } %>
            </td>
            <td>
              <% if (qty > 0) { %>
                <a href="issueBook.jsp?bookId=<%= bId %>" class="tactile-btn primary" style="padding: 0.4rem 0.95rem; font-size: 0.82rem;">
                  Issue Book
                </a>
              <% } else { %>
                <span style="font-size: 0.82rem; color: var(--text-muted); padding: 0.4rem 0.6rem;">Unavailable</span>
              <% } %>
            </td>
          </tr>
          <%
              }
            } catch (Exception e) {
          %>
          <tr>
            <td colspan="7" style="color: var(--danger); padding: 2rem;">Error reading catalog database: <%= e.getMessage() %></td>
          </tr>
          <%
            }
            if (recordCount == 0) {
          %>
          <tr>
            <td colspan="7" style="text-align: center; color: var(--text-muted); padding: 3rem;">
              No books registered in the catalog yet. Click "Register Book" above to populate the repository.
            </td>
          </tr>
          <% } %>
        </tbody>
      </table>
    </div>
  </div>
</main>

<%@ include file="includes/footer.jsp" %>
