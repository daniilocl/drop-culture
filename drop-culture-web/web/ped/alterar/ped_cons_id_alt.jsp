<%--
    Document   : ped_cons_id_alt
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
    <title>Drop Culture - Localizar Pedido para Alterar</title>
  </head>
  <body>
    <h2>Localizar Pedido para Alterar</h2>
    <%
        request.setCharacterEncoding("UTF-8");
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Pedido p = new PedidoDAO().consultarId(id);
            if (p == null) {
    %>
    <p>Pedido nao encontrado.</p>
    <%
            } else {
    %>
    <form method="post" action="ped_alt.jsp">
      <p>
        ID
        <input name="id" type="number" value="<%=p.getId_pedido()%>" readonly />
      </p>
      <p>
        Cliente (ID)
        <input name="id_cliente" type="number" min="1" value="<%=p.getId_cliente()%>" required />
      </p>
      <p>
        Vendedor (ID)
        <input name="id_vendedor" type="number" min="1" value="<%=p.getId_vendedor()%>" required />
      </p>
      <p>
        Numero
        <input name="numero_pedido" maxlength="30" value="<%=p.getNumero_pedido()%>" required />
      </p>
      <p>
        Status
        <input name="status" maxlength="30" value="<%=p.getStatus()%>" required />
      </p>
      <p>
        Desconto geral (R$)
        <input
          name="desconto"
          type="number"
          min="0"
          step="0.01"
          value="<%=p.getDesconto()%>"
          required
        />
      </p>
      <p>
        Forma de pagamento
        <input name="forma_pagamento" maxlength="40" value="<%=p.getForma_pagamento()%>" />
      </p>
      <p>
        Observacoes
        <textarea name="observacoes"><%=p.getObservacoes()%></textarea>
      </p>
      <p>Subtotal atual: <%=p.getSubtotal()%>. O total sera calculado automaticamente.</p>
      <button type="submit">Salvar alteracoes</button>
    </form>
    <%
            }
        } catch (Exception ex) {
            out.println("<p><b>Dados invalidos ou erro: " + "Confira os dados informados." + "</b></p>");
        }
    %>
    <p><a href="alterar.html">Voltar</a></p>
  </body>
</html>
