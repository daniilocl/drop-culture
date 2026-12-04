<%-- 
    Document   : vend_ex
    Created on : 3 de dez. de 2026
    Author     : Gabriel / Gustavo Silva
--%>

<%@page import="model.DAO.VendedorDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Drop Culture - Excluir Vendedor</title>
    </head>
    <body>
        <h2>Gerenciamento de Vendedores (CRTL) - Excluir Id</h2>
        <%
            request.setCharacterEncoding("UTF-8");

            int id = Integer.parseInt(request.getParameter("id"));

            VendedorDAO vendDAO = new VendedorDAO();

            if (vendDAO.excluir(id) == true) {
                out.println("<br> Vendedor Excluído com sucesso! ");
            } else {
                out.println("<br> <b>Vendedor Não excluído!!!</b> ");
            }
        %>
        <br><br>
        <a href="excluir.html">Voltar</a>
    </body>
</html>