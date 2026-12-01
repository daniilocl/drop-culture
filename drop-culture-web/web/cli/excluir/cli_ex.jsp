<%-- 
    Document   : cli_exc
    Created on : 30 de nov. de 2026, 23:53:15
    Author     : natha
--%>

<%@page import="model.DAO.ClienteDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Drop Culture</title>
    </head>
    <body>
        <h2>Controle de Clientes (CTRL) - Excluir Id</h2>
        <%
            request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"
            // Entrada
            int id = Integer.parseInt(request.getParameter("id"));

            // Instanciar o ClienteDAO
            ClienteDAO cliDAO = new ClienteDAO();
                
            // Excluir
            if (cliDAO.excluir(id) == true) {
                out.println("<br> Cliente Excluído com sucesso! ");
            } else {
                out.println("<br> <b>Cliente Não excluído!!!</b> ");                                
            }
        %>
    </body>
</html>
