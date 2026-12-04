<%--
    Document   : ped_alt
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
    <title>Drop Culture - Alterar Pedido</title>
  </head>
  <body>
    <h2>Alterar Pedido</h2>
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
    <p><b>Pedido atualizado com sucesso!</b></p>
    <p>
      <a href="../consultar/ped_cons_id.jsp?id=<%=p.getId_pedido()%>">
        Consultar pedido atualizado
      </a>
    </p>
    <%
            } else {
    %>
    <p>
      <b>Pedido nao alterado. Verifique os dados, o ID e se o desconto nao supera o subtotal.</b>
    </p>
    <%
            }
        } catch (Exception ex) {
            out.println("<p><b>Dados invalidos ou erro: " + "Confira os dados informados." + "</b></p>");
        }
    %>
    <p><a href="alterar.html">Voltar</a></p>
  </body>
</html>
