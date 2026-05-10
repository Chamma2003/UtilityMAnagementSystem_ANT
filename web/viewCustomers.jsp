<%@ page import="java.sql.*" %>
<%@ page import="com.ums.db.DBConnection" %>
<%@ include file="includes/header.jsp" %>

<div class="container">
    <div class="card">

        <h2 style="text-align:center;">Customer List</h2>
        <p style="text-align:center; color:#64748b;">
            Registered utility customers
        </p>

        <!-- Search box (UI only) -->
        <input type="text" id="searchInput" placeholder="Search by name or address..."
               style="margin-top:20px; padding:10px; width:100%; border-radius:6px; border:1px solid #cbd5e1;">

        <table id="customerTable">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Address</th>
                    <th>Phone</th>
                    <th>Type</th>
                </tr>
            </thead>
            <tbody>

            <%
                Connection con = DBConnection.getConnection();
                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery("SELECT * FROM Customer");

                while (rs.next()) {
            %>
                <tr>
                    <td><%= rs.getInt("CustomerID") %></td>
                    <td><%= rs.getString("FullName") %></td>
                    <td><%= rs.getString("Address") %></td>
                    <td><%= rs.getString("Phone") %></td>
                    <td>
                        <span style="
                            padding:4px 10px;
                            border-radius:20px;
                            color:white;
                            background:<%= rs.getString("CustomerType").equals("Business") ? "#7c3aed" : "#2563eb" %>;
                        ">
                            <%= rs.getString("CustomerType") %>
                        </span>
                    </td>
                </tr>
            <%
                }
            %>

            </tbody>
        </table>

    </div>
</div>

<script>
    // Search an filter
    document.getElementById("searchInput").addEventListener("keyup", function () {
        let value = this.value.toLowerCase();
        let rows = document.querySelectorAll("#customerTable tbody tr");

        rows.forEach(row => {
            row.style.display = row.innerText.toLowerCase().includes(value) ? "" : "none";
        });
    });
</script>

<%@ include file="includes/footer.jsp" %>
