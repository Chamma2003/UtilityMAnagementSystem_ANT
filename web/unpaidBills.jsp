<%@ page import="java.sql.*" %>
<%@ page import="com.ums.db.DBConnection" %>
<%@ include file="includes/header.jsp" %>
<div class="container"><div class="card">
<h2>Unpaid Bills</h2>
<table>
<tr><th>ID</th><th>Meter</th><th>Month</th><th>Amount</th></tr>
<%
Connection c=DBConnection.getConnection();
ResultSet r=c.createStatement().executeQuery("SELECT * FROM vw_UnpaidBills");
while(r.next()){
%>
<tr>
<td><%=r.getInt(1)%></td>
<td><%=r.getInt(2)%></td>
<td><%=r.getString(3)%></td>
<td><%=r.getDouble(4)%></td>
</tr>
<%}%>
</table>
</div></div>
<%@ include file="includes/footer.jsp" %>
