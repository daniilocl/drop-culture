<%--
    Document   : cadastrar
    Created on : 4 de dez. de 2026
    Author     : daniilocl
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br">
  <head>
    <meta charset="UTF-8" />
    <title>Drop Culture - Adicionar Item ao Pedido</title>
  </head>
  <body>
    <h2>Adicionar Item ao Pedido</h2>
    <form method="post" action="item_cad.jsp">
      <p>
        ID do Pedido
        <input type="number" name="id_pedido" min="1" value="<%=request.getParameter("id_pedido")%>" required />
      </p>
      <p>
        ID do Produto
        <input type="number" name="id_produto" min="1" required />
      </p>
      <p>
        Quantidade
        <input type="number" name="quantidade" min="1" value="1" required />
      </p>
      <p>
        Desconto unitario (R$)
        <input type="number" name="desconto_unitario" step="0.01" min="0" value="0.00" required />
      </p>
      <p>Preco, SKU e descricao serao copiados do cadastro do produto.</p>
      <button type="submit">Adicionar produto</button>
    </form>
    <p><a href="cadastrar.html">Voltar</a></p>
  </body>
</html>
