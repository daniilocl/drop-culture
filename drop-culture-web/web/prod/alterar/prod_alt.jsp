<%@page import="model.Produto"%>
<%@page import="model.DAO.ProdutoDAO"%>
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Drop Culture - Alterar Produto</title>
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
            <h1>Alterar produto.</h1>
        </div>
        <div class="card crud-panel"><div class="card-body">

        <%
            try {
                int id = Integer.parseInt(request.getParameter("id_produto"));

                ProdutoDAO prodDAO = new ProdutoDAO();
                Produto prod = prodDAO.consultarId(id);

                if (prod != null) {
        %>

        <form method="post" action="prod_alt_ctrl.jsp">
<div class="row g-4">

            <div class="col-12 col-md-6"><label for="id_produto" class="form-label">ID do produto</label>
<input class="form-control" id="id_produto" type="number" name="id_produto"
                       value="<%= prod.getId_produto()%>" readonly></div>

            <div class="col-12 col-md-6"><label for="id_categoria" class="form-label">Categoria</label>
<input class="form-control" id="id_categoria" type="number" name="id_categoria"
                       value="<%= prod.getId_categoria()%>" min="1" required></div>

            <div class="col-12 col-md-6"><label for="sku" class="form-label">SKU</label>
<input class="form-control" id="sku" type="text" name="sku"
                       value="<%= (prod.getSku() == null ? "" : prod.getSku()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %>" maxlength="40" required></div>

            <div class="col-12"><label for="nome" class="form-label">Nome</label>
<input class="form-control" id="nome" type="text" name="nome"
                       value="<%= (prod.getNome() == null ? "" : prod.getNome()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %>" maxlength="150" required></div>

            <div class="col-12 col-md-6"><label for="marca" class="form-label">Marca</label>
<input class="form-control" id="marca" type="text" name="marca"
                       value="<%= (prod.getMarca() == null ? "" : prod.getMarca()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %>" maxlength="100" required></div>

            <div class="col-12 col-md-6"><label for="modelo" class="form-label">Modelo</label>
<input class="form-control" id="modelo" type="text" name="modelo"
                       value="<%= (prod.getModelo() == null ? "" : prod.getModelo()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %>" maxlength="100" required></div>

            <div class="col-12 col-md-6"><label for="tamanho_br" class="form-label">Tamanho BR</label>
<input class="form-control" id="tamanho_br" type="text" name="tamanho_br"
                       value="<%= (prod.getTamanho_br() == null ? "" : prod.getTamanho_br()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %>" maxlength="10" required></div>

            <div class="col-12 col-md-6"><label for="cor" class="form-label">Cor</label>
<input class="form-control" id="cor" type="text" name="cor"
                       value="<%= (prod.getCor() == null ? "" : prod.getCor()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %>"
                       maxlength="60"></div>

            <div class="col-12"><label for="descricao" class="form-label">Descri&#231;&#227;o</label>
<textarea class="form-control" id="descricao" name="descricao"><%= (prod.getDescricao() == null ? "" : prod.getDescricao()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></textarea></div>

            <div class="col-12 col-md-6"><label for="preco" class="form-label">Pre&#231;o</label>
<input class="form-control" id="preco" type="number" name="preco"
                       value="<%= prod.getPreco()%>" step="0.01"
                       min="0" max="99999999.99" required></div>

            <div class="col-12 col-md-6"><label for="estoque" class="form-label">Estoque</label>
<input class="form-control" id="estoque" type="number" name="estoque"
                       value="<%= prod.getEstoque()%>" min="0" required></div>

            <div class="col-12"><label for="imagem_url" class="form-label">Imagem URL</label>
<input class="form-control" id="imagem_url" type="text" name="imagem_url"
                       value="<%= (prod.getImagem_url() == null ? "" : prod.getImagem_url()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %>"
                       maxlength="255"></div>

            <div class="col-12"><div class="form-check form-switch"><input class="form-check-input" id="ativo" type="checkbox" name="ativo"
                       <%= prod.isAtivo() ? "checked" : ""%>>
<label for="ativo" class="form-check-label">Ativo</label></div></div>

            <div class="col-12 crud-actions d-flex flex-wrap gap-3"><input type="submit" class="btn btn-primary" value="Alterar">
                <input type="reset" class="btn btn-outline-secondary" value="Restaurar">
            </div>

        
</div>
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
        <a class="btn btn-outline-secondary mt-3" href="alterar.html">Voltar</a>

    </div></div>
        </main>
    </body>
</html>
