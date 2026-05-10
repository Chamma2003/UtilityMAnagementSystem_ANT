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

@WebServlet("/ReadingServlet")
public class ReadingServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int meterId = Integer.parseInt(request.getParameter("meterId"));
        String readingDate = request.getParameter("readingDate");
        int units = Integer.parseInt(request.getParameter("units"));

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO MeterReading (MeterID, ReadingDate, UnitsUsed) VALUES (?,?,?)"
            );
            ps.setInt(1, meterId);
            ps.setString(2, readingDate);
            ps.setInt(3, units);
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("index.jsp");
    }
}
