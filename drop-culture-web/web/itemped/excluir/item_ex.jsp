<%--
    Document   : item_ex
    Created on : 4 de dez. de 2026
    Author     : daniilocl
--%>

<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="model.DAO.ItemPedidoDAO"%>
<!DOCTYPE html>
<html lang="pt-br">
  <head>
    <meta charset="UTF-8" />
    <title>Drop Culture - Excluir ItemPedido</title>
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
        <h1>Excluir item de pedido</h1>
      </div>
      <div class="card crud-panel"><div class="card-body">
    <%
        request.setCharacterEncoding("UTF-8");
        try {
            if (!"POST".equalsIgnoreCase(request.getMethod()))throw new IllegalArgumentException("Use o formulario de exclusao");
            int id = Integer.parseInt(request.getParameter("id"));
            if (new ItemPedidoDAO().excluir(id)) {
    %>
    <div class="alert alert-success" role="status">Item excluido e totais do pedido recalculados!</div>
    <%
            }
            else{
    %>
    <div class="alert alert-warning" role="alert">Item nao excluido. Confira o ID e o desconto geral do pedido.</div>
    <%
            }
        } catch (Exception ex) {
            out.println("<div class=\"alert alert-danger\" role=\"alert\">Dados invalidos ou erro: Confira os dados informados.</div>");
        }
    %>
    <p><a class="btn btn-outline-secondary" href="excluir.html">Voltar</a></p>
      </div></div>
    </main>
  </body>
</html>
