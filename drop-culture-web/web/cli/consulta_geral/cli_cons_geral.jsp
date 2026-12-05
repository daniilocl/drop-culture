<%-- 
    Document   : consulta_geral
    Created on : 30 de nov. de 2026, 22:35:26
    Author     : natha
--%>

<%-- 
    Document   : cli_cons_geral
--%>

<%@page import="model.Cliente"%>
<%@page import="model.DAO.ClienteDAO"%>
<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>

<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Drop Culture - Listar clientes</title>
    <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="../../css/crud.css" rel="stylesheet">
</head>
<body>
    <main class="container-fluid crud-container px-0">
        <div class="crud-heading">
            <span class="crud-label">DROP CULTURE / CLIENTES</span>
            <h1>Listar clientes.</h1>
            <p>Consulte os clientes cadastrados.</p>
        </div>
        <div class="card crud-panel">
            <div class="card-body">
<%
    ClienteDAO cliDAO = new ClienteDAO();
    List<Cliente> lstCli = cliDAO.consultarGeral();
    if (lstCli != null && lstCli.size() > 0) {
%>
<div class="table-responsive"><table class="table table-striped table-hover align-middle"><thead><tr><th scope="col">ID</th><th scope="col">Nome</th><th scope="col">Sobrenome</th><th scope="col">E-mail</th><th scope="col">Telefone</th><th scope="col">CPF</th><th scope="col">CEP</th><th scope="col">Logradouro</th><th scope="col">Número</th><th scope="col">Complemento</th><th scope="col">Bairro</th><th scope="col">Cidade</th><th scope="col">UF</th><th scope="col">Status</th></tr></thead><tbody>
<% for (int i = 0; i < lstCli.size(); i++) { Cliente cli = lstCli.get(i); %>
<tr><td><%= cli.getId() %></td><td><%= (cli.getNome() == null ? "" : cli.getNome()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td><td><%= (cli.getSobrenome() == null ? "" : cli.getSobrenome()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td><td><%= (cli.getEmail() == null ? "" : cli.getEmail()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td><td><%= (cli.getTelefone() == null ? "" : cli.getTelefone()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td><td><%= (cli.getCpf() == null ? "" : cli.getCpf()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td><td><%= (cli.getCep() == null ? "" : cli.getCep()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td><td><%= (cli.getLogradouro() == null ? "" : cli.getLogradouro()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td><td><%= (cli.getNumero() == null ? "" : cli.getNumero()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td><td><%= (cli.getComplemento() == null ? "" : cli.getComplemento()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td><td><%= (cli.getBairro() == null ? "" : cli.getBairro()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td><td><%= (cli.getCidade() == null ? "" : cli.getCidade()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td><td><%= (cli.getUf() == null ? "" : cli.getUf()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td><td><%= cli.isAtivo() ? "Ativo" : "Inativo" %></td></tr>
<% } %>
</tbody></table></div>
<p class="mt-3">Total de clientes: <%= lstCli.size() %></p>
<% } else { %><div class="alert alert-warning" role="alert">Nenhum cliente encontrado ou erro na consulta.</div><% } %><div class="crud-actions d-flex flex-wrap gap-3"><a class="btn btn-outline-secondary" href="../cadastrar/index.html">Cadastrar cliente</a></div>
            </div>
        </div>
    </main>
</body>
</html>
