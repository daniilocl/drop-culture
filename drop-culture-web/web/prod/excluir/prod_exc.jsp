<%@page import="model.Produto"%>
<%@page import="model.DAO.ProdutoDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Drop Culture - Excluir Produto</title>
    </head>
    <body>
        <h2>Gerenciamento de Produtos (EXCLUIR)</h2>

        <%
            try {
                int id = Integer.parseInt(request.getParameter("id_produto"));

                ProdutoDAO prodDAO = new ProdutoDAO();
                Produto prod = prodDAO.consultarId(id);

                if (prod != null) {
        %>

        <p><b>Produto encontrado!</b></p>

        <p>ID: <%= prod.getId_produto()%></p>
        <p>SKU: <%= prod.getSku()%></p>
        <p>Nome: <%= prod.getNome()%></p>
        <p>Marca: <%= prod.getMarca()%></p>
        <p>Modelo: <%= prod.getModelo()%></p>
        <p>Tamanho BR: <%= prod.getTamanho_br()%></p>
        <p>Preço: R$ <%= prod.getPreco()%></p>
        <p>Estoque: <%= prod.getEstoque()%></p>

        <p><b>Tem certeza que deseja excluir este produto?</b></p>

        <form method="post" action="prod_exc_ctrl.jsp">

            <input type="hidden" name="id_produto"
                   value="<%= prod.getId_produto()%>">

            <input type="submit" value="Confirmar exclusão">

        </form>

        <%
                } else {
                    out.println("<br><b>Produto não encontrado!</b>");
                }

            } catch (Exception ex) {
                out.println("<br><b>Erro ao buscar o produto!</b>");
                System.out.println("Erro: " + ex);
            }
        %>

        <br><br>
        <a href="excluir.html">Voltar</a>

    </body>
</html>