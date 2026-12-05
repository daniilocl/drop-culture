<%-- 
    Document   : cat_alt
    Created on : 1 de dez. de 2026
    Author     : Gustavo Silva
--%>

<%@page import="java.util.Date"%>
<%@page import="model.Categoria"%>
<%@page import="model.DAO.CategoriaDAO"%>
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Drop Culture - Resultado da alteração</title>
    <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="../../css/crud.css" rel="stylesheet">
</head>
<body>
    <main class="container-fluid crud-container px-0">
        <div class="crud-heading">
            <span class="crud-label">DROP CULTURE / CATEGORIAS</span>
            <h1>Resultado da alteração.</h1>
            <p>Confira o resultado da operação.</p>
        </div>
        <div class="card crud-panel">
            <div class="card-body">
<%
            request.setCharacterEncoding("UTF-8");

            String ordemParam = request.getParameter("ordem_exib");
            int ordemExib = 0;
            if (ordemParam != null && !ordemParam.trim().isEmpty()) {
                ordemExib = Integer.parseInt(ordemParam.trim());
            }

            boolean ativa = request.getParameter("ativa") != null;
            Date agora = new Date();

            Categoria cat = new Categoria(
                    Integer.parseInt(request.getParameter("id")),
                    request.getParameter("nome"),
                    request.getParameter("slug"),
                    request.getParameter("descricao"),
                    request.getParameter("publ_alvo"),
                    request.getParameter("estilo"),
                    request.getParameter("img_url"),
                    ativa,
                    ordemExib,
                    agora,
                    agora
            );

            CategoriaDAO catDAO = new CategoriaDAO();

            if (catDAO.alterar(cat) == true) { %><div class="alert alert-success" role="alert">Categoria alterada com sucesso!</div><dl class="row mb-0"><dt class="col-sm-4">Identificador</dt><dd class="col-sm-8 text-break"><%= cat.getId() %></dd><dt class="col-sm-4">Nome</dt><dd class="col-sm-8 text-break"><%= (cat.getNome() == null ? "" : cat.getNome()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></dd><dt class="col-sm-4">Slug</dt><dd class="col-sm-8 text-break"><%= (cat.getSlug() == null ? "" : cat.getSlug()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></dd><dt class="col-sm-4">Descrição</dt><dd class="col-sm-8 text-break"><%= (cat.getDesc() == null ? "" : cat.getDesc()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></dd><dt class="col-sm-4">Público-alvo</dt><dd class="col-sm-8 text-break"><%= (cat.getPubl_alvo() == null ? "" : cat.getPubl_alvo()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></dd><dt class="col-sm-4">Estilo</dt><dd class="col-sm-8 text-break"><%= (cat.getEstilo() == null ? "" : cat.getEstilo()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></dd><dt class="col-sm-4">URL da imagem</dt><dd class="col-sm-8 text-break"><%= (cat.getImg_url() == null ? "" : cat.getImg_url()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></dd><dt class="col-sm-4">Ativa</dt><dd class="col-sm-8 text-break"><%= cat.isAtiva() ? "Sim" : "Não" %></dd><dt class="col-sm-4">Ordem de exibição</dt><dd class="col-sm-8 text-break"><%= cat.getOrdem_exib() %></dd></dl><% } else { %><div class="alert alert-danger" role="alert">Categoria não alterada.</div><% } %><div class="crud-actions d-flex flex-wrap gap-3"><a class="btn btn-outline-secondary" href="alterar.html">Voltar</a></div>
            </div>
        </div>
    </main>
</body>
</html>
