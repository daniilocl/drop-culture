<%--
    Document   : item_cad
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
    <title>Drop Culture - Cadastrar ItemPedido</title>
  </head>
  <body>
    <h2>Cadastrar ItemPedido</h2>
    <%
        request.setCharacterEncoding("UTF-8");
        try {
            ItemPedido i = new ItemPedido();
            i.setId_pedido(Integer.parseInt(request.getParameter("id_pedido")));
            i.setId_produto(Integer.parseInt(request.getParameter("id_produto")));
            i.setQuantidade(Integer.parseInt(request.getParameter("quantidade")));
            i.setDesconto_unitario(new BigDecimal(request.getParameter("desconto_unitario")));
            if (new ItemPedidoDAO().cadastrar(i)) {
    %>
    <p><b>Item cadastrado com sucesso! ID <%=i.getId_item_pedido()%>.</b></p>
    <p>Produto: <%=i.getDescricao_snapshot()%>, SKU <%=i.getSku_snapshot()%>.</p>
    <p>Preco <%=i.getPreco_unitario()%>, subtotal <%=i.getSubtotal()%>.</p>
    <p><a href="cadastrar.jsp?id_pedido=<%=i.getId_pedido()%>">Adicionar outro item</a></p>
    <p>
      <a href="../../ped/consultar/ped_cons_id.jsp?id=<%=i.getId_pedido()%>">
        Ver totais do pedido
      </a>
    </p>
    <%
            } else {
    %>
    <p><b>Item nao cadastrado. Verifique o pedido, o produto ativo e o desconto.</b></p>
    <%
            }
        } catch (Exception ex) {
            out.println("<p><b>Dados invalidos ou erro: " + "Confira os dados informados." + "</b></p>");
        }
    %>
    <p><a href="cadastrar.html">Voltar</a></p>
  </body>
</html>
