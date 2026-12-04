<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Produto"%>
<%@page import="model.DAO.ProdutoDAO"%>
<%@page import="java.util.List"%>

<%!
    // Evita que os textos sejam interpretados como código HTML
    public String escapar(String texto) {
        if (texto == null) {
            return "";
        }

        return texto.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>

<!DOCTYPE html>
<html lang="pt-br">
    <head>
        <meta charset="UTF-8">
        <title>Drop Culture - Consulta Geral</title>
    </head>
    <body>
        <h2>Gerenciamento de Produtos (CONSULTA GERAL)</h2>

        <%
            try {
                ProdutoDAO dao = new ProdutoDAO();
                List<Produto> lstProd = dao.consultarGeral();

                if (lstProd == null) {
                    out.println("<b>Erro ao consultar os produtos!</b>");
                } else if (lstProd.isEmpty()) {
                    out.println("<b>Nenhum produto cadastrado!</b>");
                } else {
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
                for (Produto prod : lstProd) {
            %>

            <tr>
                <td><%= prod.getId_produto()%></td>
                <td><%= prod.getId_categoria()%></td>
                <td><%= escapar(prod.getSku())%></td>
                <td><%= escapar(prod.getNome())%></td>
                <td><%= escapar(prod.getMarca())%></td>
                <td><%= escapar(prod.getModelo())%></td>
                <td><%= escapar(prod.getTamanho_br())%></td>
                <td><%= escapar(prod.getCor())%></td>
                <td><%= escapar(prod.getDescricao())%></td>
                <td>R$ <%= prod.getPreco()%></td>
                <td><%= prod.getEstoque()%></td>
                <td><%= escapar(prod.getImagem_url())%></td>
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
                }
            } catch (Exception ex) {
                out.println("<b>Erro na consulta geral!</b>");
                System.out.println("Erro: " + ex);
            }
        %>

        <p><a href="../cadastrar/cadastrar.html">Cadastrar produto</a></p>

    </body>
</html>