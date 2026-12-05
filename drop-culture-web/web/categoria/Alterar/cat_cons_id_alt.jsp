<%-- 
    Document   : cat_cons_id_alt
    Created on : 30 de nov. de 2026
    Author     : Gustavo Silva
--%>

<%@page import="model.Categoria"%>
<%@page import="model.DAO.CategoriaDAO"%>
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Drop Culture - Alterar categoria</title>
    <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="../../css/crud.css" rel="stylesheet">
</head>
<body>
    <main class="container-fluid crud-container px-0">
        <div class="crud-heading">
            <span class="crud-label">DROP CULTURE / CATEGORIAS</span>
            <h1>Alterar categoria.</h1>
            <p>Confira os dados da categoria.</p>
        </div>
        <div class="card crud-panel">
            <div class="card-body">
<%
            request.setCharacterEncoding("UTF-8");

            int id = Integer.parseInt(request.getParameter("id"));

            CategoriaDAO catDAO = new CategoriaDAO();
            Categoria cat = catDAO.consultarId(id);

            if (cat == null || cat.getId() == 0) { %><div class="alert alert-warning" role="alert">Categoria não encontrada.</div><% } else { %><div class="alert alert-success" role="alert">Categoria localizada.</div><form method="post" action="cat_alt.jsp"><div class="row g-4">
<div class="col-12 col-md-6"><label class="form-label" for="id">Identificador</label><input class="form-control" id="id" name="id" type="number" value="<%= cat.getId() %>" readonly></div>
<div class="col-12 col-md-6"><label class="form-label" for="nome">Nome</label><input class="form-control" id="nome" name="nome" type="text" value="<%= (cat.getNome() == null ? "" : cat.getNome()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %>" required></div>
<div class="col-12 col-md-6"><label class="form-label" for="slug">Slug</label><input class="form-control" id="slug" name="slug" type="text" value="<%= (cat.getSlug() == null ? "" : cat.getSlug()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %>" required></div>
<div class="col-12 col-md-6"><label class="form-label" for="descricao">Descrição</label><input class="form-control" id="descricao" name="descricao" type="text" value="<%= (cat.getDesc() == null ? "" : cat.getDesc()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %>" ></div>
<div class="col-12 col-md-6"><label class="form-label" for="publ_alvo">Público-alvo</label><input class="form-control" id="publ_alvo" name="publ_alvo" type="text" value="<%= (cat.getPubl_alvo() == null ? "" : cat.getPubl_alvo()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %>" ></div>
<div class="col-12 col-md-6"><label class="form-label" for="estilo">Estilo</label><input class="form-control" id="estilo" name="estilo" type="text" value="<%= (cat.getEstilo() == null ? "" : cat.getEstilo()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %>" ></div>
<div class="col-12 col-md-6"><label class="form-label" for="img_url">URL da imagem</label><input class="form-control" id="img_url" name="img_url" type="text" value="<%= (cat.getImg_url() == null ? "" : cat.getImg_url()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %>" ></div>
<div class="col-12 col-md-6"><label class="form-label" for="ordem_exib">Ordem de exibição</label><input class="form-control" id="ordem_exib" name="ordem_exib" type="number" value="<%= cat.getOrdem_exib() %>" ></div>
<div class="col-12"><div class="form-check form-switch"><input type="checkbox" class="form-check-input" id="ativa" name="ativa" value="true" <%= cat.isAtiva() ? "checked" : "" %>><label class="form-check-label" for="ativa">Categoria ativa</label></div></div></div><div class="crud-actions d-flex flex-wrap gap-3"><button type="submit" class="btn btn-primary">Salvar alterações</button>
<button type="reset" class="btn btn-outline-secondary">Restaurar campos</button></div></form><% } %><div class="crud-actions d-flex flex-wrap gap-3"><a class="btn btn-outline-secondary" href="alterar.html">Voltar</a></div>
            </div>
        </div>
    </main>
</body>
</html>
