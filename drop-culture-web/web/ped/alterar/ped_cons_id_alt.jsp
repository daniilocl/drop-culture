<%--
    Document   : ped_cons_id_alt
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
    <title>Drop Culture - Localizar Pedido para Alterar</title>
      <meta name="viewport" content="width=device-width, initial-scale=1">
      <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../css/crud.css">
  </head>
  <body>
    <main class="container-fluid crud-container px-0">
    <div class="crud-heading"><span class="crud-label">DROP CULTURE / PEDIDOS</span><h1>Localizar Pedido para Alterar.</h1></div>
    <div class="card crud-panel"><div class="card-body">
    <%
        request.setCharacterEncoding("UTF-8");
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Pedido p = new PedidoDAO().consultarId(id);
            if (p == null) {
    %>
    <p class="alert alert-warning">Pedido n&atilde;o encontrado.</p>
    <%
            } else {
    %>
    <form method="post" action="ped_alt.jsp" class="row g-4">
      <div class="col-12 col-md-6"><label class="form-label" for="id">ID</label>
        <input class="form-control" id="id" name="id" type="number" value="<%=p.getId_pedido()%>" readonly />
      </div>
      <div class="col-12 col-md-6"><label class="form-label" for="id_cliente">Cliente (ID)</label>
        <input class="form-control" id="id_cliente" name="id_cliente" type="number" min="1" value="<%=p.getId_cliente()%>" required />
      </div>
      <div class="col-12 col-md-6"><label class="form-label" for="id_vendedor">Vendedor (ID)</label>
        <input class="form-control" id="id_vendedor" name="id_vendedor" type="number" min="1" value="<%=p.getId_vendedor()%>" required />
      </div>
      <div class="col-12 col-md-6"><label class="form-label" for="numero_pedido">Numero</label>
        <input class="form-control" id="numero_pedido" name="numero_pedido" maxlength="30" value="<%=(p.getNumero_pedido() == null ? "" : p.getNumero_pedido()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;")%>" required />
      </div>
      <div class="col-12 col-md-6"><label class="form-label" for="status">Status</label>
        <input class="form-control" id="status" name="status" maxlength="30" value="<%=(p.getStatus() == null ? "" : p.getStatus()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;")%>" required />
      </div>
      <div class="col-12 col-md-6"><label class="form-label" for="desconto">Desconto geral (R$)</label>
        <input class="form-control" id="desconto"
          name="desconto"
          type="number"
          min="0"
          step="0.01"
          value="<%=p.getDesconto()%>"
          required
        />
      </div>
      <div class="col-12 col-md-6"><label class="form-label" for="forma_pagamento">Forma de pagamento</label>
        <input class="form-control" id="forma_pagamento" name="forma_pagamento" maxlength="40" value="<%=(p.getForma_pagamento() == null ? "" : p.getForma_pagamento()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;")%>" />
      </div>
      <div class="col-12"><label class="form-label" for="observacoes">Observacoes</label>
        <textarea class="form-control" id="observacoes" name="observacoes"><%=(p.getObservacoes() == null ? "" : p.getObservacoes()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;")%></textarea>
      </div>
      <p>Subtotal atual: <%=p.getSubtotal()%>. O total sera calculado automaticamente.</p>
      <div class="col-12 crud-actions"><button type="submit" class="btn btn-primary">Salvar alteracoes</button></div>
    </form>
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
