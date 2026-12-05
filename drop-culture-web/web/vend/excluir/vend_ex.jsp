<%-- 
    Document   : vend_ex
    Created on : 3 de dez. de 2026
    Author     : Gabriel / Gustavo Silva
--%>

<%@page import="model.DAO.VendedorDAO"%>
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Drop Culture - Excluir Vendedor</title>
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&display=swap" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="../../css/crud.css" rel="stylesheet">
    </head>
    <body>
        <main class="container-fluid crud-container px-0">
        <div class="crud-heading"><span class="crud-label">DROP CULTURE / VENDEDORES</span><h1>Resultado da exclusão.</h1></div>
        <div class="card crud-panel"><div class="card-body">
        <%
            request.setCharacterEncoding("UTF-8");

            int id = Integer.parseInt(request.getParameter("id"));

            VendedorDAO vendDAO = new VendedorDAO();

            if (vendDAO.excluir(id) == true) {
                out.println("<div class=\"alert alert-success\" role=\"alert\">Vendedor Excluído com sucesso!</div>");
            } else {
                out.println("<div class=\"alert alert-warning\" role=\"alert\">Vendedor Não excluído!!!</div>");
            }
        %>
        <br><br>
        <a class="btn btn-outline-secondary mt-3" href="excluir.html">Voltar</a>
        </div></div>
        </main>
    </body>
</html>
