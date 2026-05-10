package com.ums.servlet;

import com.ums.db.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/BillServlet")
public class BillServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int meterId = Integer.parseInt(request.getParameter("meterId"));
        int units = Integer.parseInt(request.getParameter("units"));
        String billMonth = request.getParameter("billMonth");

        double amount = units * 25; // simple tariff logic

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO Bill (MeterID, BillMonth, Amount, Status) VALUES (?,?,?,?)"
            );
            ps.setInt(1, meterId);
            ps.setString(2, billMonth);
            ps.setDouble(3, amount);
            ps.setString(4, "Unpaid");
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("index.jsp");
    }
}
