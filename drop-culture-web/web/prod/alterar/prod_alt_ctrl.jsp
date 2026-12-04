<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Produto"%>
<%@page import="model.DAO.ProdutoDAO"%>

<!DOCTYPE html>
<html lang="pt-br">
    <head>
        <meta charset="UTF-8">
        <title>Drop Culture - Alteração de Produto</title>
    </head>
    <body>
        <h2>Controle de Produtos (ALTERAR)</h2>

        <%
            request.setCharacterEncoding("UTF-8");

            try {
                if (!"POST".equals(request.getMethod())) {
                    out.println("<b>Operação inválida!</b>");
                } else {
                    Produto prod = new Produto();

                    prod.setId_produto(Integer.parseInt(request.getParameter("id_produto")));
                    prod.setId_categoria(Integer.parseInt(request.getParameter("id_categoria")));
                    prod.setSku(request.getParameter("sku"));
                    prod.setNome(request.getParameter("nome"));
                    prod.setMarca(request.getParameter("marca"));
                    prod.setModelo(request.getParameter("modelo"));
                    prod.setTamanho_br(request.getParameter("tamanho_br"));
                    prod.setCor(request.getParameter("cor"));
                    prod.setDescricao(request.getParameter("descricao"));
                    prod.setPreco(Double.parseDouble(request.getParameter("preco")));
                    prod.setEstoque(Integer.parseInt(request.getParameter("estoque")));
                    prod.setImagem_url(request.getParameter("imagem_url"));
                    prod.setAtivo(request.getParameter("ativo") != null);

                    // Verifica se os campos obrigatórios foram preenchidos
                    if (prod.getSku() == null || prod.getSku().trim().isEmpty()
                            || prod.getNome() == null || prod.getNome().trim().isEmpty()
                            || prod.getMarca() == null || prod.getMarca().trim().isEmpty()
                            || prod.getModelo() == null || prod.getModelo().trim().isEmpty()
                            || prod.getTamanho_br() == null || prod.getTamanho_br().trim().isEmpty()) {

                        out.println("<b>Preencha todos os campos obrigatórios!</b>");

                    // Confere os limites de caracteres do banco
                    } else if (prod.getSku().length() > 40
                            || prod.getNome().length() > 150
                            || prod.getMarca().length() > 100
                            || prod.getModelo().length() > 100
                            || prod.getTamanho_br().length() > 10
                            || (prod.getCor() != null && prod.getCor().length() > 60)
                            || (prod.getImagem_url() != null && prod.getImagem_url().length() > 255)) {

                        out.println("<b>Um dos campos ultrapassou o limite de caracteres!</b>");

                    } else if (prod.getId_produto() <= 0 || prod.getId_categoria() <= 0) {

                        out.println("<b>ID do produto ou categoria inválido!</b>");

                    } else if (!Double.isFinite(prod.getPreco())
                            || prod.getPreco() < 0
                            || prod.getPreco() > 99999999.99
                            || prod.getEstoque() < 0) {

                        out.println("<b>Preço ou estoque inválido!</b>");

                    } else {
                        ProdutoDAO dao = new ProdutoDAO();

                        if (dao.alterar(prod)) {
                            out.println("<b>Produto alterado com sucesso!!!</b>");
                        } else {
                            out.println("<b>Erro ao alterar o produto!</b>");
                        }
                    }
                }

            } catch (Exception ex) {
                out.println("<b>Erro na alteração do produto!</b>");
                System.out.println("Erro: " + ex);
            }
        %>

        <p><a href="alterar.html">Voltar</a></p>

    </body>
</html>