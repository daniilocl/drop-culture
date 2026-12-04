<%--
    Document   : ped_ex
    Created on : 4 de dez. de 2026
    Author     : daniilocl
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.DAO.PedidoDAO"%>
<!DOCTYPE html>
<html lang="pt-br">
  <head>
    <meta charset="UTF-8" />
    <title>Drop Culture - Excluir Pedido</title>
  </head>
  <body>
    <h2>Excluir Pedido</h2>
    <%
        request.setCharacterEncoding("UTF-8");
        try {
            if (!"POST".equalsIgnoreCase(request.getMethod()))throw new IllegalArgumentException("Use o formulario de exclusao");
            int id = Integer.parseInt(request.getParameter("id"));
            if (new PedidoDAO().excluir(id)) {
    %>
    <p><b>Pedido e seus itens excluidos com sucesso!</b></p>
    <%
            }
            else{
    %>
    <p><b>Pedido nao foi excluido. Confira o ID.</b></p>
    <%
            }
        } catch (Exception ex) {
            out.println("<p><b>Dados invalidos ou erro: " + "Confira os dados informados." + "</b></p>");
        }
    %>
    <p><a href="excluir.html">Voltar</a></p>
  </body>
</html>
