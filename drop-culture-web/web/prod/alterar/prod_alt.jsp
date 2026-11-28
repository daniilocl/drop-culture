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
        <title>Drop Culture - Alterar Produto</title>
    </head>
    <body>
        <h2>Gerenciamento de Produtos (ALTERAR)</h2>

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

        <form method="post" action="prod_alt_ctrl.jsp">

            <p>ID do produto:
                <input type="number" name="id_produto"
                       value="<%= prod.getId_produto()%>" readonly>
            </p>

            <p>Categoria:
                <input type="number" name="id_categoria"
                       value="<%= prod.getId_categoria()%>" min="1" required>
            </p>

            <p>SKU:
                <input type="text" name="sku"
                       value="<%= escapar(prod.getSku())%>" maxlength="40" required>
            </p>

            <p>Nome:
                <input type="text" name="nome"
                       value="<%= escapar(prod.getNome())%>" maxlength="150" required>
            </p>

            <p>Marca:
                <input type="text" name="marca"
                       value="<%= escapar(prod.getMarca())%>" maxlength="100" required>
            </p>

            <p>Modelo:
                <input type="text" name="modelo"
                       value="<%= escapar(prod.getModelo())%>" maxlength="100" required>
            </p>

            <p>Tamanho BR:
                <input type="text" name="tamanho_br"
                       value="<%= escapar(prod.getTamanho_br())%>" maxlength="10" required>
            </p>

            <p>Cor:
                <input type="text" name="cor"
                       value="<%= escapar(prod.getCor())%>" maxlength="60">
            </p>

            <p>Descrição:
                <textarea name="descricao"><%= escapar(prod.getDescricao())%></textarea>
            </p>

            <p>Preço:
                <input type="number" name="preco"
                       value="<%= prod.getPreco()%>" step="0.01"
                       min="0" max="99999999.99" required>
            </p>

            <p>Estoque:
                <input type="number" name="estoque"
                       value="<%= prod.getEstoque()%>" min="0" required>
            </p>

            <p>Imagem URL:
                <input type="text" name="imagem_url"
                       value="<%= escapar(prod.getImagem_url())%>" maxlength="255">
            </p>

            <p>Ativo:
                <input type="checkbox" name="ativo"
                       <%= prod.isAtivo() ? "checked" : ""%>>
            </p>

            <p>
                <input type="submit" value="Alterar">
                <input type="reset" value="Restaurar">
            </p>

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

        <p><a href="alterar.html">Voltar</a></p>

    </body>
</html>