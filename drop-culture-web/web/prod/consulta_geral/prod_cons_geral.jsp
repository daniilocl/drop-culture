<%@page import="java.util.List"%>
<%@page import="model.Produto"%>
<%@page import="model.DAO.ProdutoDAO"%>
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Drop Culture - Consulta Geral</title>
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
            <h1>Produtos cadastrados.</h1>
        </div>
        <div class="card crud-panel"><div class="card-body">

        <%
            ProdutoDAO prodDAO = new ProdutoDAO();
            List<Produto> lstProd = prodDAO.consultarGeral();

            if (lstProd != null && lstProd.size() > 0) {
        %>

        <div class="table-responsive"><table class="table table-striped table-hover align-middle">
<thead>
            <tr>
                <th>ID</th>
                <th>Categoria</th>
                <th>SKU</th>
                <th>Nome</th>
                <th>Marca</th>
                <th>Modelo</th>
                <th>Tamanho BR</th>
                <th>Cor</th>
                <th>Descri&#231;&#227;o</th>
                <th>Pre&#231;o</th>
                <th>Estoque</th>
                <th>Imagem URL</th>
                <th>Ativo</th>
                <th>Criado em</th>
                <th>Atualizado em</th>
            </tr></thead><tbody>

            <%
                for (int i = 0; i < lstProd.size(); i++) {
                    Produto prod = lstProd.get(i);
            %>

            <tr>
                <td><%= prod.getId_produto()%></td>
                <td><%= prod.getId_categoria()%></td>
                <td><%= (prod.getSku() == null ? "" : prod.getSku()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td>
                <td><%= (prod.getNome() == null ? "" : prod.getNome()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td>
                <td><%= (prod.getMarca() == null ? "" : prod.getMarca()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td>
                <td><%= (prod.getModelo() == null ? "" : prod.getModelo()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td>
                <td><%= (prod.getTamanho_br() == null ? "" : prod.getTamanho_br()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td>
                <td><%= (prod.getCor() == null ? "" : prod.getCor()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td>
                <td><%= (prod.getDescricao() == null ? "" : prod.getDescricao()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td>
                <td>R$ <%= prod.getPreco()%></td>
                <td><%= prod.getEstoque()%></td>
                <td><%= (prod.getImagem_url() == null ? "" : prod.getImagem_url()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td>
                <td><%= prod.isAtivo()%></td>
                <td><%= prod.getCriado_em()%></td>
                <td><%= prod.getAtualizado_em()%></td>
            </tr>

            <%
                }
            %>

        </tbody></table></div>

        <p>Total de produtos: <%= lstProd.size()%></p>

        <%
            } else {
                out.println("<div class=\"alert alert-success\" role=\"alert\">Nenhum produto encontrado ou erro na consulta!</div>");
            }
        %>

        <br><br>
        <a class="btn btn-outline-secondary mt-3" href="../cadastrar/cadastrar.html">Cadastrar produto</a>

    </div></div>
        </main>
    </body>
</html>
