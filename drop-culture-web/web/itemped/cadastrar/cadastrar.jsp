<%--
    Document   : cadastrar
    Created on : 4 de dez. de 2026
    Author     : daniilocl
--%>

<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br">
  <head>
    <meta charset="UTF-8" />
    <title>Drop Culture - Adicionar Item ao Pedido</title>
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
        <h1>Adicionar Item ao Pedido</h1>
      </div>
      <div class="card crud-panel"><div class="card-body">
    <form method="post" action="item_cad.jsp">
      <div class="row g-3">
<div class="col-12 col-md-6 mb-3"><label class="form-label" for="id_pedido">ID do Pedido</label>
        <input class="form-control" id="id_pedido" type="number" name="id_pedido" min="1" value="<%= request.getParameter("id_pedido") == null ? "" : request.getParameter("id_pedido").replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %>" required />
      </div>
      <div class="col-12 col-md-6 mb-3"><label class="form-label" for="id_produto">ID do Produto</label>
        <input class="form-control" id="id_produto" type="number" name="id_produto" min="1" required />
      </div>
      <div class="col-12 col-md-6 mb-3"><label class="form-label" for="quantidade">Quantidade</label>
        <input class="form-control" id="quantidade" type="number" name="quantidade" min="1" value="1" required />
      </div>
      <div class="col-12 col-md-6 mb-3"><label class="form-label" for="desconto_unitario">Desconto unitario (R$)</label>
        <input class="form-control" id="desconto_unitario" type="number" name="desconto_unitario" step="0.01" min="0" value="0.00" required />
      </div>
      </div>
<p>Preco, SKU e descricao serao copiados do cadastro do produto.</p>
      <button type="submit" class="btn btn-primary">Adicionar produto</button>
    </form>
    <p><a class="btn btn-outline-secondary" href="cadastrar.html">Voltar</a></p>
      </div></div>
    </main>
  </body>
</html>
