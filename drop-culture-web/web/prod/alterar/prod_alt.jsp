<%@page import="model.Produto"%>
<%@page import="model.DAO.ProdutoDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Drop Culture - Alterar Produto</title>
    </head>
    <body>
        <h2>Gerenciamento de Produtos (ALTERAR)</h2>

        <%
            try {
                int id = Integer.parseInt(request.getParameter("id_produto"));

                ProdutoDAO prodDAO = new ProdutoDAO();
                Produto prod = prodDAO.consultarId(id);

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
                       value="<%= prod.getSku()%>" maxlength="40" required>
            </p>

            <p>Nome:
                <input type="text" name="nome"
                       value="<%= prod.getNome()%>" maxlength="150" required>
            </p>

            <p>Marca:
                <input type="text" name="marca"
                       value="<%= prod.getMarca()%>" maxlength="100" required>
            </p>

            <p>Modelo:
                <input type="text" name="modelo"
                       value="<%= prod.getModelo()%>" maxlength="100" required>
            </p>

            <p>Tamanho BR:
                <input type="text" name="tamanho_br"
                       value="<%= prod.getTamanho_br()%>" maxlength="10" required>
            </p>

            <p>Cor:
                <input type="text" name="cor"
                       value="<%= prod.getCor() == null ? "" : prod.getCor()%>"
                       maxlength="60">
            </p>

            <p>Descrição:
                <textarea name="descricao"><%= prod.getDescricao() == null ? "" : prod.getDescricao()%></textarea>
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
                       value="<%= prod.getImagem_url() == null ? "" : prod.getImagem_url()%>"
                       maxlength="255">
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
                    out.println("<br><b>Produto não encontrado!</b>");
                }

            } catch (Exception ex) {
                out.println("<br><b>Erro ao buscar o produto!</b>");
                System.out.println("Erro: " + ex);
            }
        %>

        <br><br>
        <a href="alterar.html">Voltar</a>

    </body>
</html>