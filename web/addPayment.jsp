<%@ include file="includes/header.jsp" %>
<div class="container"><div class="card">
<h2>Add Payment</h2>
<form action="PaymentServlet" method="post">
<label>Bill ID</label><input name="billId" required>
<label>Amount</label><input name="amount" required>
<button>Pay</button>
</form>
</div></div>
<%@ include file="includes/footer.jsp" %>
