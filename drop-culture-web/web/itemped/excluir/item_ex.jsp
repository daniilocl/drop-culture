<%--
    Document   : item_ex
    Created on : 4 de dez. de 2026
    Author     : daniilocl
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.DAO.ItemPedidoDAO"%>
<!DOCTYPE html>
<html lang="pt-br">
  <head>
    <meta charset="UTF-8" />
    <title>Drop Culture - Excluir ItemPedido</title>
  </head>
  <body>
    <h2>Excluir ItemPedido</h2>
    <%
        request.setCharacterEncoding("UTF-8");
        try {
            if (!"POST".equalsIgnoreCase(request.getMethod()))throw new IllegalArgumentException("Use o formulario de exclusao");
            int id = Integer.parseInt(request.getParameter("id"));
            if (new ItemPedidoDAO().excluir(id)) {
    %>
    <p><b>Item excluido e totais do pedido recalculados!</b></p>
    <%
            }
            else{
    %>
    <p><b>Item nao excluido. Confira o ID e o desconto geral do pedido.</b></p>
    <%
            }
        } catch (Exception ex) {
            out.println("<p><b>Dados invalidos ou erro: " + "Confira os dados informados." + "</b></p>");
        }
    %>
    <p><a href="excluir.html">Voltar</a></p>
  </body>
</html>
