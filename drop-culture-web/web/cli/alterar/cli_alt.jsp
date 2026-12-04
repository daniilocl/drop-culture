<%-- 
    Document   : cli_alt
    Created on : 30 de nov. de 2026, 23:27:14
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
        <h2>Controle de Clientes (CTRL) - Alterar</h2>
        <%
            request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"
        
            // Instância obj. / Entrada, origem: do form de alteração
            Cliente cli = new Cliente();
            cli.setId_cliente(Integer.parseInt(request.getParameter("id")));
            cli.setNome(request.getParameter("nome"));
            cli.setSobrenome(request.getParameter("sobrenome"));
            cli.setEmail(request.getParameter("email"));
            cli.setTelefone(request.getParameter("telefone"));
            cli.setCpf(request.getParameter("cpf"));
            cli.setCep(request.getParameter("cep"));
            cli.setLogradouro(request.getParameter("logradouro"));
            cli.setNumero(request.getParameter("numero"));
            cli.setComplemento(request.getParameter("complemento"));
            cli.setBairro(request.getParameter("bairro"));
            cli.setCidade(request.getParameter("cidade"));
            cli.setUf(request.getParameter("uf"));
            cli.setAtivo(request.getParameter("ativo") != null);
        
            // SALVAR - GRAVAR a alteração
            ClienteDAO cliDAO = new ClienteDAO();
            
            if (cliDAO.alterar(cli) == true) {
                out.println("<br> <b>Cliente alterado com sucesso!!!</b> ");
            } else {
                out.println("<br> <b>Cliente NÃO alterado!</b> ");
            }
            
            // Saída / Processamento
            out.println("<br> <b>Identificador.....:</b> " + cli.getId_cliente());
            out.println("<br> <b>Nome..............:</b> " + cli.getNome());
            out.println("<br> <b>Sobrenome.........:</b> " + cli.getSobrenome());
            out.println("<br> <b>E-mail............:</b> " + cli.getEmail());
            out.println("<br> <b>Telefone..........:</b> " + cli.getTelefone());
            out.println("<br> <b>CPF...............:</b> " + cli.getCpf());
            out.println("<br> <b>CEP...............:</b> " + cli.getCep());
            out.println("<br> <b>Logradouro........:</b> " + cli.getLogradouro());
            out.println("<br> <b>Número............:</b> " + cli.getNumero());
            out.println("<br> <b>Complemento.......:</b> " + cli.getComplemento());
            out.println("<br> <b>Bairro............:</b> " + cli.getBairro());
            out.println("<br> <b>Cidade............:</b> " + cli.getCidade());
            out.println("<br> <b>UF................:</b> " + cli.getUf());
            out.println("<br> <b>Ativo.............:</b> " + cli.isAtivo());
        %>
    </body>
</html>
