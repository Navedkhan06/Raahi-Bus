<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> <%@ taglib
prefix="e" uri="bts" %>

<c:if test="${not empty sessionScope.operator}">
  <c:redirect url="operator_dashboard.do" />
</c:if>

<!DOCTYPE html>
<html lang="en">
  <head>
    <c:import url="essential_page_import.jsp" />
    <title>Book Bus Tickets Online | RoBus</title>

    <style>
      /* HERO */
      .hero-section {
        background:
          linear-gradient(135deg, rgba(0, 0, 0, 0.65), rgba(0, 0, 0, 0.45)),
          url("${pageContext.request.contextPath}/static/src/unnamed (1).jpg");
        background-size: cover;
        background-position: center;
        min-height: 75vh;
        display: flex;
        align-items: center;
      }

      .hero-title {
        font-size: 3.2rem;
        font-weight: 800;
        letter-spacing: -1px;
      }

      .hero-subtitle {
        font-size: 1.25rem;
        opacity: 0.9;
        max-width: 700px;
        margin: auto;
      }

      /* SEARCH CARD */
      .search-card {
        background: #ffffff;
        border-radius: 20px;
        box-shadow: 0 30px 80px rgba(0, 0, 0, 0.35);
        padding: 22px;
        margin-top: 40px;
      }

      /* FEATURES */
      .feature-card {
        border-radius: 18px;
        border: none;
        transition: all 0.35s ease;
        background: #fff;
      }

      .feature-card:hover {
        transform: translateY(-8px);
        box-shadow: 0 20px 45px rgba(0, 0, 0, 0.18);
      }

      .feature-icon {
        width: 70px;
        height: 70px;
        display: flex;
        align-items: center;
        justify-content: center;
        border-radius: 50%;
        margin: 0 auto 18px;
        font-size: 1.8rem;
      }

      /* STATS */
      .stats-section {
        background: linear-gradient(135deg, #0d6efd, #084298);
        color: #fff;
      }

      .stats-number {
        font-size: 2.4rem;
        font-weight: 800;
      }

      /* GENERAL */
      section {
        scroll-margin-top: 80px;
      }
    </style>
  </head>

  <body class="bg-light">
    <c:import url="essential_page_display.jsp" />

    <!-- NAVBAR -->
    <c:choose>
      <c:when test="${empty sessionScope.user}">
        <c:import url="welcome_navbar.jsp" />
      </c:when>
      <c:otherwise>
        <c:import url="logged_navbar.jsp" />
      </c:otherwise>
    </c:choose>

    <!-- HERO -->
    <section class="hero-section text-white">
      <div class="container text-center">
        <h1 class="hero-title mb-3">Simple. Fast. Reliable.</h1>
        <p class="hero-subtitle mb-4">
          Book bus tickets across India with live seat availability, trusted
          operators and instant confirmation.
        </p>

        <div class="row justify-content-center">
          <div class="col-lg-9 col-md-11">
            <div class="search-card">
              <c:import url="search_bus_form.jsp" />
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- FEATURES -->
    <section class="container py-5">
      <div class="text-center mb-5">
        <h2 class="fw-bold">Why Choose RoBus?</h2>
        <p class="text-muted">Simple, transparent and reliable bus booking</p>
      </div>

      <div class="row g-4">
        <!-- Feature 1 -->
        <div class="col-md-4">
          <div class="card feature-card h-100 text-center p-4">
            <div class="feature-icon bg-primary bg-opacity-10 text-primary">
              <i class="bi bi-search"></i>
            </div>
            <h5 class="fw-semibold">Quick Bus Search</h5>
            <p class="text-muted">
              Find buses instantly by source, destination and date with clear
              results.
            </p>
          </div>
        </div>

        <!-- Feature 2 -->
        <div class="col-md-4">
          <div class="card feature-card h-100 text-center p-4">
            <div class="feature-icon bg-success bg-opacity-10 text-success">
              <i class="bi bi-person-check"></i>
            </div>
            <h5 class="fw-semibold">Verified Operators</h5>
            <p class="text-muted">
              Travel with trusted and registered bus operators across multiple
              routes.
            </p>
          </div>
        </div>

        <!-- Feature 3 -->
        <div class="col-md-4">
          <div class="card feature-card h-100 text-center p-4">
            <div class="feature-icon bg-warning bg-opacity-10 text-warning">
              <i class="bi bi-calendar-check"></i>
            </div>
            <h5 class="fw-semibold">Seat Availability</h5>
            <p class="text-muted">
              View available seats clearly before booking with no hidden steps.
            </p>
          </div>
        </div>
      </div>
    </section>

    <c:import url="user_services.jsp" />

    <c:import url="user_footer.jsp" />
  </body>
</html>
