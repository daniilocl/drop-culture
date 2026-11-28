<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.DAO.ProdutoDAO"%>

<!DOCTYPE html>
<html lang="pt-br">
    <head>
        <meta charset="UTF-8">
        <title>Drop Culture - Exclusão de Produto</title>
    </head>
    <body>
        <h2>Controle de Produtos (EXCLUIR)</h2>

        <%
            try {
                if (!"POST".equals(request.getMethod())) {
                    out.println("<b>Operação inválida!</b>");
                } else {
                    int id = Integer.parseInt(request.getParameter("id_produto"));

                    if (id <= 0) {
                        out.println("<b>ID inválido!</b>");
                    } else {
                        ProdutoDAO dao = new ProdutoDAO();

                        if (dao.excluir(id)) {
                            out.println("<b>Produto excluído com sucesso!!!</b>");
                        } else {
                            out.println("<b>Não foi possível excluir o produto!</b>");
                            out.println("<p>Verifique se o produto existe ou se está vinculado a algum pedido.</p>");
                        }
                    }
                }

            } catch (NumberFormatException ex) {
                out.println("<b>Informe um ID válido!</b>");

            } catch (Exception ex) {
                out.println("<b>Erro na exclusão do produto!</b>");
                System.out.println("Erro: " + ex);
            }
        %>

        <p><a href="excluir.html">Voltar</a></p>

        <p><a href="../consulta_geral/prod_cons_geral.jsp">Consultar produtos</a></p>

    </body>
</html>