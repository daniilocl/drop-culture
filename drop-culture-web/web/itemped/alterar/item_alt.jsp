<%--
    Document   : item_alt
    Created on : 4 de dez. de 2026
    Author     : daniilocl
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.ItemPedido"%>
<%@page import="model.DAO.ItemPedidoDAO"%>
<%@page import="java.math.BigDecimal"%>

<!DOCTYPE html>
<html lang="pt-br">
  <head>
    <meta charset="UTF-8" />
    <title>Drop Culture - Alterar ItemPedido</title>
  </head>
  <body>
    <h2>Alterar ItemPedido</h2>
    <%
        request.setCharacterEncoding("UTF-8");
        try {
            ItemPedido i = new ItemPedido();
            i.setId_item_pedido(Integer.parseInt(request.getParameter("id")));
            i.setId_pedido(Integer.parseInt(request.getParameter("id_pedido")));
            i.setId_produto(Integer.parseInt(request.getParameter("id_produto")));
            i.setQuantidade(Integer.parseInt(request.getParameter("quantidade")));
            i.setDesconto_unitario(new BigDecimal(request.getParameter("desconto_unitario")));
            if (new ItemPedidoDAO().alterar(i)) {
    %>
    <p><b>Item atualizado. Totais recalculados!</b></p>
    <p><a href="../../ped/consultar/ped_cons_id.jsp?id=<%=i.getId_pedido()%>">Ver pedido</a></p>
    <%
            } else {
    %>
    <p><b>Item nao alterado. Confira os campos e o desconto.</b></p>
    <%
            }
        } catch (Exception ex) {
            out.println("<p><b>Dados invalidos ou erro: " + "Confira os dados informados." + "</b></p>");
        }
    %>
    <p><a href="alterar.html">Voltar</a></p>
  </body>
</html>
