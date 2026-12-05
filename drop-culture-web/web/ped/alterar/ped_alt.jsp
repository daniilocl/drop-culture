<%--
    Document   : ped_alt
    Created on : 4 de dez. de 2026
    Author     : daniilocl
--%>

<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="model.Pedido"%>
<%@page import="model.DAO.PedidoDAO"%>
<%@page import="java.math.BigDecimal"%>

<!DOCTYPE html>
<html lang="pt-br">
  <head>
    <meta charset="UTF-8" />
    <title>Drop Culture - Alterar Pedido</title>
      <meta name="viewport" content="width=device-width, initial-scale=1">
      <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../css/crud.css">
  </head>
  <body>
    <main class="container-fluid crud-container px-0">
    <div class="crud-heading"><span class="crud-label">DROP CULTURE / PEDIDOS</span><h1>Alterar Pedido.</h1></div>
    <div class="card crud-panel"><div class="card-body">
    <%
        request.setCharacterEncoding("UTF-8");
        try {
            Pedido p = new Pedido();
            p.setId_pedido(Integer.parseInt(request.getParameter("id")));
            p.setId_cliente(Integer.parseInt(request.getParameter("id_cliente")));
            p.setId_vendedor(Integer.parseInt(request.getParameter("id_vendedor")));
            p.setNumero_pedido(request.getParameter("numero_pedido"));
            p.setStatus(request.getParameter("status"));
            p.setDesconto(new BigDecimal(request.getParameter("desconto")));
            p.setForma_pagamento(request.getParameter("forma_pagamento"));
            p.setObservacoes(request.getParameter("observacoes"));
            if (new PedidoDAO().alterar(p)) {
    %>
    <p class="alert alert-success"><b>Pedido atualizado com sucesso!</b></p>
    <p>
      <a class="btn btn-outline-secondary btn-sm" href="../consultar/ped_cons_id.jsp?id=<%=p.getId_pedido()%>">
        Consultar pedido atualizado
      </a>
    </p>
    <%
            } else {
    %>
    <p class="alert alert-danger"><b>Pedido nao alterado. Verifique os dados, o ID e se o desconto nao supera o subtotal.</b></p>
    <%
            }
        } catch (Exception ex) {
            out.println("<p class=\"alert alert-danger\"><b>Dados invalidos ou erro: " + "Confira os dados informados." + "</b></p>");
        }
    %>
    <p><a class="btn btn-outline-secondary btn-sm" href="alterar.html">Voltar</a></p>
      </div></div>
    </main>
  </body>
</html>
