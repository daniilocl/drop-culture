<%-- 
    Document   : vend_cons_geral
    Created on : 3 de dez. de 2026
    Author     : Gabriel / Gustavo Silva
--%>

<%@page import="java.util.List"%>
<%@page import="model.Vendedor"%>
<%@page import="model.DAO.VendedorDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Drop Culture - Consulta Geral de Vendedores</title>
    </head>
    <body>
        <h2>Gerenciamento de Vendedores (CRTL) - Consultar Geral</h2>
        <%
            request.setCharacterEncoding("UTF-8");

            VendedorDAO vendDAO = new VendedorDAO();
            List<Vendedor> lstVend = vendDAO.consultarGeral();

            out.println("<br> <b>Lista Simples Geral (Registros)</b> ");

            int nreg = 0;
            if (lstVend != null) {
                for (int i = 0; i <= lstVend.size() - 1; i++) {
                    Vendedor vend = lstVend.get(i);
                    out.println("<br><br> <b>#</b> " + (i + 1));
                    out.println("<br> <b>Identificador.....:</b> " + vend.getId_vendedor());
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
                    nreg++;
                }
            }

            out.println("<br><br> <b>Total de Registros</b>: " + nreg);
        %>
        <br><br>
        <a href="../index.html">Voltar</a>
    </body>
</html>