<%@page import="model.Produto"%>
<%@page import="model.DAO.ProdutoDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br">
    <head>
        <meta charset="UTF-8">
        <title>Drop Culture - Cadastrar</title>
    </head>
    <body>
        <h2>Controle de Produtos (CADASTRAR)</h2>
        <%
            request.setCharacterEncoding("UTF-8");
            try {
                if ("POST".equals(request.getMethod())) {
                    Produto prod = new Produto(
                        0,
                        Integer.parseInt(request.getParameter("id_categoria")),
                        request.getParameter("sku"),
                        request.getParameter("nome"),
                        request.getParameter("marca"),
                        request.getParameter("modelo"),
                        request.getParameter("tamanho_br"),
                        request.getParameter("cor"),
                        request.getParameter("descricao"),
                        Double.parseDouble(request.getParameter("preco")),
                        Integer.parseInt(request.getParameter("estoque")),
                        request.getParameter("imagem_url"),
                        request.getParameter("ativo") != null,
                        null,
                        null
                    );
                    ProdutoDAO prodDAO = new ProdutoDAO();
                    if (prodDAO.cadastrar(prod) == true) {
                        out.println("<b>Produto inserido com sucesso!!!</b>");
                    } else {
                        out.println("<b>Produto NÃO cadastrado! Verifique os dados informados.</b>");
                    }
                } else {
                    out.println("<b>Operação inválida!</b>");
                }
            } catch (Exception ex) {
                out.println("<b>Erro ao processar o produto!</b>");
                System.out.println("Erro: " + ex);
            }
        %>
        <p><a href="cadastrar.html">Voltar</a></p>
    </body>
</html>
