<%-- 
    Document   : cat_cons_geral
    Created on : 30 de nov. de 2026
    Author     : Gustavo Silva
--%>

<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
<%@page import="model.Categoria"%>
<%@page import="model.DAO.CategoriaDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Drop Culture - Consulta Geral de Categorias</title>
    </head>
    <body>
        <h2>Gerenciamento de Categorias (CRTL) - Consultar Geral</h2>
        <%
            request.setCharacterEncoding("UTF-8");

            CategoriaDAO catDAO = new CategoriaDAO();
            List<Categoria> lstCat = catDAO.consultarGeral();

            out.println("<br> <b>Lista Simples Geral (Registros)</b> ");

            int nreg = 0;
            if (lstCat != null) {
                for (int i = 0; i <= lstCat.size() - 1; i++) {
                    out.println("<br><br> <b>#</b> " + (i + 1));
                    out.println("<br> <b>Identificador.....:</b> " + lstCat.get(i).getId());
                    out.println("<br> <b>Nome.............:</b> " + lstCat.get(i).getNome());
                    out.println("<br> <b>Slug.............:</b> " + lstCat.get(i).getSlug());
                    out.println("<br> <b>Descrição........:</b> " + lstCat.get(i).getDesc());
                    out.println("<br> <b>Público-alvo.....:</b> " + lstCat.get(i).getPubl_alvo());
                    out.println("<br> <b>Estilo...........:</b> " + lstCat.get(i).getEstilo());
                    out.println("<br> <b>Imagem URL.......:</b> " + lstCat.get(i).getImg_url());
                    out.println("<br> <b>Ativa............:</b> " + lstCat.get(i).isAtiva());
                    out.println("<br> <b>Ordem exibição...:</b> " + lstCat.get(i).getOrdem_exib());
                    nreg++;
                }
            }

            out.println("<br><br> <b>Total de Registros</b>: " + nreg);
        %>
        <br><br>
        <a href="../index.html">Voltar</a>
    </body>
</html>