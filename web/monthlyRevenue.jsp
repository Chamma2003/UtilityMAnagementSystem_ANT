<%@ page import="java.sql.*" %>
<%@ page import="com.ums.db.DBConnection" %>
<%@ include file="includes/header.jsp" %>
<div class="container"><div class="card">
<h2>Monthly Revenue</h2>
<table>
<tr><th>Month</th><th>Total</th></tr>
<%
ResultSet r=DBConnection.getConnection()
.createStatement().executeQuery("SELECT * FROM vw_MonthlyRevenue");
while(r.next()){
%>
<tr><td><%=r.getString(1)%></td><td><%=r.getDouble(2)%></td></tr>
<%}%>
</table>
</div></div>
<%@ include file="includes/footer.jsp" %>
