<%--
    Document   : item_cons_id_alt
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
    <title>Drop Culture - Localizar ItemPedido para Alterar</title>
  </head>
  <body>
    <h2>Localizar ItemPedido para Alterar</h2>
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
    <form method="post" action="item_alt.jsp">
      <p>
        ID do item
        <input name="id" type="number" readonly value="<%=i.getId_item_pedido()%>" />
      </p>
      <p>
        ID do pedido
        <input name="id_pedido" type="number" readonly value="<%=i.getId_pedido()%>" />
      </p>
      <p>
        ID do produto
        <input name="id_produto" type="number" min="1" required value="<%=i.getId_produto()%>" />
      </p>
      <p>
        Quantidade
        <input name="quantidade" type="number" min="1" required value="<%=i.getQuantidade()%>" />
      </p>
      <p>
        Desconto unitario
        <input
          name="desconto_unitario"
          type="number"
          min="0"
          step="0.01"
          required
          value="<%=i.getDesconto_unitario()%>"
        />
      </p>
      <p>Preco atual na venda: <%=i.getPreco_unitario()%></p>
      <button type="submit">Alterar item</button>
    </form>
    <%
            }
        } catch (Exception ex) {
            out.println("<p><b>Dados invalidos ou erro: " + "Confira os dados informados." + "</b></p>");
        }
    %>
    <p><a href="alterar.html">Voltar</a></p>
  </body>
</html>
