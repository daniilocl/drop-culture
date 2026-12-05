<%@page import="model.Produto"%>
<%@page import="model.DAO.ProdutoDAO"%>
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Drop Culture - Consultar Produto</title>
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
            <h1>Resultado da consulta.</h1>
        </div>
        <div class="card crud-panel"><div class="card-body">

        <%
            int id = Integer.parseInt(request.getParameter("id_produto"));

            ProdutoDAO prodDAO = new ProdutoDAO();
            Produto prod = prodDAO.consultarId(id);

            if (prod != null) {
                out.println("<div class=\"alert alert-success\" role=\"alert\">Produto encontrado!!!</div>");
                out.println("<br><b>ID:</b> " + prod.getId_produto());
                out.println("<br><b>Categoria:</b> " + prod.getId_categoria());
                out.println("<br><b>SKU:</b> " + (prod.getSku() == null ? "" : prod.getSku()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;"));
                out.println("<br><b>Nome:</b> " + (prod.getNome() == null ? "" : prod.getNome()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;"));
                out.println("<br><b>Marca:</b> " + (prod.getMarca() == null ? "" : prod.getMarca()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;"));
                out.println("<br><b>Modelo:</b> " + (prod.getModelo() == null ? "" : prod.getModelo()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;"));
                out.println("<br><b>Tamanho BR:</b> " + (prod.getTamanho_br() == null ? "" : prod.getTamanho_br()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;"));
                out.println("<br><b>Cor:</b> " + (prod.getCor() == null ? "" : prod.getCor()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;"));
                out.println("<br><b>Descri&#231;&#227;o:</b> " + (prod.getDescricao() == null ? "" : prod.getDescricao()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;"));
                out.println("<br><b>Pre&#231;o:</b> R$ " + prod.getPreco());
                out.println("<br><b>Estoque:</b> " + prod.getEstoque());
                out.println("<br><b>Imagem URL:</b> " + (prod.getImagem_url() == null ? "" : prod.getImagem_url()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;"));
                out.println("<br><b>Ativo:</b> " + prod.isAtivo());
                out.println("<br><b>Criado em:</b> " + prod.getCriado_em());
                out.println("<br><b>Atualizado em:</b> " + prod.getAtualizado_em());
            } else {
                out.println("<div class=\"alert alert-warning\" role=\"alert\">Produto n&#227;o encontrado!</div>");
            }
        %>

        <br><br>
        <a class="btn btn-outline-secondary mt-3" href="consultar.html">Voltar</a>
    </div></div>
        </main>
    </body>
</html>
