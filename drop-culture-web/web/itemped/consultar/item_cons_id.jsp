<%--
    Document   : item_cons_id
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
    <title>Drop Culture - Consultar ItemPedido</title>
  </head>
  <body>
    <h2>Consultar ItemPedido</h2>
    <%
        request.setCharacterEncoding("UTF-8");
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            ItemPedido i = new ItemPedidoDAO().consultarId(id);
            if (i == null) {
    %>
    <p>Item nao encontrado.</p>
    <%
            } else {
    %>
    <table border="1" cellpadding="5">
      <tr>
        <th>ID</th>
        <th>Pedido</th>
        <th>Produto</th>
        <th>SKU na venda</th>
        <th>Nome na venda</th>
        <th>Qtd</th>
        <th>Preco un.</th>
        <th>Desconto un.</th>
        <th>Subtotal</th>
        <th>Acao</th>
      </tr>
      <tr>
        <td><%=i.getId_item_pedido()%></td>
        <td><%=i.getId_pedido()%></td>
        <td><%=i.getId_produto()%></td>
        <td><%=i.getSku_snapshot()%></td>
        <td><%=i.getDescricao_snapshot()%></td>
        <td><%=i.getQuantidade()%></td>
        <td><%=i.getPreco_unitario()%></td>
        <td><%=i.getDesconto_unitario()%></td>
        <td><%=i.getSubtotal()%></td>
        <td><a href="../alterar/item_cons_id_alt.jsp?id=<%=i.getId_item_pedido()%>">Editar</a></td>
      </tr>
    </table>
    <%
            }
        } catch (Exception ex) {
            out.println("<p><b>Dados invalidos ou erro: " + "Confira os dados informados." + "</b></p>");
        }
    %>
    <p><a href="consultar.html">Voltar</a></p>
  </body>
</html>
