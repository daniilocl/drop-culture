<%--
    Document   : ped_cons_geral
    Created on : 4 de dez. de 2026
    Author     : daniilocl
--%>

<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="model.Pedido"%>
<%@page import="model.DAO.PedidoDAO"%>
<%@page import="java.math.BigDecimal"%>
<%@page import="java.util.List"%>
<!DOCTYPE html>
<html lang="pt-br">
  <head>
    <meta charset="UTF-8" />
    <title>Drop Culture - Consulta Geral de Pedidos</title>
      <meta name="viewport" content="width=device-width, initial-scale=1">
      <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../css/crud.css">
  </head>
  <body>
    <main class="container-fluid crud-container px-0">
    <div class="crud-heading"><span class="crud-label">DROP CULTURE / PEDIDOS</span><h1>Consulta Geral de Pedidos.</h1></div>
    <div class="card crud-panel"><div class="card-body">
    <%
        List<Pedido> lista = new PedidoDAO().consultarGeral();
        if (lista == null) {
    %>
    <p class="alert alert-danger">Erro ao consultar o banco.</p>
    <%
        }
        else if (lista.isEmpty()) {
    %>
    <p class="alert alert-info">Nenhum pedido cadastrado.</p>
    <%
        }
        else {
    %>
    <div class="table-responsive"><table class="table table-striped table-hover align-middle"><thead>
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
      </tr></thead><tbody>
      <%
              for (Pedido p:lista) {
      %>
      <tr>
        <td><%=p.getId_pedido()%></td>
        <td><%=p.getId_cliente()%></td>
        <td><%=p.getId_vendedor()%></td>
        <td><%=(p.getNumero_pedido() == null ? "" : p.getNumero_pedido()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;")%></td>
        <td><%=p.getData_pedido()%></td>
        <td><%=(p.getStatus() == null ? "" : p.getStatus()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;")%></td>
        <td><%=p.getSubtotal()%></td>
        <td><%=p.getDesconto()%></td>
        <td><%=p.getValor_total()%></td>
        <td><%=(p.getForma_pagamento() == null ? "" : p.getForma_pagamento()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;")%></td>
        <td><%=(p.getObservacoes() == null ? "" : p.getObservacoes()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;")%></td>
        <td><a class="btn btn-outline-secondary btn-sm" href="../alterar/ped_cons_id_alt.jsp?id=<%=p.getId_pedido()%>">Editar</a></td>
      </tr>
      <%
              }
      %>
    </tbody></table></div>
    <p>Total de pedidos: <%=lista.size()%></p>
    <%
        }
    %>
    <p><a class="btn btn-outline-secondary btn-sm" href="../index.html">Voltar</a></p>
      </div></div>
    </main>
  </body>
</html>
