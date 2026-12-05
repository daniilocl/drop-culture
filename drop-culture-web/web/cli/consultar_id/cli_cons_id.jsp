<%-- 
    Document   : consulta_geral
    Created on : 30 de nov. de 2026, 23:20:17
    Author     : natha
--%>

<%-- 
    Document   : cli_cons_geral
--%>

<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="model.Cliente"%>
<%@page import="model.DAO.ClienteDAO"%>



<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Drop Culture - Resultado da consulta</title>
    <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="../../css/crud.css" rel="stylesheet">
</head>
<body>
    <main class="container-fluid crud-container px-0">
        <div class="crud-heading">
            <span class="crud-label">DROP CULTURE / CLIENTES</span>
            <h1>Resultado da consulta.</h1>
            <p>Confira o resultado da busca.</p>
        </div>
        <div class="card crud-panel">
            <div class="card-body">
<%
    request.setCharacterEncoding("UTF-8");
    try {
        ClienteDAO cliDAO = new ClienteDAO();
        Cliente cli = cliDAO.consultarId(Integer.parseInt(request.getParameter("id_cliente")));
        if (cli == null || cli.getId() == 0) {
%>
<div class="alert alert-warning" role="alert">Cliente não encontrado.</div>
<%      } else { %>
<div class="alert alert-success" role="alert">Cliente localizado.</div>
<dl class="row g-3 mb-0"><div class="col-12 col-md-6"><dt class="form-label">Identificador</dt><dd class="mb-0 text-break"><%= cli.getId() %></dd></div><div class="col-12 col-md-6"><dt class="form-label">Nome</dt><dd class="mb-0 text-break"><%= (cli.getNome() == null ? "" : cli.getNome()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></dd></div><div class="col-12 col-md-6"><dt class="form-label">Sobrenome</dt><dd class="mb-0 text-break"><%= (cli.getSobrenome() == null ? "" : cli.getSobrenome()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></dd></div><div class="col-12 col-md-6"><dt class="form-label">E-mail</dt><dd class="mb-0 text-break"><%= (cli.getEmail() == null ? "" : cli.getEmail()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></dd></div><div class="col-12 col-md-6"><dt class="form-label">Telefone</dt><dd class="mb-0 text-break"><%= (cli.getTelefone() == null ? "" : cli.getTelefone()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></dd></div><div class="col-12 col-md-6"><dt class="form-label">CPF</dt><dd class="mb-0 text-break"><%= (cli.getCpf() == null ? "" : cli.getCpf()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></dd></div><div class="col-12 col-md-6"><dt class="form-label">CEP</dt><dd class="mb-0 text-break"><%= (cli.getCep() == null ? "" : cli.getCep()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></dd></div><div class="col-12 col-md-6"><dt class="form-label">Logradouro</dt><dd class="mb-0 text-break"><%= (cli.getLogradouro() == null ? "" : cli.getLogradouro()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></dd></div><div class="col-12 col-md-6"><dt class="form-label">Número</dt><dd class="mb-0 text-break"><%= (cli.getNumero() == null ? "" : cli.getNumero()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></dd></div><div class="col-12 col-md-6"><dt class="form-label">Complemento</dt><dd class="mb-0 text-break"><%= (cli.getComplemento() == null ? "" : cli.getComplemento()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></dd></div><div class="col-12 col-md-6"><dt class="form-label">Bairro</dt><dd class="mb-0 text-break"><%= (cli.getBairro() == null ? "" : cli.getBairro()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></dd></div><div class="col-12 col-md-6"><dt class="form-label">Cidade</dt><dd class="mb-0 text-break"><%= (cli.getCidade() == null ? "" : cli.getCidade()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></dd></div><div class="col-12 col-md-6"><dt class="form-label">UF</dt><dd class="mb-0 text-break"><%= (cli.getUf() == null ? "" : cli.getUf()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></dd></div><div class="col-12 col-md-6"><dt class="form-label">Status</dt><dd class="mb-0 text-break"><%= cli.isAtivo() ? "Ativo" : "Inativo" %></dd></div></dl>
<%      }
    } catch (Exception ex) {
        System.out.println("Erro: " + ex);
%>
<div class="alert alert-danger" role="alert">Não foi possível consultar o cliente. Confira os dados informados.</div>
<%  } %>
<div class="crud-actions d-flex flex-wrap gap-3"><a class="btn btn-outline-secondary" href="index.html">Voltar</a></div>
            </div>
        </div>
    </main>
</body>
</html>
