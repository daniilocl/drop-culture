<%-- 
    Document   : cli_cons_id_alt
    Created on : 30 de nov. de 2026, 23:27:02
    Author     : natha
--%>

<%@page import="model.Cliente"%>
<%@page import="model.DAO.ClienteDAO"%>
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Drop Culture - Alterar cliente</title>
    <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="../../css/crud.css" rel="stylesheet">
</head>
<body>
    <main class="container-fluid crud-container px-0">
        <div class="crud-heading">
            <span class="crud-label">DROP CULTURE / CLIENTES</span>
            <h1>Alterar cliente.</h1>
            <p>Confira o resultado da busca.</p>
        </div>
        <div class="card crud-panel">
            <div class="card-body">
<%
    request.setCharacterEncoding("UTF-8");
    try {
        ClienteDAO cliDAO = new ClienteDAO();
        Cliente cli = cliDAO.consultarId(Integer.parseInt(request.getParameter("id")));
        if (cli == null || cli.getId() == 0) {
%>
<div class="alert alert-warning" role="alert">Cliente não encontrado.</div>
<%      } else { %>
<div class="alert alert-success" role="alert">Cliente localizado.</div>
<form method="post" action="cli_alt.jsp">
<div class="row g-4">
<div class="col-12 col-md-6"><label class="form-label" for="id">Identificador</label><input class="form-control" id="id" name="id" type="number" value="<%= cli.getId() %>" readonly></div>
<div class="col-12 col-md-6"><label class="form-label" for="nome">Nome</label><input class="form-control" id="nome" name="nome" type="text" value="<%= (cli.getNome() == null ? "" : cli.getNome()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %>" ></div>
<div class="col-12 col-md-6"><label class="form-label" for="sobrenome">Sobrenome</label><input class="form-control" id="sobrenome" name="sobrenome" type="text" value="<%= (cli.getSobrenome() == null ? "" : cli.getSobrenome()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %>" ></div>
<div class="col-12 col-md-6"><label class="form-label" for="email">E-mail</label><input class="form-control" id="email" name="email" type="text" value="<%= (cli.getEmail() == null ? "" : cli.getEmail()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %>" ></div>
<div class="col-12 col-md-6"><label class="form-label" for="telefone">Telefone</label><input class="form-control" id="telefone" name="telefone" type="text" value="<%= (cli.getTelefone() == null ? "" : cli.getTelefone()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %>" ></div>
<div class="col-12 col-md-6"><label class="form-label" for="cpf">CPF</label><input class="form-control" id="cpf" name="cpf" type="text" value="<%= (cli.getCpf() == null ? "" : cli.getCpf()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %>" ></div>
<div class="col-12 col-md-6"><label class="form-label" for="cep">CEP</label><input class="form-control" id="cep" name="cep" type="text" value="<%= (cli.getCep() == null ? "" : cli.getCep()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %>" ></div>
<div class="col-12 col-md-6"><label class="form-label" for="logradouro">Logradouro</label><input class="form-control" id="logradouro" name="logradouro" type="text" value="<%= (cli.getLogradouro() == null ? "" : cli.getLogradouro()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %>" ></div>
<div class="col-12 col-md-6"><label class="form-label" for="numero">Número</label><input class="form-control" id="numero" name="numero" type="text" value="<%= (cli.getNumero() == null ? "" : cli.getNumero()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %>" ></div>
<div class="col-12 col-md-6"><label class="form-label" for="complemento">Complemento</label><input class="form-control" id="complemento" name="complemento" type="text" value="<%= (cli.getComplemento() == null ? "" : cli.getComplemento()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %>" ></div>
<div class="col-12 col-md-6"><label class="form-label" for="bairro">Bairro</label><input class="form-control" id="bairro" name="bairro" type="text" value="<%= (cli.getBairro() == null ? "" : cli.getBairro()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %>" ></div>
<div class="col-12 col-md-6"><label class="form-label" for="cidade">Cidade</label><input class="form-control" id="cidade" name="cidade" type="text" value="<%= (cli.getCidade() == null ? "" : cli.getCidade()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %>" ></div>
<div class="col-12 col-md-6"><label class="form-label" for="uf">UF</label><input class="form-control" id="uf" name="uf" type="text" value="<%= (cli.getUf() == null ? "" : cli.getUf()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %>" ></div>
<div class="col-12"><div class="form-check form-switch"><input type="checkbox" class="form-check-input" name="ativo" id="ativo" <%= cli.isAtivo() ? "checked" : "" %>><label class="form-check-label" for="ativo">Cliente ativo</label></div></div>
</div>
<div class="crud-actions d-flex flex-wrap gap-3"><button class="btn btn-primary" type="submit">Salvar alterações</button>
<button class="btn btn-outline-secondary" type="reset">Restaurar campos</button></div>
</form>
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
