<%-- 
    Document   : vend_cons_id
    Created on : 3 de dez. de 2026
    Author     : Gabriel / Gustavo Silva
--%>

<%@page import="model.Vendedor"%>
<%@page import="model.DAO.VendedorDAO"%>
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Drop Culture - Consultar Vendedor</title>
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&display=swap" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="../../css/crud.css" rel="stylesheet">
    </head>
    <body>
        <main class="container-fluid crud-container px-0">
        <div class="crud-heading"><span class="crud-label">DROP CULTURE / VENDEDORES</span><h1>Dados do vendedor.</h1></div>
        <div class="card crud-panel"><div class="card-body">
        <%
            request.setCharacterEncoding("UTF-8");

            int id = Integer.parseInt(request.getParameter("id"));

            VendedorDAO vendDAO = new VendedorDAO();
            Vendedor vend = vendDAO.consultarId(id);

            if (vend == null || vend.getId_vendedor() == 0) {
                out.println("<div class=\"alert alert-warning\" role=\"alert\">Vendedor Não encontrado!!!</div>");
            } else {
                out.println("<div class=\"alert alert-success\" role=\"alert\">Vendedor Localizado!</div>");
                out.println("<br><br> <b>Identificador.....:</b> " + vend.getId_vendedor());
                out.println("<br> <b>Nome.............:</b> " + (vend.getNome() == null ? "" : String.valueOf(vend.getNome()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;")));
                out.println("<br> <b>Sobrenome........:</b> " + (vend.getSobrenome() == null ? "" : String.valueOf(vend.getSobrenome()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;")));
                out.println("<br> <b>E-mail...........:</b> " + (vend.getEmail() == null ? "" : String.valueOf(vend.getEmail()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;")));
                out.println("<br> <b>Telefone.........:</b> " + (vend.getTelefone() == null ? "" : String.valueOf(vend.getTelefone()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;")));
                out.println("<br> <b>Matrícula........:</b> " + (vend.getMatricula() == null ? "" : String.valueOf(vend.getMatricula()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;")));
                out.println("<br> <b>Cargo............:</b> " + (vend.getCargo() == null ? "" : String.valueOf(vend.getCargo()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;")));
                out.println("<br> <b>Data admissão....:</b> " + vend.getData_admissao());
                out.println("<br> <b>Turno............:</b> " + (vend.getTurno() == null ? "" : String.valueOf(vend.getTurno()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;")));
                out.println("<br> <b>Ativo............:</b> " + vend.isAtivo());
                out.println("<br> <b>Observações......:</b> " + (vend.getObservacoes() == null ? "" : String.valueOf(vend.getObservacoes()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;")));
            }
        %>
        <br><br>
        <a class="btn btn-outline-secondary mt-3" href="consultar.html">Voltar</a>
        </div></div>
        </main>
    </body>
</html>
