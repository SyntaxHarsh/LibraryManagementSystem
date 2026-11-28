<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
         import="java.sql.*, com.library.util.DBUtil" errorPage="error.jsp" %>
<%@ include file="includes/header.jsp" %>

<%
  int totalTitles = 0, totalCopies = 0, totalIssued = 0, totalReturned = 0;
  try (Connection con = DBUtil.getConnection()) {
    try (Statement st = con.createStatement();
         ResultSet rs = st.executeQuery("SELECT COUNT(*) t, COALESCE(SUM(Quantity),0) q FROM Books")) {
      if (rs.next()) { totalTitles = rs.getInt("t"); totalCopies = rs.getInt("q"); }
    }
    try (Statement st = con.createStatement();
         ResultSet rs = st.executeQuery("SELECT COUNT(*) c FROM Issue WHERE Return_Date IS NULL")) {
      if (rs.next()) totalIssued = rs.getInt("c");
    }
    try (Statement st = con.createStatement();
         ResultSet rs = st.executeQuery("SELECT COUNT(*) c FROM Issue WHERE Return_Date IS NOT NULL")) {
      if (rs.next()) totalReturned = rs.getInt("c");
    }
  } catch (Exception ignored) {}
%>

<!-- ── 1. SIGNATURE 3D HERO STAGE WITH SPLITTING LIBRARY SHELVES ── -->
<section class="shelf-stage-3d">
  <!-- Three.js 3D WebGL Canvas -->
  <canvas id="threejs-canvas"></canvas>

  <!-- Atmospheric Volumetric Light Rays & Dust -->
  <div class="atmospheric-rays"></div>

  <!-- Synchronized 3D Splitting Bookshelves (Left & Right halves) -->
  <div class="shelves-3d-wrapper">
    <!-- Left Bookshelf Half -->
    <div class="shelf-half left">
      <div class="shelf-structure">
        <div class="shelf-tier">
          <div class="book-spine-3d" style="height:85%;background:#8B1E2D;"></div>
          <div class="book-spine-3d" style="height:95%;background:#1E3A8A;"></div>
          <div class="book-spine-3d" style="height:78%;background:#B45309;"></div>
          <div class="book-spine-3d" style="height:90%;background:#15803D;"></div>
          <div class="book-spine-3d" style="height:82%;background:#4C1D95;"></div>
          <div class="book-spine-3d" style="height:98%;background:#722F37;"></div>
          <div class="book-spine-3d" style="height:75%;background:#0F766E;"></div>
        </div>
        <div class="shelf-tier">
          <div class="book-spine-3d" style="height:92%;background:#1F2937;"></div>
          <div class="book-spine-3d" style="height:80%;background:#7C3AED;"></div>
          <div class="book-spine-3d" style="height:88%;background:#B91C1C;"></div>
          <div class="book-spine-3d" style="height:76%;background:#047857;"></div>
          <div class="book-spine-3d" style="height:96%;background:#1D4ED8;"></div>
          <div class="book-spine-3d" style="height:84%;background:#D97706;"></div>
        </div>
        <div class="shelf-tier">
          <div class="book-spine-3d" style="height:82%;background:#374151;"></div>
          <div class="book-spine-3d" style="height:90%;background:#831843;"></div>
          <div class="book-spine-3d" style="height:94%;background:#065F46;"></div>
          <div class="book-spine-3d" style="height:79%;background:#9A3412;"></div>
          <div class="book-spine-3d" style="height:88%;background:#5B21B6;"></div>
        </div>
      </div>
    </div>

    <!-- Right Bookshelf Half -->
    <div class="shelf-half right">
      <div class="shelf-structure">
        <div class="shelf-tier">
          <div class="book-spine-3d" style="height:90%;background:#0F766E;"></div>
          <div class="book-spine-3d" style="height:76%;background:#722F37;"></div>
          <div class="book-spine-3d" style="height:96%;background:#4C1D95;"></div>
          <div class="book-spine-3d" style="height:84%;background:#15803D;"></div>
          <div class="book-spine-3d" style="height:92%;background:#B45309;"></div>
          <div class="book-spine-3d" style="height:80%;background:#1E3A8A;"></div>
        </div>
        <div class="shelf-tier">
          <div class="book-spine-3d" style="height:85%;background:#B91C1C;"></div>
          <div class="book-spine-3d" style="height:94%;background:#1D4ED8;"></div>
          <div class="book-spine-3d" style="height:78%;background:#047857;"></div>
          <div class="book-spine-3d" style="height:92%;background:#7C3AED;"></div>
          <div class="book-spine-3d" style="height:88%;background:#1F2937;"></div>
        </div>
        <div class="shelf-tier">
          <div class="book-spine-3d" style="height:92%;background:#5B21B6;"></div>
          <div class="book-spine-3d" style="height:82%;background:#9A3412;"></div>
          <div class="book-spine-3d" style="height:96%;background:#065F46;"></div>
          <div class="book-spine-3d" style="height:75%;background:#831843;"></div>
          <div class="book-spine-3d" style="height:89%;background:#374151;"></div>
        </div>
      </div>
    </div>
  </div>

  <!-- Hero Crystal-Clear Frosted Glass Centerpiece -->
  <div class="hero-center-content">
    <div class="hero-badge-pill">
      <span class="badge-pulsing-dot"></span>
      <span>Spatial Architecture &middot; Digital Sanctum</span>
    </div>

    <h1 class="hero-headline">
      Your Library,<br>
      <span class="gradient-text">Reimagined.</span>
    </h1>

    <p class="hero-subtext">
      An architectural digital sanctum engineered for seamless cataloging, intelligent borrowing, and real-time literature management. Scroll down to enter.
    </p>

    <div class="hero-cta-group">
      <a href="#features-stage" id="exploreBtn" class="tactile-btn primary">
        <span>Explore Library</span>
        <span>↓</span>
      </a>
      <a href="viewBooks.jsp" class="tactile-btn secondary">
        <span>Browse Catalog</span>
        <span>📖</span>
      </a>
    </div>
  </div>

  <!-- Subtle Scroll Indicator -->
  <div class="scroll-indicator-wrap" title="Scroll to split the shelves and explore">
    <div class="scroll-mouse">
      <div class="scroll-wheel"></div>
    </div>
    <span class="scroll-label">Scroll To Enter</span>
  </div>
