<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<%@ page import="java.sql.*" %>
<%@ page import="com.ums.db.DBConnection" %>
<%@ include file="includes/header.jsp" %>

<%
    int totalCustomers = 0;
    int totalMeters = 0;
    int unpaidBills = 0;
    double totalRevenue = 0;

    try {
        Connection con = DBConnection.getConnection();

        ResultSet rs1 = con.createStatement()
                .executeQuery("SELECT COUNT(*) FROM Customer");
        if (rs1.next()) totalCustomers = rs1.getInt(1);

        ResultSet rs2 = con.createStatement()
                .executeQuery("SELECT COUNT(*) FROM Meter");
        if (rs2.next()) totalMeters = rs2.getInt(1);

        ResultSet rs3 = con.createStatement()
                .executeQuery("SELECT COUNT(*) FROM Bill WHERE Status='Unpaid'");
        if (rs3.next()) unpaidBills = rs3.getInt(1);

        ResultSet rs4 = con.createStatement()
                .executeQuery("SELECT ISNULL(SUM(Amount),0) FROM Bill");
        if (rs4.next()) totalRevenue = rs4.getDouble(1);

    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<div class="container">
    <div class="card">

        <h2 style="text-align:center;">Dashboard</h2>
        <p style="text-align:center; margin-top:8px;">
            Utility Management System Overview
        </p>

        <!-- STAT CARDS -->
        <div class="stats">

            <div class="stat-card">
                <h3>Total Customers</h3>
                <p><%= totalCustomers %></p>
                <span>?</span>
                <a href="viewCustomers.jsp">View Customers</a>
            </div>

            <div class="stat-card bg-green">
                <h3>Total Meters</h3>
                <p><%= totalMeters %></p>
                <span>?</span>
                <a href="addMeter.jsp">Add Meter</a>
            </div>

            <div class="stat-card bg-orange">
                <h3>Unpaid Bills</h3>
                <p><%= unpaidBills %></p>
                <span>?</span>
                <a href="unpaidBills.jsp">View Unpaid Bills</a>
            </div>

            <div class="stat-card bg-purple">
                <h3>Total Revenue (LKR)</h3>
                <p><%= String.format("%,.2f", totalRevenue) %></p>
                <span>?</span>
                <a href="monthlyRevenue.jsp">View Revenue</a>
            </div>

        </div>

        <!-- QUICK ACTIONS -->
        

    </div>
</div>

<%@ include file="includes/footer.jsp" %>
