<%-- 
    Document   : cat_ex
    Created on : 30 de nov. de 2026
    Author     : Gustavo Silva
--%>

<%@page import="model.DAO.CategoriaDAO"%>
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Drop Culture - Resultado da exclusão</title>
    <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="../../css/crud.css" rel="stylesheet">
</head>
<body>
    <main class="container-fluid crud-container px-0">
        <div class="crud-heading">
            <span class="crud-label">DROP CULTURE / CATEGORIAS</span>
            <h1>Resultado da exclusão.</h1>
            <p>Confira o resultado da operação.</p>
        </div>
        <div class="card crud-panel">
            <div class="card-body">
<%
            request.setCharacterEncoding("UTF-8");

            int id = Integer.parseInt(request.getParameter("id"));

            CategoriaDAO catDAO = new CategoriaDAO();

            if (catDAO.excluir(id) == true) { %><div class="alert alert-success" role="alert">Categoria excluída com sucesso!</div><% } else { %><div class="alert alert-danger" role="alert">Categoria não excluída.</div><% } %><div class="crud-actions d-flex flex-wrap gap-3"><a class="btn btn-outline-secondary" href="excluir.html">Voltar</a></div>
            </div>
        </div>
    </main>
</body>
</html>