</section>

<!-- ── 2. REVEALED 3D GLASS PANELS EMERGING FROM BEHIND THE SHELVES ── -->
<section class="emerging-stage-section" id="features-stage">
  <div class="section-editorial-header">
    <span class="editorial-kicker">Spatial Operations</span>
    <h2 class="editorial-title">Architectural Features</h2>
    <p class="editorial-subtitle">
      Physical library modules emerge from within the central bookshelf mechanism. Every option is fully wired to live operations.
    </p>
  </div>

  <!-- Emerging 3D Feature Cards Grid (6 Modules With Thematic Animations) -->
  <div class="features-3d-grid">

    <!-- Card 1: Register New Book (ANIMATION: Book sliding & slotting into shelf) -->
    <a href="addBook.jsp" class="glass-card-3d">
      <div class="card-specular-sheen"></div>
      <div class="card-top-row">
        <div class="card-3d-icon-badge">➕</div>
        <span class="card-module-tag">MODULE 02</span>
      </div>

      <!-- Action Animation Diorama: Book Adding -->
      <div class="card-anim-diorama" title="Animation: Book sliding into shelf repository">
        <div class="anim-add-stage">
          <div class="diorama-book-static" style="height: 50px;"></div>
          <div class="diorama-book-static" style="height: 58px; background: #3B82F6;"></div>
          <!-- Animated Incoming Book -->
          <div class="diorama-book-incoming"></div>
          <div class="diorama-book-static" style="height: 54px; background: #10B981;"></div>
          <div class="diorama-book-static" style="height: 48px; background: #F59E0B;"></div>
        </div>
        <div class="diorama-shelf-plank"></div>
      </div>

      <h3 class="card-title-3d">Register New Book</h3>
      <p class="card-desc-3d">
        Intake new titles into the central repository. Enter Book ID, Title, Author, Publisher, and initial inventory stock.
      </p>
      <div class="card-action-bar">
        <span class="card-action-text">Add Book Details</span>
        <div class="card-arrow-circle">→</div>
      </div>
    </a>

    <!-- Card 2: Book Records (ANIMATION: Books fanning open in 3D wave) -->
    <a href="viewBooks.jsp" class="glass-card-3d">
      <div class="card-specular-sheen"></div>
      <div class="card-top-row">
        <div class="card-3d-icon-badge">📖</div>
        <span class="card-module-tag">MODULE 03</span>
      </div>

      <!-- Action Animation Diorama: Catalog Wave -->
      <div class="card-anim-diorama" title="Animation: Catalog volumes interactive shelf wave">
        <div class="anim-catalog-stage">
          <div class="diorama-book-fan"></div>
          <div class="diorama-book-fan"></div>
          <div class="diorama-book-fan"></div>
          <div class="diorama-book-fan"></div>
        </div>
        <div class="diorama-shelf-plank"></div>
      </div>

      <h3 class="card-title-3d">Catalog & Records</h3>
      <p class="card-desc-3d">
        Explore complete collection records, live stock meters, and availability indicators. Direct single-click issue access.
      </p>
      <div class="card-action-bar">
        <span class="card-action-text">View All Books</span>
        <div class="card-arrow-circle">→</div>
      </div>
    </a>

    <!-- Card 3: Search Book (ANIMATION: Glowing scanner beam seeking book) -->
    <a href="searchBook.jsp" class="glass-card-3d">
      <div class="card-specular-sheen"></div>
      <div class="card-top-row">
        <div class="card-3d-icon-badge">🔍</div>
        <span class="card-module-tag">MODULE 04</span>
      </div>

      <!-- Action Animation Diorama: Scanner Sweep -->
      <div class="card-anim-diorama" title="Animation: Laser scanner seeking book across shelf">
        <div class="anim-search-stage">
          <div class="diorama-book-static" style="height: 52px; background: #64748B;"></div>
          <!-- Target Book Highlighted by Scanner -->
          <div class="diorama-search-target"></div>
          <div class="diorama-book-static" style="height: 56px; background: #475569;"></div>
          <div class="diorama-book-static" style="height: 48px; background: #334155;"></div>
          <!-- Sweeping Laser Beam -->
          <div class="diorama-scanner-beam"></div>
        </div>
        <div class="diorama-shelf-plank"></div>
      </div>

      <h3 class="card-title-3d">Intelligent Search</h3>
      <p class="card-desc-3d">
        Multi-attribute query engine. Locate books instantly by unique Book ID, title keywords, or author names.
      </p>
      <div class="card-action-bar">
        <span class="card-action-text">Query Catalog</span>
        <div class="card-arrow-circle">→</div>
      </div>
    </a>

    <!-- Card 4: Issue Book (ANIMATION: Book lifting out & checkout badge) -->
    <a href="issueBook.jsp" class="glass-card-3d">
      <div class="card-specular-sheen"></div>
      <div class="card-top-row">
        <div class="card-3d-icon-badge">📤</div>
        <span class="card-module-tag">MODULE 05</span>
      </div>

      <!-- Action Animation Diorama: Issue Flow -->
      <div class="card-anim-diorama" title="Animation: Book checked out to student (-1 copy)">
        <div class="anim-issue-stage">
          <div class="diorama-book-static" style="height: 52px; background: #475569;"></div>
          <!-- Issued Book Floating Out -->
          <div class="diorama-issue-book"></div>
          <div class="diorama-book-static" style="height: 48px; background: #64748B;"></div>
          <span class="diorama-checkout-badge">-1 ISSUED</span>
        </div>
        <div class="diorama-shelf-plank"></div>
      </div>

      <h3 class="card-title-3d">Circulation & Issue</h3>
      <p class="card-desc-3d">
        Check out books to students. Records student Roll Number, Book ID, and Issue Date with automated inventory decrement.
      </p>
      <div class="card-action-bar">
        <span class="card-action-text">Process Checkout</span>
        <div class="card-arrow-circle">→</div>
      </div>
    </a>

    <!-- Card 5: Return Book (ANIMATION: Restitution book snapping into empty slot) -->
    <a href="returnBook.jsp" class="glass-card-3d">
      <div class="card-specular-sheen"></div>
      <div class="card-top-row">
        <div class="card-3d-icon-badge">📥</div>
        <span class="card-module-tag">MODULE 06</span>
      </div>

      <!-- Action Animation Diorama: Return Restitution -->
      <div class="card-anim-diorama" title="Animation: Book returned to empty slot (+1 copy)">
        <div class="anim-return-stage">
          <div class="diorama-book-static" style="height: 54px; background: #475569;"></div>
          <!-- Empty Slot With Snapping Return Book -->
          <div class="diorama-empty-slot">
            <div class="diorama-return-book"></div>
          </div>
          <div class="diorama-book-static" style="height: 50px; background: #64748B;"></div>
          <span class="diorama-return-badge">+1 RESTORED</span>
        </div>
        <div class="diorama-shelf-plank"></div>
      </div>

      <h3 class="card-title-3d">Returns & Clearance</h3>
      <p class="card-desc-3d">
        Close active borrowings with automated stock restoration. Features a pending return quick-selection matrix.
      </p>
      <div class="card-action-bar">
        <span class="card-action-text">Process Return</span>
        <div class="card-arrow-circle">→</div>
      </div>
    </a>

    <!-- Card 6: Vital Statistics Hub (ANIMATION: Holographic fluctuating bars) -->
    <div class="glass-card-3d">
      <div class="card-specular-sheen"></div>
      <div class="card-top-row">
        <div class="card-3d-icon-badge">📊</div>
        <span class="card-module-tag">ANALYTICS</span>
      </div>

      <!-- Action Animation Diorama: Telemetry Bars -->
      <div class="card-anim-diorama" title="Animation: Live inventory telemetry telemetry wave">
        <div class="anim-stats-stage">
          <div class="diorama-chart-bar"></div>
          <div class="diorama-chart-bar"></div>
          <div class="diorama-chart-bar"></div>
          <div class="diorama-chart-bar"></div>
        </div>
        <div class="diorama-shelf-plank"></div>
      </div>

      <h3 class="card-title-3d">Repository Vitals</h3>
      <p class="card-desc-3d">
        Live telemetry tracking circulating titles, total inventory volumes, and student lending ratios directly from MySQL.
      </p>
      <div class="card-action-bar">
        <span class="card-action-text">Real-Time Sync</span>
        <div class="card-arrow-circle">✓</div>
      </div>
    </div>
  </div>

  <!-- ── 3. LIVE VITAL STATISTICS COUNTER BANNERS ── -->
  <div class="stats-banner-3d">
    <div class="stat-card-3d">
      <div class="stat-accent-bar"></div>
      <div class="stat-top">
        <span class="stat-label-3d">Book Titles</span>
        <div class="stat-icon-wrap">📚</div>
      </div>
      <div class="stat-value-3d"><%= totalTitles %></div>
      <div class="stat-sub-3d">Unique titles cataloged</div>
    </div>

    <div class="stat-card-3d">
      <div class="stat-accent-bar"></div>
      <div class="stat-top">
        <span class="stat-label-3d">Available Stock</span>
        <div class="stat-icon-wrap">✅</div>
      </div>
      <div class="stat-value-3d"><%= totalCopies %></div>
      <div class="stat-sub-3d">Total copies ready on shelf</div>
    </div>

    <div class="stat-card-3d">
      <div class="stat-accent-bar"></div>
      <div class="stat-top">
        <span class="stat-label-3d">Active Loans</span>
        <div class="stat-icon-wrap">📤</div>
      </div>
      <div class="stat-value-3d"><%= totalIssued %></div>
      <div class="stat-sub-3d">Books currently checked out</div>
    </div>

    <div class="stat-card-3d">
      <div class="stat-accent-bar"></div>
      <div class="stat-top">
        <span class="stat-label-3d">Total Returns</span>
        <div class="stat-icon-wrap">📥</div>
      </div>
      <div class="stat-value-3d"><%= totalReturned %></div>
      <div class="stat-sub-3d">Completed lending cycles</div>
    </div>
  </div>

  <!-- ── 4. RECENT CATALOG DATA PANEL ── -->
  <div class="data-panel-3d">
    <div class="panel-header-3d">
      <div class="panel-title-group">
        <div class="panel-icon-badge">📖</div>
        <div>
          <div class="panel-main-title">Recent Catalog Additions</div>
          <div class="panel-sub-title">Latest literary acquisitions registered in the digital sanctum</div>
        </div>
      </div>
      <a href="viewBooks.jsp" class="tactile-btn secondary" style="padding: 0.5rem 1.1rem; font-size: 0.82rem;">
        View Full Repository →
      </a>
    </div>
    <div class="table-responsive-wrapper">
      <table class="table-3d">
        <thead>
          <tr>
            <th>Book ID</th>
            <th>Title</th>
            <th>Author</th>
            <th>Publisher</th>
            <th>Available Copies</th>
            <th>Status</th>
            <th>Action</th>
          </tr>
        </thead>
        <tbody>
          <%
            int recentCount = 0;
            try (Connection con = DBUtil.getConnection();
                 Statement st = con.createStatement();
                 ResultSet rs = st.executeQuery("SELECT * FROM Books ORDER BY Book_ID DESC LIMIT 5")) {
              while (rs.next()) {
                recentCount++;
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
                <a href="issueBook.jsp?bookId=<%= bId %>" class="tactile-btn primary" style="padding: 0.4rem 0.95rem; font-size: 0.8rem;">
                  Issue
                </a>
              <% } else { %>
                <span style="font-size: 0.8rem; color: var(--text-muted);">Unavailable</span>
              <% } %>
            </td>
          </tr>
          <%
              }
            } catch (Exception e) {
          %>
          <tr><td colspan="7" style="color: var(--danger); padding: 1.5rem;">Database query error: <%= e.getMessage() %></td></tr>
          <%
            }
            if (recentCount == 0) {
          %>
          <tr><td colspan="7" style="text-align: center; color: var(--text-muted); padding: 2.5rem;">No books cataloged yet. Use the Add Book module above to begin.</td></tr>
          <% } %>
        </tbody>
      </table>
    </div>
  </div>

  <!-- ── 5. ACTIVE CIRCULATION DATA PANEL ── -->
  <div class="data-panel-3d">
    <div class="panel-header-3d">
      <div class="panel-title-group">
        <div class="panel-icon-badge" style="background: var(--warning-bg); color: var(--warning);">📤</div>
        <div>
          <div class="panel-main-title">Active Borrowing Circulation</div>
          <div class="panel-sub-title">Student checkouts awaiting return clearance</div>
        </div>
      </div>
      <a href="returnBook.jsp" class="tactile-btn secondary" style="padding: 0.5rem 1.1rem; font-size: 0.82rem;">
        Process Returns Matrix →
      </a>
    </div>
    <div class="table-responsive-wrapper">
      <table class="table-3d">
        <thead>
          <tr>
            <th>Issue #</th>
            <th>Student Roll No</th>
            <th>Book ID</th>
            <th>Book Title</th>
            <th>Issue Date</th>
            <th>Action</th>
          </tr>
        </thead>
        <tbody>
          <%
            int activeIssues = 0;
            try (Connection con = DBUtil.getConnection();
                 Statement st = con.createStatement();
                 ResultSet rs = st.executeQuery(
                   "SELECT i.Issue_ID, i.Roll_No, i.Book_ID, b.Book_Name, i.Issue_Date " +
                   "FROM Issue i JOIN Books b ON i.Book_ID = b.Book_ID " +
                   "WHERE i.Return_Date IS NULL ORDER BY i.Issue_Date DESC LIMIT 5")) {
              while (rs.next()) {
                activeIssues++;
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
            <td style="color: var(--text-secondary);"><%= bName %></td>
            <td style="color: var(--text-muted);"><%= iDate %></td>
            <td>
              <a href="returnBook.jsp?issueId=<%= iId %>" class="tactile-btn secondary" style="padding: 0.38rem 0.9rem; font-size: 0.8rem; border-color: var(--accent);">
                Return Book
              </a>
            </td>
          </tr>
          <%
              }
            } catch (Exception e) {
          %>
          <tr><td colspan="6" style="color: var(--danger); padding: 1.5rem;">Database query error: <%= e.getMessage() %></td></tr>
          <%
            }
            if (activeIssues == 0) {
          %>
          <tr><td colspan="6" style="text-align: center; color: var(--text-muted); padding: 2.5rem;">All issued books have been returned. Zero pending clearances.</td></tr>
          <% } %>
        </tbody>
      </table>
    </div>
  </div>
</section>

<!-- 3D Bookshelf Motion Engine -->
<script src="js/shelf3d.js"></script>

<%@ include file="includes/footer.jsp" %>
