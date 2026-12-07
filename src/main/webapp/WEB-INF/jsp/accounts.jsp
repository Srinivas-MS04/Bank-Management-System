<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.FSD2project.Project.model.Bank" %>
<%
    List<Bank> accounts = (List<Bank>) request.getAttribute("accounts");
    String message = (String) request.getAttribute("Message");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Bank Accounts</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bank.css">
</head>
<body>
<div class="page-wrapper">
    <div class="card">
        <div class="card-header">
            <h1>Bank Accounts</h1>
            <a href="${pageContext.request.contextPath}/banks" class="btn btn-primary">Create New Account</a>
        </div>
        <table class="accounts-table">
            <thead>
            <tr>
                <th>ID</th>
                <th>Account No</th>
                <th>Holder Name</th>
                <th>Type</th>
                <th class="num-col">Balance</th>
                <th class="actions-cell">Actions</th>
            </tr>
            </thead>
            <tbody>
            <% if (accounts != null && !accounts.isEmpty()) {
                for (Bank b : accounts) { %>
            <tr>
                <td><%= b.getId() %></td>
                <td><%= b.getAccountNumber() %></td>
                <td><%= b.getHolderName() %></td>
                <td><%= b.getAccountType() %></td>
                <td class="num-col"><%= b.getBalance() %></td>
                <td class="actions-cell">
                    <div class="actions-group">
                        <a href="${pageContext.request.contextPath}/banks?editId=<%= b.getId() %>" class="btn btn-edit">Edit</a>
                        <form action="${pageContext.request.contextPath}/banks/delete/<%= b.getId() %>" method="post" class="inline-form" onsubmit="return confirm('Delete account <%= b.getAccountNumber() %>?');">
                            <button type="submit" class="btn btn-delete">Delete</button>
                        </form>
                    </div>
                </td>
            </tr>
            <% } } else { %>
            <tr>
                <td colspan="6" class="empty-cell">No accounts found</td>
            </tr>
            <% } %>
            </tbody>
        </table>
        <% if (message != null) { %>
            <p class="msg"><%= message %></p>
        <% } %>
    </div>
</div>
</body>
</html>