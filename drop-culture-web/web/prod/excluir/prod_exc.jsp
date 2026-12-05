<%@page import="model.Produto"%>
<%@page import="model.DAO.ProdutoDAO"%>
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Drop Culture - Excluir Produto</title>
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
            <h1>Confirmar exclus&#227;o.</h1>
        </div>
        <div class="card crud-panel"><div class="card-body">

        <%
            try {
                int id = Integer.parseInt(request.getParameter("id_produto"));

                ProdutoDAO prodDAO = new ProdutoDAO();
                Produto prod = prodDAO.consultarId(id);

                if (prod != null) {
        %>

        <p><b>Produto encontrado!</b></p>

        <p>ID: <%= prod.getId_produto()%></p>
        <p>SKU: <%= (prod.getSku() == null ? "" : prod.getSku()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></p>
        <p>Nome: <%= (prod.getNome() == null ? "" : prod.getNome()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></p>
        <p>Marca: <%= (prod.getMarca() == null ? "" : prod.getMarca()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></p>
        <p>Modelo: <%= (prod.getModelo() == null ? "" : prod.getModelo()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></p>
        <p>Tamanho BR: <%= (prod.getTamanho_br() == null ? "" : prod.getTamanho_br()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></p>
        <p>Pre&#231;o: R$ <%= prod.getPreco()%></p>
        <p>Estoque: <%= prod.getEstoque()%></p>

        <div class="alert alert-warning" role="alert">Tem certeza que deseja excluir este produto?</div>

        <form method="post" action="prod_exc_ctrl.jsp">

            <input type="hidden" name="id_produto"
                   value="<%= prod.getId_produto()%>">

            <input type="submit" class="btn btn-danger" value="Confirmar exclus&#227;o">

        </form>

        <%
                } else {
                    out.println("<div class=\"alert alert-warning\" role=\"alert\">Produto n&#227;o encontrado!</div>");
                }

            } catch (Exception ex) {
                out.println("<div class=\"alert alert-danger\" role=\"alert\">Erro ao buscar o produto!</div>");
                System.out.println("Erro: " + ex);
            }
        %>

        <br><br>
        <a class="btn btn-outline-secondary mt-3" href="excluir.html">Voltar</a>

    </div></div>
        </main>
    </body>
</html>
