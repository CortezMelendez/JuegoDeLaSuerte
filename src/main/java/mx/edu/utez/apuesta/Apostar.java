package mx.edu.utez.apuesta;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/ApostarServlet")
public class Apostar extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int numero = (int) (Math.random() * 12) + 1;

        if (numero == 7 || numero == 12) {
            resp.sendRedirect("resultado.jsp?numero=" + numero);
        } else if (numero == 3 || numero == 10) {
            resp.sendRedirect("resultado.jsp?numero=" + numero);
        } else {
            req.setAttribute("mensaje", "¡Vuelve a intentarlo!");
            req.setAttribute("numero", numero);
            req.getRequestDispatcher("index.jsp").forward(req, resp);
        }
    }
}
