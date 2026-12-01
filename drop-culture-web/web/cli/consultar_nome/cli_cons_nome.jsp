<%-- 
    Document   : cli_cons_nome
    Created on : 30 de nov. de 2026, 23:12:48
    Author     : natha
--%>

<%@page import="model.Cliente"%>
<%@page import="model.DAO.ClienteDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Drop Culture</title>
    </head>
    <body>
        <h2>Controle de Clientes (CTRL) - Consultar Nome</h2>
        <%
            request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"
            
            // Entrada
            String nome = request.getParameter("cli_nome");

            // Consultar Nome
            ClienteDAO cliDAO = new ClienteDAO();

            // Instância obj.
            Cliente cli = new Cliente();
            cli = cliDAO.consultarNome(nome);
                               
            if (cli.getId_cliente() == 0) {
                out.println("<br> <b>Cliente Não encontrado!!!</b> ");
            } else {
                out.println("<br> Cliente Localizado! ");
                // Saída / Processamento
                out.println("<br><br> <b>Identificador.....:</b> " + cli.getId_cliente());
                out.println("<br> <b>Nome do Cliente...:</b> " + cli.getNome());
                out.println("<br> <b>Sobrenome.........:</b> " + cli.getSobrenome());
                out.println("<br> <b>E-mail............:</b> " + cli.getEmail());
                out.println("<br> <b>Telefone..........:</b> " + cli.getTelefone());
                out.println("<br> <b>CPF...............:</b> " + cli.getCpf());
                out.println("<br> <b>Cidade............:</b> " + cli.getCidade());
                out.println("<br> <b>UF................:</b> " + cli.getUf());
                out.println("<br> <b>Ativo.............:</b> " + cli.isAtivo());
            }
        %>
    </body>
</html>
