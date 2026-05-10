<%@ include file="includes/header.jsp" %>
<div class="container"><div class="card">
<h2>Generate Bill</h2>
<form action="BillServlet" method="post">
<label>Meter ID</label><input name="meterId" required>
<label>Units</label><input name="units" required>
<label>Month</label><input name="billMonth" value="Jan-2026">
<button>Generate</button>
</form>
</div></div>
<%@ include file="includes/footer.jsp" %>
