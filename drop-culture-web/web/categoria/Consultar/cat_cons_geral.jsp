<%-- 
    Document   : cat_cons_geral
    Created on : 30 de nov. de 2026
    Author     : Gustavo Silva
--%>

<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
<%@page import="model.Categoria"%>
<%@page import="model.DAO.CategoriaDAO"%>
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Drop Culture - Categorias cadastradas</title>
    <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="../../css/crud.css" rel="stylesheet">
</head>
<body>
    <main class="container-fluid crud-container px-0">
        <div class="crud-heading">
            <span class="crud-label">DROP CULTURE / CATEGORIAS</span>
            <h1>Categorias cadastradas.</h1>
            <p>Lista de registros do banco de dados.</p>
        </div>
        <div class="card crud-panel">
            <div class="card-body">
<%
            request.setCharacterEncoding("UTF-8");

            CategoriaDAO catDAO = new CategoriaDAO();
            List<Categoria> lstCat = catDAO.consultarGeral();

            if (lstCat == null) { %><div class="alert alert-warning" role="alert">Não foi possível consultar as categorias.</div><% } else if (lstCat.size() == 0) { %><div class="alert alert-info" role="alert">Nenhuma categoria cadastrada.</div><% } else { %><div class="table-responsive"><table class="table table-striped table-hover align-middle"><thead><tr><th scope="col">ID</th><th scope="col">Nome</th><th scope="col">Slug</th><th scope="col">Descrição</th><th scope="col">Público-alvo</th><th scope="col">Estilo</th><th scope="col">URL da imagem</th><th scope="col">Ativa</th><th scope="col">Ordem</th></tr></thead><tbody><% for (int i = 0; i < lstCat.size(); i++) { Categoria cat = lstCat.get(i); %><tr><td class="text-break"><%= cat.getId() %></td><td class="text-break"><%= (cat.getNome() == null ? "" : cat.getNome()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td><td class="text-break"><%= (cat.getSlug() == null ? "" : cat.getSlug()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td><td class="text-break"><%= (cat.getDesc() == null ? "" : cat.getDesc()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td><td class="text-break"><%= (cat.getPubl_alvo() == null ? "" : cat.getPubl_alvo()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td><td class="text-break"><%= (cat.getEstilo() == null ? "" : cat.getEstilo()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td><td class="text-break"><%= (cat.getImg_url() == null ? "" : cat.getImg_url()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td><td class="text-break"><%= cat.isAtiva() ? "Sim" : "Não" %></td><td class="text-break"><%= cat.getOrdem_exib() %></td></tr><% } %></tbody></table></div><p class="mt-3 mb-0">Total de registros: <%= lstCat.size() %></p><% } %><div class="crud-actions d-flex flex-wrap gap-3"><a class="btn btn-outline-secondary" href="consultar_geral.html">Voltar</a>
<a class="btn btn-outline-secondary" href="../Cadastrar/cadastrar.html">Nova categoria</a></div>
            </div>
        </div>
    </main>
</body>
</html>
