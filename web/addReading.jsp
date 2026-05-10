<%@ include file="includes/header.jsp" %>
<div class="container"><div class="card">
<h2>Add Reading</h2>
<form action="ReadingServlet" method="post">
<label>Meter ID</label><input name="meterId" required>
<label>Date</label><input type="date" name="readingDate" required>
<label>Units</label><input name="units" required>
<button>Save</button>
</form>
</div></div>
<%@ include file="includes/footer.jsp" %>
