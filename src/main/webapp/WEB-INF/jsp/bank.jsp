<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.FSD2project.Project.model.Bank" %>
<%
    Bank editAccount = (Bank) request.getAttribute("editAccount");
    String message = (String) request.getAttribute("Message");
    boolean isEdit = (editAccount != null);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title><%= isEdit ? "Update Account" : "Create Account" %></title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bank.css">
</head>
<body>
<div class="page-wrapper page-wrapper--narrow">
    <div class="card">
        <div class="card-header">
            <h1><%= isEdit ? "Update Account" : "Create Account" %></h1>
        </div>
        <form id="bankForm" action="${pageContext.request.contextPath}<%= isEdit ? "/banks/update" : "/banks/create" %>" method="post">
            <% if (isEdit) { %>
                <input type="hidden" name="id" value="<%= editAccount.getId() %>">
            <% } %>
            <table class="form-table">
                <tr>
                    <th>Account No</th>
                    <td><input type="text" name="accountNumber" value="<%= isEdit ? editAccount.getAccountNumber() : "" %>" required></td>
                </tr>
                <tr>
                    <th>Holder Name</th>
                    <td><input type="text" name="holderName" value="<%= isEdit ? editAccount.getHolderName() : "" %>" required></td>
                </tr>
                <tr>
                    <th>Account Type</th>
                    <td>
                        <select name="accountType">
                            <option value="SAVINGS" <%= (isEdit && "SAVINGS".equals(editAccount.getAccountType())) ? "selected" : "" %>>SAVINGS</option>
                            <option value="CURRENT" <%= (isEdit && "CURRENT".equals(editAccount.getAccountType())) ? "selected" : "" %>>CURRENT</option>
                        </select>
                    </td>
                </tr>
                <tr>
                    <th>Balance</th>
                    <td><input type="number" step="0.01" min="0" name="balance" value="<%= isEdit ? editAccount.getBalance() : "" %>" required></td>
                </tr>
            </table>
            <div class="form-actions">
                <button type="submit" class="btn btn-primary"><%= isEdit ? "Update" : "Create" %></button>
                <a href="${pageContext.request.contextPath}/banks/list" class="btn btn-secondary">View Bank Accounts</a>
                <% if (isEdit) { %>
                    <a href="${pageContext.request.contextPath}/banks" class="btn btn-secondary">Cancel</a>
                <% } %>
            </div>
        </form>
        <% if (message != null) { %>
            <p class="msg"><%= message %></p>
        <% } %>
    </div>
</div>
<script>
    document.getElementById("bankForm").addEventListener("submit", function (e) {
        const balanceInput = this.querySelector('input[name="balance"]');
        if (parseFloat(balanceInput.value) < 0) {
            e.preventDefault();
            alert("Balance cannot be negative.");
        }
    });
</script>
</body>
</html>