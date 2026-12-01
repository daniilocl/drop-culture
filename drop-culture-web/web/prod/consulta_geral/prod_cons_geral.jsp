<%@page import="java.util.List"%>
<%@page import="model.Produto"%>
<%@page import="model.DAO.ProdutoDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Drop Culture - Consulta Geral</title>
    </head>
    <body>
        <h2>Gerenciamento de Produtos (CONSULTA GERAL)</h2>

        <%
            ProdutoDAO prodDAO = new ProdutoDAO();
            List<Produto> lstProd = prodDAO.consultarGeral();

            if (lstProd != null && lstProd.size() > 0) {
        %>

        <table border="1">
            <tr>
                <th>ID</th>
                <th>Categoria</th>
                <th>SKU</th>
                <th>Nome</th>
                <th>Marca</th>
                <th>Modelo</th>
                <th>Tamanho BR</th>
                <th>Cor</th>
                <th>Descrição</th>
                <th>Preço</th>
                <th>Estoque</th>
                <th>Imagem URL</th>
                <th>Ativo</th>
                <th>Criado em</th>
                <th>Atualizado em</th>
            </tr>

            <%
                for (int i = 0; i < lstProd.size(); i++) {
                    Produto prod = lstProd.get(i);
            %>

            <tr>
                <td><%= prod.getId_produto()%></td>
                <td><%= prod.getId_categoria()%></td>
                <td><%= prod.getSku()%></td>
                <td><%= prod.getNome()%></td>
                <td><%= prod.getMarca()%></td>
                <td><%= prod.getModelo()%></td>
                <td><%= prod.getTamanho_br()%></td>
                <td><%= prod.getCor()%></td>
                <td><%= prod.getDescricao()%></td>
                <td>R$ <%= prod.getPreco()%></td>
                <td><%= prod.getEstoque()%></td>
                <td><%= prod.getImagem_url()%></td>
                <td><%= prod.isAtivo()%></td>
                <td><%= prod.getCriado_em()%></td>
                <td><%= prod.getAtualizado_em()%></td>
            </tr>

            <%
                }
            %>

        </table>

        <p>Total de produtos: <%= lstProd.size()%></p>

        <%
            } else {
                out.println("<br><b>Nenhum produto encontrado ou erro na consulta!</b>");
            }
        %>

        <br><br>
        <a href="../cadastrar/cadastrar.html">Cadastrar produto</a>

    </body>
</html>