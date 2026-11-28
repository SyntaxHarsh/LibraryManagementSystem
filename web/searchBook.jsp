<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
         import="java.sql.*, com.library.util.DBUtil" errorPage="error.jsp" %>
<%@ include file="includes/header.jsp" %>

<%
  String q = request.getParameter("q");
  if (q != null) q = q.trim();
  boolean hasQuery = q != null && !q.isEmpty();
%>

<main style="padding: calc(var(--header-h) + 2.5rem) 2rem 5rem; max-width: 1200px; margin: 0 auto; position: relative; z-index: 10;">
  <!-- Editorial Page Header -->
  <div style="text-align: center; margin-bottom: 2.8rem;">
    <span style="font-size: 0.8rem; text-transform: uppercase; letter-spacing: 2px; color: var(--accent); font-weight: 800;">
      Intelligent Discovery &middot; Module 04
    </span>
    <h1 style="font-family: var(--font-serif); font-size: clamp(2.2rem, 4vw, 3.2rem); font-weight: 800; color: var(--text-hero); margin-top: 0.4rem;">
      Search Catalog
    </h1>
    <p style="color: var(--text-secondary); max-width: 580px; margin: 0.6rem auto 0; font-size: 1.05rem;">
      Query literary works by unique Book ID, title fragment, or author name.
    </p>
  </div>

  <!-- Search Input Shell -->
  <div class="form-panel-3d" style="max-width: 780px; margin-bottom: 3rem; padding: 1.8rem 2rem;">
    <form action="searchBook.jsp" method="get" style="display: flex; gap: 1rem; flex-wrap: wrap;">
      <div class="input-shell-3d" style="flex: 1; min-width: 280px;">
        <span class="input-icon-glyph">🔍</span>
        <input class="input-3d" type="text" name="q" value="<%= hasQuery ? q : "" %>" placeholder="Enter Book ID, title, or author name..." required autofocus>
      </div>
      <button type="submit" class="tactile-btn primary">
        <span>Search</span>
      </button>
      <% if (hasQuery) { %>
        <a href="searchBook.jsp" class="tactile-btn secondary">
          <span>Clear</span>
        </a>
      <% } %>
    </form>
  </div>

  <!-- Search Results Panel -->
  <% if (hasQuery) { %>
    <div class="data-panel-3d">
      <div class="panel-header-3d">
        <div class="panel-title-group">
          <div class="panel-icon-badge">🔎</div>
          <div>
            <div class="panel-main-title">Matches for &ldquo;<%= q %>&rdquo;</div>
            <div class="panel-sub-title">Filtered records from central repository</div>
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
              <th>Available Copies</th>
              <th>Status</th>
              <th>Action</th>
            </tr>
          </thead>
          <tbody>
            <%
              int searchHits = 0;
              try (Connection con = DBUtil.getConnection();
                   PreparedStatement ps = con.prepareStatement(
                     "SELECT * FROM Books WHERE Book_ID = ? OR Book_Name LIKE ? OR Author LIKE ? ORDER BY Book_Name ASC")) {
                ps.setString(1, q);
                ps.setString(2, "%" + q + "%");
                ps.setString(3, "%" + q + "%");

                try (ResultSet rs = ps.executeQuery()) {
                  while (rs.next()) {
                    searchHits++;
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
                  <span class="status-pill success">Available</span>
                <% } else if (qty > 0) { %>
                  <span class="status-pill warning">Low Stock</span>
                <% } else { %>
                  <span class="status-pill danger">Depleted</span>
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
                  }
                } catch (Exception e) {
            %>
            <tr>
              <td colspan="7" style="color: var(--danger); padding: 2rem;">Error executing query: <%= e.getMessage() %></td>
            </tr>
            <%
              }
              if (searchHits == 0) {
            %>
            <tr>
              <td colspan="7" style="text-align: center; color: var(--text-muted); padding: 3rem;">
                No books found matching &ldquo;<%= q %>&rdquo;. Verify spelling or try another keyword.
              </td>
            </tr>
            <% } %>
          </tbody>
        </table>
      </div>
    </div>
  <% } %>
</main>

<%@ include file="includes/footer.jsp" %>
