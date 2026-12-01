<%-- 
    Document   : cli_cad
    Created on : 30 de nov. de 2026, 21:01:59
    Author     : natha
--%>

<%@page import="model.Cliente"%>
<%@page import="model.DAO.ClienteDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Cadastro de Cliente</title>
    </head>
    <body>
        <div class="container">
        <h2>Cadastro de Cliente</h2>
        <%
            request.setCharacterEncoding("UTF-8");

            // Instância obj. / Entrada
            Cliente cli = new Cliente(
                    0,
                    request.getParameter("nome"),
                    request.getParameter("sobrenome"),
                    request.getParameter("email"),
                    request.getParameter("telefone"),
                    request.getParameter("cpf"),
                    request.getParameter("cep"),
                    request.getParameter("logradouro"),
                    request.getParameter("numero"),
                    request.getParameter("complemento"),
                    request.getParameter("bairro"),
                    request.getParameter("cidade"),
                    request.getParameter("uf"),
                    request.getParameter("ativo") != null
            );

            // SALVAR - GRAVAR
            ClienteDAO cliDAO = new ClienteDAO();

            if (cliDAO.cadastrar(cli) == true){
                out.println("<br> <b>Cliente inserido com sucesso!!!</b> ");
            }else{
                out.println("<br> <b>Cliente NÃO cadastrado!</b> ");
            }

            // Saída / Processamento
            out.println("<br> <b>Identificador.....:</b> " + cli.getCod());
            out.println("<br> <b>Nome.............:</b> " + cli.getNome());
            out.println("<br> <b>Sobrenome.......:</b> " + cli.getSobrenome());
            out.println("<br> <b>E-mail..........:</b> " + cli.getEmail());
            out.println("<br> <b>Telefone........:</b> " + cli.getTelefone());
            out.println("<br> <b>CPF.............:</b> " + cli.getCpf());
            out.println("<br> <b>CEP.............:</b> " + cli.getCep());
            out.println("<br> <b>Logradouro......:</b> " + cli.getLogradouro());
            out.println("<br> <b>Número..........:</b> " + cli.getNumero());
            out.println("<br> <b>Complemento....:</b> " + cli.getComplemento());
            out.println("<br> <b>Bairro..........:</b> " + cli.getBairro());
            out.println("<br> <b>Cidade..........:</b> " + cli.getCidade());
            out.println("<br> <b>UF..............:</b> " + cli.getUf());
            out.println("<br> <b>Ativo...........:</b> " + cli.getAtivo());
        %>
        </div>
    </body>
</html>