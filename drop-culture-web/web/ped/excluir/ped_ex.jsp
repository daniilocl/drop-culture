<%--
    Document   : ped_ex
    Created on : 4 de dez. de 2026
    Author     : daniilocl
--%>

<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="model.DAO.PedidoDAO"%>
<!DOCTYPE html>
<html lang="pt-br">
  <head>
    <meta charset="UTF-8" />
    <title>Drop Culture - Excluir Pedido</title>
      <meta name="viewport" content="width=device-width, initial-scale=1">
      <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../css/crud.css">
  </head>
  <body>
    <main class="container-fluid crud-container px-0">
    <div class="crud-heading"><span class="crud-label">DROP CULTURE / PEDIDOS</span><h1>Excluir Pedido.</h1></div>
    <div class="card crud-panel"><div class="card-body">
    <%
        request.setCharacterEncoding("UTF-8");
        try {
            if (!"POST".equalsIgnoreCase(request.getMethod()))throw new IllegalArgumentException("Use o formulario de exclusao");
            int id = Integer.parseInt(request.getParameter("id"));
            if (new PedidoDAO().excluir(id)) {
    %>
    <p class="alert alert-success"><b>Pedido e seus itens excluidos com sucesso!</b></p>
    <%
            }
            else{
    %>
    <p class="alert alert-danger"><b>Pedido nao foi excluido. Confira o ID.</b></p>
    <%
            }
        } catch (Exception ex) {
            out.println("<p class=\"alert alert-danger\"><b>Dados invalidos ou erro: " + "Confira os dados informados." + "</b></p>");
        }
    %>
    <p><a class="btn btn-outline-secondary btn-sm" href="excluir.html">Voltar</a></p>
      </div></div>
    </main>
  </body>
</html>
