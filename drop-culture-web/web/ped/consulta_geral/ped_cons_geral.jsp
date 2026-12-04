<%--
    Document   : ped_cons_geral
    Created on : 4 de dez. de 2026
    Author     : daniilocl
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Pedido"%>
<%@page import="model.DAO.PedidoDAO"%>
<%@page import="java.math.BigDecimal"%>
<%@page import="java.util.List"%>
<!DOCTYPE html>
<html lang="pt-br">
  <head>
    <meta charset="UTF-8" />
    <title>Drop Culture - Consulta Geral de Pedidos</title>
  </head>
  <body>
    <h2>Consulta Geral de Pedidos</h2>
    <%
        List<Pedido> lista = new PedidoDAO().consultarGeral();
        if (lista == null) {
    %>
    <p>Erro ao consultar o banco.</p>
    <%
        }
        else if (lista.isEmpty()) {
    %>
    <p>Nenhum pedido cadastrado.</p>
    <%
        }
        else {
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
      <%
              for (Pedido p:lista) {
      %>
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
      <%
              }
      %>
    </table>
    <p>Total de pedidos: <%=lista.size()%></p>
    <%
        }
    %>
    <p><a href="../index.html">Voltar</a></p>
  </body>
</html>
