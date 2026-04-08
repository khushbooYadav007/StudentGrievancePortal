<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // This makes it global: Pulling the email from the session
    String currentEmail = (String) session.getAttribute("userEmail");
    if (currentEmail == null) {
        currentEmail = "khushboo9218@gmail.com"; // Default for development
    }
%>
<style>
    .account-bar {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 12px 24px;
        background: #f8f9fa;
        border-bottom: 1px solid #dadce0;
        font-family: 'Segoe UI', Tahoma, sans-serif;
        font-size: 14px;
    }
    .user-identity { display: flex; align-items: center; gap: 8px; color: #5f6368; }
    .switch-link { color: #1a73e8; text-decoration: none; font-weight: 500; cursor: pointer; }
    .not-shared { color: #70757a; font-size: 12px; margin-left: 8px; }
</style>

<div class="account-bar">
    <div class="user-identity">
        <strong><%= currentEmail %></strong>
        <span class="not-shared">Not shared</span>
    </div>
    <a href="LogoutServlet" class="switch-link">Switch account</a>
</div>