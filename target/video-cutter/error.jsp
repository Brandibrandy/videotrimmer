<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true"%>
<%
    Integer statusCode = (Integer) request.getAttribute("javax.servlet.error.status_code");
    int status = statusCode == null ? HttpServletResponse.SC_INTERNAL_SERVER_ERROR : statusCode.intValue();
    String requestUri = (String) request.getAttribute("javax.servlet.error.request_uri");
    boolean apiRequest = requestUri != null && requestUri.contains("/api/");

    response.setStatus(status);
    response.setHeader("Cache-Control", "no-store");
    if (apiRequest) {
        response.setContentType("application/json");
        String errorMessage = status == HttpServletResponse.SC_NOT_FOUND
            ? "The requested service endpoint was not found."
            : "The service could not complete the request. Please try again.";
        out.print("{\"success\":false,\"error\":\"" + errorMessage + "\"}");
        return;
    }

    boolean notFound = status == HttpServletResponse.SC_NOT_FOUND;
    boolean clientError = status >= 400 && status < 500;
    String errorCode = String.valueOf(status);
    String title = notFound ? "We couldn't find that page"
        : (clientError ? "We couldn't process that request" : "Something went wrong");
    String message = notFound
        ? "That address may have changed or may not exist. You can return to the video editor and continue."
        : (clientError
            ? "Check the address or request, then try again."
            : "The page couldn't be loaded right now. Please try again, or return to the video editor.");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="theme-color" content="#f4f5ef">
    <title><%= errorCode %> · Video Cutter</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/site.css">
</head>
<body>
    <%@ include file="header.jsp" %>
    <main class="error-page">
        <section class="error-card" aria-labelledby="error-title">
            <p class="error-code" aria-hidden="true"><%= errorCode %></p>
            <h1 id="error-title"><%= title %></h1>
            <p><%= message %></p>
            <a class="error-home" href="<%= request.getContextPath() %>/">Back to video editor</a>
        </section>
    </main>
    <%@ include file="footer.jsp" %>
</body>
</html>
