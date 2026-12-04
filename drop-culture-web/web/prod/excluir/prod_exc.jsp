<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Produto"%>
<%@page import="model.DAO.ProdutoDAO"%>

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
        <title>Drop Culture - Excluir Produto</title>
    </head>
    <body>
        <h2>Gerenciamento de Produtos (EXCLUIR)</h2>

        <%
            try {
                int id = Integer.parseInt(request.getParameter("id_produto"));

                if (id <= 0) {
                    out.println("<b>ID inválido!</b>");
                } else {
                    ProdutoDAO dao = new ProdutoDAO();
                    Produto prod = dao.consultarId(id);

                    if (prod != null) {
        %>

        <p><b>Produto encontrado!</b></p>

        <p>ID: <%= prod.getId_produto()%></p>
        <p>SKU: <%= escapar(prod.getSku())%></p>
        <p>Nome: <%= escapar(prod.getNome())%></p>
        <p>Marca: <%= escapar(prod.getMarca())%></p>
        <p>Modelo: <%= escapar(prod.getModelo())%></p>
        <p>Tamanho BR: <%= escapar(prod.getTamanho_br())%></p>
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
                        out.println("<b>Produto não encontrado ou erro na consulta!</b>");
                    }
                }

            } catch (NumberFormatException ex) {
                out.println("<b>Informe um ID válido!</b>");

            } catch (Exception ex) {
                out.println("<b>Erro ao buscar o produto!</b>");
                System.out.println("Erro: " + ex);
            }
        %>

        <p><a href="excluir.html">Voltar</a></p>

    </body>
</html>