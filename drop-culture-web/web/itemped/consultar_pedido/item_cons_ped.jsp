<%--
    Document   : item_cons_ped
    Created on : 4 de dez. de 2026
    Author     : daniilocl
--%>

<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="model.ItemPedido"%>
<%@page import="model.DAO.ItemPedidoDAO"%>
<%@page import="java.math.BigDecimal"%>
<%@page import="java.util.List"%>
<!DOCTYPE html>
<html lang="pt-br">
  <head>
    <meta charset="UTF-8" />
    <title>Drop Culture - Itens de um Pedido</title>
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
        <h1>Itens de um Pedido</h1>
      </div>
      <div class="card crud-panel"><div class="card-body">
    <%
        request.setCharacterEncoding("UTF-8");
        try {
            int id = Integer.parseInt(request.getParameter("id_pedido"));
            List<ItemPedido> lista = new ItemPedidoDAO().consultarPorPedido(id);
            if (lista == null) {
    %>
    <div class="alert alert-warning" role="alert">Erro ao consultar os itens.</div>
    <%
            }
            else if (lista.isEmpty()) {
    %>
    <div class="alert alert-warning" role="alert">Pedido sem itens ou inexistente.</div>
    <%
            }
            else{
    %>
    <div class="table-responsive"><table class="table table-striped table-hover align-middle"><thead>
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
      </tr></thead><tbody>
      <%
                  for (ItemPedido i:lista) {
      %>
      <tr>
        <td><%=i.getId_item_pedido()%></td>
        <td><%=i.getId_pedido()%></td>
        <td><%=i.getId_produto()%></td>
        <td><%= (i.getSku_snapshot() == null ? "" : i.getSku_snapshot()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td>
        <td><%= (i.getDescricao_snapshot() == null ? "" : i.getDescricao_snapshot()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %></td>
        <td><%=i.getQuantidade()%></td>
        <td><%=i.getPreco_unitario()%></td>
        <td><%=i.getDesconto_unitario()%></td>
        <td><%=i.getSubtotal()%></td>
        <td><a class="btn btn-outline-secondary" href="../alterar/item_cons_id_alt.jsp?id=<%=i.getId_item_pedido()%>">Editar</a></td>
      </tr>
      <%
                  }
      %>
    </tbody></table></div>
    <%
            }
    %>
    <p>
      <a class="btn btn-outline-secondary" href="../cadastrar/cadastrar.jsp?id_pedido=<%=id%>">
        Adicionar item neste pedido
      </a>
    </p>
    <%
        } catch (Exception ex) {
            out.println("<div class=\"alert alert-danger\" role=\"alert\">Dados invalidos ou erro: Confira os dados informados.</div>");
        }
    %>
    <p><a class="btn btn-outline-secondary" href="consultar.html">Voltar</a></p>
      </div></div>
    </main>
  </body>
</html>
