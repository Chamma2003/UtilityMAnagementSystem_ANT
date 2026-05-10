<%@ include file="includes/header.jsp" %>
<div class="container"><div class="card">
<h2>Add Meter</h2>
<form action="MeterServlet" method="post">
<label>Customer ID</label><input name="customerId" required>
<label>Utility</label>
<select name="utilityId">
<option value="1">Electricity</option>
<option value="2">Water</option>
<option value="3">Gas</option>
</select>
<label>Meter Number</label><input name="meterNumber" required>
<button>Save</button>
</form>
</div></div>
<%@ include file="includes/footer.jsp" %>
