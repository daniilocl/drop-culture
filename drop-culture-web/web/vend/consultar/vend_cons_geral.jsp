<%-- 
    Document   : vend_cons_geral
    Created on : 3 de dez. de 2026
    Author     : Gabriel / Gustavo Silva
--%>

<%@page import="java.util.List"%>
<%@page import="model.Vendedor"%>
<%@page import="model.DAO.VendedorDAO"%>
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Drop Culture - Consulta Geral de Vendedores</title>
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&display=swap" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="../../css/crud.css" rel="stylesheet">
    </head>
    <body>
        <main class="container-fluid crud-container px-0">
        <div class="crud-heading"><span class="crud-label">DROP CULTURE / VENDEDORES</span><h1>Listar vendedores.</h1></div>
        <div class="card crud-panel"><div class="card-body">
        <%
            request.setCharacterEncoding("UTF-8");

            VendedorDAO vendDAO = new VendedorDAO();
            List<Vendedor> lstVend = vendDAO.consultarGeral();

            if (lstVend != null && lstVend.size() > 0) {
        %>
        <div class="table-responsive"><table class="table table-striped table-hover align-middle">
        <thead><tr><th>ID</th><th>Nome</th><th>Sobrenome</th><th>E-mail</th><th>Telefone</th><th>Matrícula</th><th>Cargo</th><th>Admissão</th><th>Turno</th><th>Ativo</th><th>Observações</th></tr></thead><tbody>
        <% for (int i = 0; i < lstVend.size(); i++) { Vendedor vend = lstVend.get(i); %>
        <tr><td><%= vend.getId_vendedor() %></td><td><%= vend.getNome() == null ? "" : String.valueOf(vend.getNome()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td><td><%= vend.getSobrenome() == null ? "" : String.valueOf(vend.getSobrenome()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td><td><%= vend.getEmail() == null ? "" : String.valueOf(vend.getEmail()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td><td><%= vend.getTelefone() == null ? "" : String.valueOf(vend.getTelefone()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td><td><%= vend.getMatricula() == null ? "" : String.valueOf(vend.getMatricula()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td><td><%= vend.getCargo() == null ? "" : String.valueOf(vend.getCargo()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td><td><%= vend.getData_admissao() %></td><td><%= vend.getTurno() == null ? "" : String.valueOf(vend.getTurno()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td><td><%= vend.isAtivo() %></td><td><%= vend.getObservacoes() == null ? "" : String.valueOf(vend.getObservacoes()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td></tr>
        <% } %>
        </tbody></table></div>
        <p class="mt-3">Total de registros: <%= lstVend.size() %></p>
        <% } else { %>
        <div class="alert alert-warning">Nenhum vendedor encontrado ou erro na consulta.</div>
        <% }
        %>
        <br><br>
        <a class="btn btn-outline-secondary mt-3" href="../index.html">Voltar</a>
        </div></div>
        </main>
    </body>
</html>
