<%--
    Document   : item_alt
    Created on : 4 de dez. de 2026
    Author     : daniilocl
--%>

<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="model.ItemPedido"%>
<%@page import="model.DAO.ItemPedidoDAO"%>
<%@page import="java.math.BigDecimal"%>

<!DOCTYPE html>
<html lang="pt-br">
  <head>
    <meta charset="UTF-8" />
    <title>Drop Culture - Alterar ItemPedido</title>
      <meta name="viewport" content="width=device-width, initial-scale=1">
      <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="../../css/crud.css">
  </head>
  <body>
    <main class="container-fluid crud-container px-0">
      <div class="crud-heading">
        <span class="crud-label">DROP CULTURE / ITENS DE PEDIDO</span>
        <h1>Alterar item de pedido</h1>
      </div>
      <div class="card crud-panel"><div class="card-body">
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
    <div class="alert alert-success" role="status">Item atualizado. Totais recalculados!</div>
    <p><a class="btn btn-outline-secondary" href="../../ped/consultar/ped_cons_id.jsp?id=<%=i.getId_pedido()%>">Ver pedido</a></p>
    <%
            } else {
    %>
    <div class="alert alert-warning" role="alert">Item nao alterado. Confira os campos e o desconto.</div>
    <%
            }
        } catch (Exception ex) {
            out.println("<div class=\"alert alert-danger\" role=\"alert\">Dados invalidos ou erro: Confira os dados informados.</div>");
        }
    %>
    <p><a class="btn btn-outline-secondary" href="alterar.html">Voltar</a></p>
      </div></div>
    </main>
  </body>
</html>
