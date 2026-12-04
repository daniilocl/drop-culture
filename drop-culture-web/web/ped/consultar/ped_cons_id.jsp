<%--
    Document   : ped_cons_id
    Created on : 4 de dez. de 2026
    Author     : daniilocl
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Pedido"%>
<%@page import="model.DAO.PedidoDAO"%>
<%@page import="java.math.BigDecimal"%>

<!DOCTYPE html>
<html lang="pt-br">
  <head>
    <meta charset="UTF-8" />
    <title>Drop Culture - Consultar Pedido por ID</title>
  </head>
  <body>
    <h2>Consultar Pedido por ID</h2>
    <%
        request.setCharacterEncoding("UTF-8");
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Pedido p = new PedidoDAO().consultarId(id);
            if (p == null) {
    %>
    <p>Pedido nao encontrado.</p>
    <%
            } else {
    %>
    <table border="1" cellpadding="5">
      <tr>
        <th>ID</th>
        <th>Cliente</th>
        <th>Vendedor</th>
        <th>Numero</th>
        <th>Data</th>
        <th>Status</th>
        <th>Subtotal</th>
        <th>Desconto</th>
        <th>Total</th>
        <th>Pagamento</th>
        <th>Observacoes</th>
        <th>Acao</th>
      </tr>
      <tr>
        <td><%=p.getId_pedido()%></td>
        <td><%=p.getId_cliente()%></td>
        <td><%=p.getId_vendedor()%></td>
        <td><%=p.getNumero_pedido()%></td>
        <td><%=p.getData_pedido()%></td>
        <td><%=p.getStatus()%></td>
        <td><%=p.getSubtotal()%></td>
        <td><%=p.getDesconto()%></td>
        <td><%=p.getValor_total()%></td>
        <td><%=p.getForma_pagamento()%></td>
        <td><%=p.getObservacoes()%></td>
        <td><a href="../alterar/ped_cons_id_alt.jsp?id=<%=p.getId_pedido()%>">Editar</a></td>
      </tr>
    </table>
    <p>
      <a href="../../itemped/consultar_pedido/item_cons_ped.jsp?id_pedido=<%=p.getId_pedido()%>">
        Ver itens deste pedido
      </a>
    </p>
    <%
            }
        } catch (Exception ex) {
            out.println("<p><b>Dados invalidos ou erro: " + "Confira os dados informados." + "</b></p>");
        }
    %>
    <p><a href="consultar.html">Voltar</a></p>
  </body>
</html>
