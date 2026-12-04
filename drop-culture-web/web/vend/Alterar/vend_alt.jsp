<%-- 
    Document   : vend_alt
    Created on : 3 de dez. de 2026
    Author     : Gabriel / Gustavo Silva
--%>

<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.Date"%>
<%@page import="model.Vendedor"%>
<%@page import="model.DAO.VendedorDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Drop Culture - Alterar Vendedor</title>
    </head>
    <body>
        <h2>Gerenciamento de Vendedores (CRTL) - Alterar</h2>
        <%
            request.setCharacterEncoding("UTF-8");

            Date dtAdmissao = new Date();
            String admParam = request.getParameter("data_admissao");
            if (admParam != null && !admParam.trim().isEmpty()) {
                SimpleDateFormat sdfEntrada = new SimpleDateFormat("yyyy-MM-dd");
                dtAdmissao = sdfEntrada.parse(admParam.trim());
            }

            boolean ativo = request.getParameter("ativo") != null;
            Date agora = new Date();

            Vendedor vend = new Vendedor(
                    Integer.parseInt(request.getParameter("id")),
                    request.getParameter("nome"),
                    request.getParameter("sobrenome"),
                    request.getParameter("email"),
                    request.getParameter("telefone"),
                    request.getParameter("matricula"),
                    request.getParameter("cargo"),
                    dtAdmissao,
                    request.getParameter("turno"),
                    ativo,
                    request.getParameter("observacoes"),
                    agora,
                    agora
            );

            VendedorDAO vendDAO = new VendedorDAO();

            if (vendDAO.alterar(vend) == true) {
                out.println("<br> <b>Vendedor alterado com sucesso!!!</b> ");
            } else {
                out.println("<br> <b>Vendedor NÃO alterado!</b> ");
            }

            out.println("<br><br> <b>Identificador.....:</b> " + vend.getId_vendedor());
            out.println("<br> <b>Nome.............:</b> " + vend.getNome());
            out.println("<br> <b>Sobrenome........:</b> " + vend.getSobrenome());
            out.println("<br> <b>E-mail...........:</b> " + vend.getEmail());
            out.println("<br> <b>Telefone.........:</b> " + vend.getTelefone());
            out.println("<br> <b>Matrícula........:</b> " + vend.getMatricula());
            out.println("<br> <b>Cargo............:</b> " + vend.getCargo());
            out.println("<br> <b>Data admissão....:</b> " + vend.getData_admissao());
            out.println("<br> <b>Turno............:</b> " + vend.getTurno());
            out.println("<br> <b>Ativo............:</b> " + vend.isAtivo());
            out.println("<br> <b>Observações......:</b> " + vend.getObservacoes());
        %>
        <br><br>
        <a href="alterar.html">Voltar</a>
    </body>
</html>