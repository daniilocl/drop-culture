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
        <title>Drop Culture - Consulta de Produto</title>
    </head>
    <body>
        <h2>Controle de Produtos (CONSULTAR)</h2>

        <%
            try {
                int id = Integer.parseInt(request.getParameter("id_produto"));

                if (id <= 0) {
                    out.println("<b>ID inválido!</b>");
                } else {
                    ProdutoDAO dao = new ProdutoDAO();
                    Produto prod = dao.consultarId(id);

                    if (prod != null) {
                        out.println("<b>Produto encontrado!!!</b><br><br>");
                        out.println("ID: " + prod.getId_produto() + "<br>");
                        out.println("Categoria: " + prod.getId_categoria() + "<br>");
                        out.println("SKU: " + escapar(prod.getSku()) + "<br>");
                        out.println("Nome: " + escapar(prod.getNome()) + "<br>");
                        out.println("Marca: " + escapar(prod.getMarca()) + "<br>");
                        out.println("Modelo: " + escapar(prod.getModelo()) + "<br>");
                        out.println("Tamanho BR: " + escapar(prod.getTamanho_br()) + "<br>");
                        out.println("Cor: " + escapar(prod.getCor()) + "<br>");
                        out.println("Descrição: " + escapar(prod.getDescricao()) + "<br>");
                        out.println("Preço: R$ " + prod.getPreco() + "<br>");
                        out.println("Estoque: " + prod.getEstoque() + "<br>");
                        out.println("Imagem URL: " + escapar(prod.getImagem_url()) + "<br>");
                        out.println("Ativo: " + prod.isAtivo() + "<br>");
                        out.println("Criado em: " + prod.getCriado_em() + "<br>");
                        out.println("Atualizado em: " + prod.getAtualizado_em() + "<br>");
                    } else {
                        out.println("<b>Produto não encontrado ou erro na consulta!</b>");
                    }
                }

            } catch (NumberFormatException ex) {
                out.println("<b>Informe um ID válido!</b>");

            } catch (Exception ex) {
                out.println("<b>Erro ao consultar o produto!</b>");
                System.out.println("Erro: " + ex);
            }
        %>

        <p><a href="consultar.html">Voltar</a></p>

    </body>
</html>