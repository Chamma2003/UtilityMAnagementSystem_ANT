<link rel="stylesheet" href="css/style.css">

<div class="header">Utility Management System</div>

<div class="navbar">
    <a href="index.jsp">Dashboard</a>

<%
    String role = (String) session.getAttribute("role");
    if ("Admin".equals(role)) {
%>
    <a href="addCustomer.jsp">Customers</a>
    <a href="addMeter.jsp">Meters</a>
    <a href="addReading.jsp">Readings</a>
<% } %>

    <a href="generateBill.jsp">Billing</a>
    <a href="addPayment.jsp">Payments</a>
    <a href="unpaidBills.jsp">Unpaid Bills</a>
    <a href="monthlyRevenue.jsp">Revenue</a>
    <a href="logout.jsp">Logout</a>
</div>
