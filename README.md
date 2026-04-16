# Robus - Bus Ticketing and Operator Management System

## Overview
Robus is a Java web application built for bus ticket booking, scheduling, operator management, and passenger administration. It is designed as a classic JSP/Servlet project deployable on Apache Tomcat and backed by MySQL.

The application supports:
- Passenger registration, login, profile management, email verification, OTP verification
- Bus search, booking, and ticket confirmation
- Operator onboarding, bus route management, fare scheduling, and schedule control
- Admin-style oversight for bookings, schedules, routes, drivers, and operators
- Real-time schedule status operations: active, upcoming, ongoing, completed, and cancelled

## Technology Stack
- Java Servlet API + JSP
- Apache Tomcat deployment
- MySQL database
- HTML/CSS/JavaScript front-end with dynamic JSP pages
- Custom JSP tag libraries via `WEB-INF/app.tld`
- Client-side validation, AJAX, and reusable UI behavior through `static/js`

## Architecture
The project follows a web MVC pattern:
- `*.jsp` pages provide the user interface and views
- Servlet controllers in `WEB-INF/src/controllers` handle HTTP requests and business workflows
- Utility packages and model classes in `WEB-INF/src/*` support database access, validation, and session handling
- `WEB-INF/web.xml` stores application context parameters for configuration, including database, email, captcha, and application URL

## Key Modules and Features

### Passenger/User Module
- `signup.jsp`, `login.jsp`, `verify_email.jsp`, `email_verification.jsp`, `confirm_booking.jsp`
- `UpdateUserBasicProfileServlet`, `UpdateUserStatusServlet`, `SendVerificationEmailServlet`, `VerifyOTPServlet`
- Email verification and OTP-based validation before booking and account activation
- View and modify user profile information via `manage_user_profile.jsp`

### Booking and Search
- Search bus routes in `search_bus_form.jsp` and display results in `search_results.jsp`
- Ticket booking through `bookTicket.js` and booking confirmation pages
- Booking management via `manage_bookings.jsp` with support for cancellation and status updates
- `BookTicketServlet`, `CancelBookingServlet`, `ConfirmBookingServlet` handle end-to-end ticket lifecycle

### Operator and Schedule Management
- `operator_signup.jsp`, `operator_dashboard.jsp`, `operator_schedule.jsp`, `operator_routes.jsp`, `operator_buses.jsp`
- Operator bus and route configuration with bellwether endpoints like `AddBusServlet`, `AddOperatorRouteServlet`, `AddBusScheduleServlet`
- Mid-city route support, fare factor management, seating updates, and halting time control
- Schedule status management using servlets such as `UpdateScheduleStatusServlet`, `GetOngoingBusScheduleServlet`, `GetUpcomingBusScheduleServlet`

### Administration and Reporting
- Operator admin pages: `manage_operator_profile.jsp`, `manage_routes.jsp`, `manage_bus_schedule.jsp`, `manage_fare_factor.jsp`
- Admin-style data retrieval: `GetActiveOperatorAccountServlet`, `GetAllBookingServlet`, `GetAllDriverServlet`, `GetAllScheduleServlet`
- Driver and schedule management endpoints support status toggling and active/inactive filtering

### Utility and Supporting Features
- Email notifications and admin help contact using `SendHelpQueryServlet`, `SendVerificationEmailServlet`
- Dynamic page layout and active URL highlighting via custom EL functions in `WEB-INF/app.tld`
- File upload support for operator banners, certificates, logos, and user profile pictures using servlets like `UploadOperatorBannerServlet` and `UploadUserProfilePicServlet`
- Resource-driven static content in `static/css`, `static/js`, and `static/media`

## Data and Database Design
The project uses a MySQL database named `btsdb`.

### Configured in `WEB-INF/web.xml`
- Driver: `com.mysql.cj.jdbc.Driver`
- Protocol: `jdbc:mysql`
- Host: `localhost`
- Port: `3306`
- Database: `btsdb`
- User: `root`
- Password: `1234`

### Example SQL Files
- `operator.sql`
- `user.sql`
- `query.sql`

These files appear to contain schema or sample data for operator and user entities.

## Deployment
1. Deploy the `robus` folder to Apache Tomcat's `webapps` directory.
2. Ensure MySQL is running and the `btsdb` schema is created.
3. Update database credentials and email/captcha configuration in `WEB-INF/web.xml` if needed.
4. Start Tomcat and access the app at:
   - `http://localhost:8989/robus`

## Important Configuration
### Application context parameters in `WEB-INF/web.xml`
- `dbdriver`, `dbprotocol`, `dbhost`, `dbport`, `dbname`, `dbuser`, `dbpassword`
- `app_email`, `app_email_password`
- `captcha_site_key`, `captcha_secret_key`
- `admin_mail`, `admin_help_mail`
- `mail_code`
- `app_url`

These values are used by data access utilities, authentication/verification, and notification services.

## Frontend / UI Design
The UI is composed of multiple JSP pages and reusable navigation/footer components.
- JSPs are organized by user flows such as booking, operator management, and help pages
- Shared elements include `logged_navbar.jsp`, `operator_navbar.jsp`, `operator_footer.jsp`, `user_footer.jsp`, and `welcome_navbar.jsp`
- Static assets are located under `static/css` and `static/js`
- JavaScript modules manage form submissions, search, authentication, modal behavior, pagination, and notifications

## Custom Tag Library
`WEB-INF/app.tld` defines JSP functions and tags:
- `currentDate()` returns formatted date
- `activeURL(HttpServletRequest)` highlights the active navigation link
- `monthShort()` formats short month labels
- `activeYear()` returns the current year
- `layout` tag for operator dashboard layout handling

## Interview Talking Points
- Built a full Java web application using JSP/Servlets without modern frameworks, demonstrating hands-on knowledge of classic Java EE web architecture.
- Designed and implemented multi-role support: passengers, bus operators, and administration.
- Handled real-world features like schedule lifecycle management, fare factor calculation, route midpoint handling, and driver/operator status workflows.
- Integrated server-side email verification, OTP validation, dynamic user/operator onboarding, and configurable app settings through `web.xml`.
- Managed static UI assets, re-usable JSP fragments, and client-side logic for an interactive booking experience.
- Deployed on Apache Tomcat with MySQL as the backend and used context parameters for environment configuration.

## Suggested Enhancements
- Move configuration values out of `web.xml` into environment-specific properties or a secure vault.
- Add prepared statements and validation to prevent SQL injection.
- Introduce a persistent logging framework for audit trails and error tracking.
- Upgrade to a modern frontend framework or component library for improved UX.
- Add unit/integration tests for servlets and data access components.

## File Structure Summary
- Root JSP views: `*.jsp`
- Static assets: `static/css`, `static/js`, `static/media`
- Java source controllers: `WEB-INF/src/controllers`
- Tag definition: `WEB-INF/app.tld`
- Web config: `WEB-INF/web.xml`
- Upload directories: `uploads/bus`, `uploads/commons`, `uploads/driver`, `uploads/operator`, `uploads/user`

---

For interview preparation, you can walk through the user journey from signup → search → booking → confirmation, then explain the operator and admin workflows for managing routes, fares, buses, and schedule statuses.