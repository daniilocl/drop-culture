<%-- 
    Document   : cli_cons_id_alt
    Created on : 30 de nov. de 2026, 23:27:02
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
        <h2>Controle de Clientes (CTRL) - Consultar Id para Alterar</h2>
        <%
            request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"
            
            // Entrada
            int id = Integer.parseInt(request.getParameter("id"));

            // Consultar Id
            ClienteDAO cliDAO = new ClienteDAO();

            // Instância obj.
            Cliente cli = new Cliente();
            cli = cliDAO.consultarId(id);
                               
            if (cli.getId_cliente() == 0) {
                out.println("<br> <b>Cliente Não encontrado!!!</b> ");
            } else {
                out.println("<br> Cliente Localizado! ");
                // Saída / Processamento
        %>        
                <form method="post" action="cli_alt.jsp">
                    <p>Identificador <input type="number" name="id" value="<%= cli.getId_cliente() %>" readonly="true"> </p>
                    <p>Nome <input type="text" name="nome" value="<%= cli.getNome() %>"> </p>
                    <p>Sobrenome <input type="text" name="sobrenome" value="<%= cli.getSobrenome() %>"> </p>
                    <p>E-mail <input type="text" name="email" value="<%= cli.getEmail() %>"> </p>
                    <p>Telefone <input type="text" name="telefone" value="<%= cli.getTelefone() %>"> </p>
                    <p>CPF <input type="text" name="cpf" value="<%= cli.getCpf() %>"> </p>
                    <p>CEP <input type="text" name="cep" value="<%= cli.getCep() %>"> </p>
                    <p>Logradouro <input type="text" name="logradouro" value="<%= cli.getLogradouro() %>"> </p>
                    <p>Número <input type="text" name="numero" value="<%= cli.getNumero() %>"> </p>
                    <p>Complemento <input type="text" name="complemento" value="<%= cli.getComplemento() %>"> </p>
                    <p>Bairro <input type="text" name="bairro" value="<%= cli.getBairro() %>"> </p>
                    <p>Cidade <input type="text" name="cidade" value="<%= cli.getCidade() %>"> </p>
                    <p>UF <input type="text" name="uf" value="<%= cli.getUf() %>"> </p>
                    <p>Ativo <input type="checkbox" name="ativo" <%= cli.isAtivo() ? "checked" : "" %>> </p>
                    <p> <input type="submit" value="Alterar">
                        <input type="reset" value="Limpar">
                    </p>
                </form>                                   
        <%
            }
        %>
    </body>
</html>