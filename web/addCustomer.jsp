<%@ include file="includes/header.jsp" %>

<div class="container">
    <div class="card">

        <h2>Add Customer</h2>

        <form action="CustomerServlet" method="post">

            <label>Full Name</label>
            <input type="text" name="name" required>

            <label>Address</label>
            <input type="text" name="address">

            <label>Phone</label>
            <input type="text" name="phone">

            <label>Customer Type</label>
            <select name="type">
                <option>Household</option>
                <option>Business</option>
            </select>

            <button class="btn" type="submit">Save Customer</button>

        </form>

    </div>
</div>

<%@ include file="includes/footer.jsp" %>
