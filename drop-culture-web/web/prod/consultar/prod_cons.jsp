<%@page import="model.Produto"%>
<%@page import="model.DAO.ProdutoDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Drop Culture - Consultar Produto</title>
    </head>
    <body>
        <h2>Controle de Produtos (CONSULTAR)</h2>

        <%
            int id = Integer.parseInt(request.getParameter("id_produto"));

            ProdutoDAO prodDAO = new ProdutoDAO();
            Produto prod = prodDAO.consultarId(id);

            if (prod != null) {
                out.println("<br><b>Produto encontrado!!!</b><br>");
                out.println("<br><b>ID:</b> " + prod.getId_produto());
                out.println("<br><b>Categoria:</b> " + prod.getId_categoria());
                out.println("<br><b>SKU:</b> " + prod.getSku());
                out.println("<br><b>Nome:</b> " + prod.getNome());
                out.println("<br><b>Marca:</b> " + prod.getMarca());
                out.println("<br><b>Modelo:</b> " + prod.getModelo());
                out.println("<br><b>Tamanho BR:</b> " + prod.getTamanho_br());
                out.println("<br><b>Cor:</b> " + prod.getCor());
                out.println("<br><b>Descrição:</b> " + prod.getDescricao());
                out.println("<br><b>Preço:</b> R$ " + prod.getPreco());
                out.println("<br><b>Estoque:</b> " + prod.getEstoque());
                out.println("<br><b>Imagem URL:</b> " + prod.getImagem_url());
                out.println("<br><b>Ativo:</b> " + prod.isAtivo());
                out.println("<br><b>Criado em:</b> " + prod.getCriado_em());
                out.println("<br><b>Atualizado em:</b> " + prod.getAtualizado_em());
            } else {
                out.println("<br><b>Produto não encontrado!</b>");
            }
        %>

        <br><br>
        <a href="consultar.html">Voltar</a>
    </body>
</html>