<%@page import="model.DAO.ProdutoDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br">
    <head>
        <meta charset="UTF-8">
        <title>Drop Culture - Excluir</title>
    </head>
    <body>
        <h2>Controle de Produtos (EXCLUIR)</h2>
        <%
            try {
                if ("POST".equals(request.getMethod())) {
                    int id = Integer.parseInt(request.getParameter("id_produto"));
                    ProdutoDAO prodDAO = new ProdutoDAO();
                    if (prodDAO.excluir(id) == true) {
                        out.println("<b>Produto excluído com sucesso!!!</b>");
                    } else {
                        out.println("<b>Produto NÃO excluído!</b>");
                        out.println("<p>Verifique se o produto existe ou se está vinculado a algum pedido.</p>");
                    }
                } else {
                    out.println("<b>Operação inválida!</b>");
                }
            } catch (Exception ex) {
                out.println("<b>Erro na exclusão do produto!</b>");
                System.out.println("Erro: " + ex);
            }
        %>
        <p><a href="../consulta_geral/prod_cons_geral.jsp">Consultar produtos</a></p>
        <p><a href="excluir.html">Voltar</a></p>
    </body>
</html>
