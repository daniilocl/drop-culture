<%--
    Document   : item_cons_id_alt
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
    <title>Drop Culture - Localizar ItemPedido para Alterar</title>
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
        <h1>Localizar item de pedido para Alterar</h1>
      </div>
      <div class="card crud-panel"><div class="card-body">
    <%
        request.setCharacterEncoding("UTF-8");
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            ItemPedido i = new ItemPedidoDAO().consultarId(id);
            if (i == null) {
    %>
    <div class="alert alert-warning" role="alert">Item nao encontrado.</div>
    <%
            } else {
    %>
    <form method="post" action="item_alt.jsp">
      <div class="row g-3">
<div class="col-12 col-md-6 mb-3"><label class="form-label" for="id">ID do item</label>
        <input class="form-control" id="id" name="id" type="number" readonly value="<%=i.getId_item_pedido()%>" />
      </div>
      <div class="col-12 col-md-6 mb-3"><label class="form-label" for="id_pedido">ID do pedido</label>
        <input class="form-control" id="id_pedido" name="id_pedido" type="number" readonly value="<%=i.getId_pedido()%>" />
      </div>
      <div class="col-12 col-md-6 mb-3"><label class="form-label" for="id_produto">ID do produto</label>
        <input class="form-control" id="id_produto" name="id_produto" type="number" min="1" required value="<%=i.getId_produto()%>" />
      </div>
      <div class="col-12 col-md-6 mb-3"><label class="form-label" for="quantidade">Quantidade</label>
        <input class="form-control" id="quantidade" name="quantidade" type="number" min="1" required value="<%=i.getQuantidade()%>" />
      </div>
      <div class="col-12 col-md-6 mb-3"><label class="form-label" for="desconto_unitario">Desconto unitario</label>
        <input class="form-control" id="desconto_unitario"
          name="desconto_unitario"
          type="number"
          min="0"
          step="0.01"
          required
          value="<%=i.getDesconto_unitario()%>"
        />
      </div>
      </div>
<p>Preco atual na venda: <%=i.getPreco_unitario()%></p>
      <button type="submit" class="btn btn-primary">Alterar item</button>
    </form>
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
