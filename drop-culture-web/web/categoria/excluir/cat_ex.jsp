<%-- 
    Document   : cat_ex
    Created on : 30 de nov. de 2026
    Author     : Gustavo Silva
--%>

<%@page import="model.DAO.CategoriaDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Drop Culture - Excluir Categoria</title>
    </head>
    <body>
        <h2>Gerenciamento de Categorias (CRTL) - Excluir Id</h2>
        <%
            request.setCharacterEncoding("UTF-8");

            int id = Integer.parseInt(request.getParameter("id"));

            CategoriaDAO catDAO = new CategoriaDAO();

            if (catDAO.excluir(id) == true) {
                out.println("<br> Categoria Excluída com sucesso! ");
            } else {
                out.println("<br> <b>Categoria Não excluída!!!</b> ");
            }
        %>
        <br><br>
        <a href="excluir.html">Voltar</a>
    </body>
</html>