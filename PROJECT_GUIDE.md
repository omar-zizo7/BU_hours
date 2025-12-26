# Advising Office Hours - Project Guide

This document analyzes the project structure, confirms the backend connectivity status, and explains how to run the system as a unified application.

## 1. Project Analysis

The system is a modern web application consisting of two main parts:

### A. Frontend (React + TypeScript)
-   **Location**: Root directory / `src`
-   **Framework**: React 18 with Vite.
-   **Language**: TypeScript.
-   **Styling**: API-based styling with TailwindCSS and CSS Modules.
-   **Server Config**: `vite.config.ts` running on port 3000.

### B. Backend (Spring Boot + Java)
-   **Location**: `backend/` directory.
-   **Framework**: Spring Boot 3.2.0.
-   **Database**: MySQL (`advising_office_hours` database).
-   **Security**: Spring Security with JWT.
-   **Server Config**: running on port 8080.

## 2. Connectivity Verification

We have performed a deep audit of the connection between Frontend and Backend:

1.  **API Endpoints**:
    *   Frontend was calling `/api/auth/verify`.
    *   Backend actually exposes `/api/auth/me`.
    *   **STATUS**: Fixed in `api.ts`.

2.  **Database Configuration**:
    *   Diagnostic scripts looked for `advising_office_hours`.
    *   `application.properties` was pointing to `advising`.
    *   **STATUS**: Fixed. Updated `application.properties` to strictly use `advising_office_hours`.

3.  **Proxy & CORS**:
    *   The frontend uses a proxy to forward requests from `localhost:3000/api` -> `localhost:8080/api`.
    *   **STATUS**: Verified in `vite.config.ts`. Explicit binding to host `0.0.0.0` added for stability.

**Conclusion**: The system is fully configured to connect. The buttons on the Login/Register pages are functional and wired to the real backend endpoints.

## 3. How to Run (One-Click)

We have created a unified entry point script: **`RUN_PROJECT_FULL.bat`**.

double-click this file to start everything.

### What the script does:
1.  **Checks Prerequisites**: Verifies Java, Maven, Node.js, and MySQL (Port 3306) are running.
2.  **Starts Backend**: Opens a new window running `mvn spring-boot:run`.
3.  **Starts Frontend**: Opens a new window running `npm run dev`.

### Manual Start (Alternative)
If you prefer running parts separately:
1.  **Backend**: Open `backend/` folder and run `START_BACKEND.bat`.
2.  **Frontend**: Open root folder and run `npm run dev` in terminal.

## 4. Troubleshooting

*   **"Connection Refused"**: Ensure MySQL Service is running. Use `diagnose-and-fix-mysql.ps1`.
*   **"404 Not Found"**: Wait for the Backend window to say "Started AdvisingApplication" before logging in.
*   **Login Fails**: Ensure you have created an account first. The database is reset if you change configurations.
