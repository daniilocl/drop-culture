<%--
    Document   : ped_cad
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
    <title>Drop Culture - Cadastrar Pedido</title>
  </head>
  <body>
    <h2>Cadastrar Pedido</h2>
    <%
        request.setCharacterEncoding("UTF-8");
        try {
            Pedido p = new Pedido();
            p.setId_cliente(Integer.parseInt(request.getParameter("id_cliente")));
            p.setId_vendedor(Integer.parseInt(request.getParameter("id_vendedor")));
            p.setNumero_pedido(request.getParameter("numero_pedido"));
            p.setStatus(request.getParameter("status"));
            p.setForma_pagamento(request.getParameter("forma_pagamento"));
            p.setObservacoes(request.getParameter("observacoes"));
            p.setDesconto(BigDecimal.ZERO);
            if (new PedidoDAO().cadastrar(p)) {
    %>
    <p><b>Pedido cadastrado com sucesso! ID: <%=p.getId_pedido()%>.</b></p>
    <p>Agora cadastre os produtos desse pedido para calcular o total.</p>
    <p>
      <a href="../../itemped/cadastrar/cadastrar.jsp?id_pedido=<%=p.getId_pedido()%>">
        Adicionar itens ao pedido
      </a>
    </p>
    <%
            } else {
    %>
    <p><b>Pedido nao cadastrado. Verifique cliente, vendedor e numero unico.</b></p>
    <%
            }
        } catch (Exception ex) {
            out.println("<p><b>Dados invalidos ou erro: " + "Confira os dados informados." + "</b></p>");
        }
    %>
    <p><a href="cadastrar.html">Voltar</a></p>
  </body>
</html>
