<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
  <head>
    <c:import url="essential_page_import.jsp" />
    <title>Services | RoBus</title>

    <style>
      :root {
        --black: #0f0f0f;
        --dark-gray: #1a1a1a;
        --gray: #6b7280;
        --light-gray: #f5f5f5;
        --white: #ffffff;
      }

      body {
        background-color: var(--light-gray);
        color: var(--black);
      }

      /* ================= HEADER ================= */
      .page-header {
        color: var(--white);
        padding: 90px 0 70px;
        text-align: center;
      }

      .page-header h1 {
        font-size: 3rem;
        font-weight: 700;
        margin-bottom: 16px;
      }

      .page-header p {
        font-size: 1.1rem;
        color: #d1d5db;
        max-width: 720px;
        margin: 0 auto;
      }

      /* ================= SERVICE CARD ================= */
      .service-section {
        background: var(--white);
        border-radius: 18px;
        padding: 50px;
        margin-bottom: 50px;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
        transition:
          transform 0.3s ease,
          box-shadow 0.3s ease;
      }

      .service-section:hover {
        transform: translateY(-6px);
        box-shadow: 0 18px 45px rgba(0, 0, 0, 0.12);
      }

      .service-image {
        height: 340px;
        border-radius: 14px;
        overflow: hidden;
        background: #e5e7eb;
      }

      .service-image img {
        width: 100%;
        height: 100%;
        object-fit: cover;
      }

      .service-number {
        font-size: 0.9rem;
        font-weight: 700;
        color: var(--gray);
        letter-spacing: 1px;
        margin-bottom: 10px;
        display: block;
      }

      .service-content h2 {
        font-size: 2rem;
        font-weight: 700;
        margin-bottom: 18px;
      }

      .service-content p {
        font-size: 1.05rem;
        color: var(--gray);
        line-height: 1.75;
        margin-bottom: 25px;
      }

      .features-list {
        list-style: none;
        padding: 0;
        margin-bottom: 30px;
      }

      .features-list li {
        padding: 6px 0;
        font-size: 0.95rem;
        color: var(--dark-gray);
      }
      .cta-banner {
        border-radius: 20px;
        padding: 70px 40px;
        text-align: center;
        margin: 80px 0;
      }

      .cta-banner h3 {
        font-size: 2.4rem;
        font-weight: 700;
        margin-bottom: 20px;
      }

      .cta-banner p {
        font-size: 1.1rem;
        max-width: 700px;
        margin: 0 auto 35px;
      }

      .cta-banner a {
        margin: 6px;
      }
      @media (max-width: 768px) {
        .page-header h1 {
          font-size: 2.2rem;
        }

        .service-section {
          padding: 30px 22px;
        }

        .service-image {
          height: 260px;
          margin-bottom: 25px;
        }

        .service-content h2 {
          font-size: 1.6rem;
        }
      }
    </style>
  </head>
  <c:choose>
    <c:when test="${not empty sessionScope.operator}">
      <div class="dashContainer">
        <c:import url="operator_navbar.jsp" />

        <!-- Main content -->
        <main class="content-wrapper bg-light">
          <c:import url="operator_sidebar.jsp" />

          <!-- Dashboard Content -->
          <div class="wrapper">
            <!-- OPERATOR SERVICES HEADER -->
            <section class="page-header bg-primary">
              <div class="container">
                <h1>Operator Services</h1>
                <p>
                  Everything a bus operator needs to manage operations
                  efficiently - from fleet control to route planning and driver
                  scheduling.
                </p>
              </div>
            </section>

            <div class="container" style="max-width: 1140px; margin-top: 70px">
              <!-- OPERATOR SERVICE 1 -->
              <div class="service-section">
                <div class="row align-items-center g-4">
                  <div class="col-lg-6">
                    <div class="service-image">
                      <img
                        src="${pageContext.request.contextPath}/static/media/images/ChatGPT Image Jan 31, 2026, 11_01_29 PM.jpg"
                        alt="Manage Buses"
                      />
                    </div>
                  </div>
                  <div class="col-lg-6">
                    <span class="service-number">OPERATOR 01</span>
                    <div class="service-content">
                      <h2>Manage buses with complete visibility</h2>
                      <p>
                        Keep track of every bus in your buses from a single
                        dashboard. Add new buses, update details, assign routes,
                        and monitor status in real time.
                      </p>
                      <ul class="features-list">
                        <li>Add, update, or remove buses easily</li>
                        <li>Assign buses to routes instantly</li>
                        <li>Track availability and operational status</li>
                      </ul>
                      <a
                        href="/robus/operator_buses.do"
                        class="btn btn-primary rounded-pill fs-4 fw-semibold fs-6 px-4 py-2"
                        >Manage Buses</a
                      >
                    </div>
                  </div>
                </div>
              </div>

              <!-- OPERATOR SERVICE 2 -->
              <div class="service-section">
                <div class="row align-items-center g-4">
                  <div class="col-lg-6 order-lg-2">
                    <div class="service-image">
                      <img
                        src="${pageContext.request.contextPath}/static/media/images/Gemini_Generated_Image_we5qwkwe5qwkwe5q.jpg"
                        alt="Manage Routes"
                      />
                    </div>
                  </div>
                  <div class="col-lg-6 order-lg-1">
                    <span class="service-number">OPERATOR 02</span>
                    <div class="service-content">
                      <h2>Plan and control routes efficiently</h2>
                      <p>
                        Create and manage routes with full control over stops,
                        timings, pricing, and bus assignments - all designed to
                        reduce errors and maximize occupancy.
                      </p>
                      <ul class="features-list">
                        <li>Create and edit routes quickly</li>
                        <li>Define stops, timings, and fares</li>
                        <li>Assign buses based on demand</li>
                      </ul>
                      <a
                        href="/robus/operator_routes.do"
                        class="btn btn-primary rounded-pill fs-4 fw-semibold fs-6 px-4 py-2"
                        >Manage Routes</a
                      >
                    </div>
                  </div>
                </div>
              </div>

              <!-- OPERATOR SERVICE 3 -->
              <div class="service-section">
                <div class="row align-items-center g-4">
                  <div class="col-lg-6">
                    <div class="service-image">
                      <img
                        src="${pageContext.request.contextPath}/static/media/images/ChatGPT Image Jan 31, 2026, 11_08_02 PM.jpg"
                        alt="Driver Scheduling"
                      />
                    </div>
                  </div>
                  <div class="col-lg-6">
                    <span class="service-number">OPERATOR 03</span>
                    <div class="service-content">
                      <h2>Smart driver scheduling & assignment</h2>
                      <p>
                        Assign drivers to buses and routes with confidence.
                        Avoid overlaps, manage shifts efficiently, and ensure
                        smooth daily operations.
                      </p>
                      <ul class="features-list">
                        <li>Create driver profiles and availability</li>
                        <li>Assign shifts without conflicts</li>
                        <li>Maintain clear operational schedules</li>
                      </ul>
                      <a
                        href="/robus/operator_drivers.do"
                        class="btn btn-primary rounded-pill fs-4 fw-semibold fs-6 px-4 py-2"
                        >Manage Drivers</a
                      >
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </main>
        <c:import url="operator_footer.jsp" />
      </div>
    </c:when>
    <c:otherwise>
      <c:choose>
        <c:when test="${not empty sessionScope.user}">
          <c:import url="logged_navbar.jsp" />
        </c:when>
        <c:otherwise>
          <c:import url="welcome_navbar.jsp" />
        </c:otherwise>
      </c:choose>

      <c:import url="user_services.jsp" />
      <c:import url="user_footer.jsp" />
    </c:otherwise>
  </c:choose>
</html>
