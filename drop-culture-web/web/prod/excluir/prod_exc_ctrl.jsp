<%@page import="model.DAO.ProdutoDAO"%>
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta charset="UTF-8">
        <title>Drop Culture - Excluir</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&display=swap" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
        <link rel="stylesheet" href="../../css/crud.css">
    </head>
    <body>
        <main class="container-fluid crud-container px-0">
        <div class="crud-heading">
            <span class="crud-label">DROP CULTURE / PRODUTOS</span>
            <h1>Resultado da exclus&#227;o.</h1>
        </div>
        <div class="card crud-panel"><div class="card-body">
        <%
            try {
                if ("POST".equals(request.getMethod())) {
                    int id = Integer.parseInt(request.getParameter("id_produto"));
                    ProdutoDAO prodDAO = new ProdutoDAO();
                    if (prodDAO.excluir(id) == true) {
                        out.println("<div class=\"alert alert-success\" role=\"alert\">Produto exclu&#237;do com sucesso!!!</div>");
                    } else {
                        out.println("<div class=\"alert alert-danger\" role=\"alert\">Produto N&#195;O exclu&#237;do!</div>");
                        out.println("<p>Verifique se o produto existe ou se est&#225; vinculado a algum pedido.</p>");
                    }
                } else {
                    out.println("<div class=\"alert alert-danger\" role=\"alert\">Opera&#231;&#227;o inv&#225;lida!</div>");
                }
            } catch (Exception ex) {
                out.println("<div class=\"alert alert-danger\" role=\"alert\">Erro na exclus&#227;o do produto!</div>");
                System.out.println("Erro: " + ex);
            }
        %>
        <p><a class="btn btn-outline-secondary mt-3" href="../consulta_geral/prod_cons_geral.jsp">Consultar produtos</a></p>
        <p><a class="btn btn-outline-secondary mt-3" href="excluir.html">Voltar</a></p>
    </div></div>
        </main>
    </body>
</html>
