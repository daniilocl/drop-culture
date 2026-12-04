<%-- 
    Document   : vend_cons_id
    Created on : 3 de dez. de 2026
    Author     : Gabriel / Gustavo Silva
--%>

<%@page import="model.Vendedor"%>
<%@page import="model.DAO.VendedorDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Drop Culture - Consultar Vendedor</title>
    </head>
    <body>
        <h2>Gerenciamento de Vendedores (CRTL) - Consultar Id</h2>
        <%
            request.setCharacterEncoding("UTF-8");

            int id = Integer.parseInt(request.getParameter("id"));

            VendedorDAO vendDAO = new VendedorDAO();
            Vendedor vend = vendDAO.consultarId(id);

            if (vend == null || vend.getId_vendedor() == 0) {
                out.println("<br> <b>Vendedor Não encontrado!!!</b> ");
            } else {
                out.println("<br> Vendedor Localizado! ");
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
            }
        %>
        <br><br>
        <a href="consultar.html">Voltar</a>
    </body>
</html>