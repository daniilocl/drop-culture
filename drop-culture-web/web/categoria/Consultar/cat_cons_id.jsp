<%-- 
    Document   : cat_cons_id
    Created on : 30 de nov. de 2026
    Author     : Gustavo Silva
--%>

<%@page import="model.Categoria"%>
<%@page import="model.DAO.CategoriaDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Drop Culture - Consultar Categoria</title>
    </head>
    <body>
        <h2>Gerenciamento de Categorias (CRTL) - Consultar Id</h2>
        <%
            request.setCharacterEncoding("UTF-8");

            int id = Integer.parseInt(request.getParameter("id"));

            CategoriaDAO catDAO = new CategoriaDAO();
            Categoria cat = catDAO.consultarId(id);

            if (cat == null || cat.getId() == 0) {
                out.println("<br> <b>Categoria Não encontrada!!!</b> ");
            } else {
                out.println("<br> Categoria Localizada! ");
                out.println("<br><br> <b>Identificador.....:</b> " + cat.getId());
                out.println("<br> <b>Nome.............:</b> " + cat.getNome());
                out.println("<br> <b>Slug.............:</b> " + cat.getSlug());
                out.println("<br> <b>Descrição........:</b> " + cat.getDesc());
                out.println("<br> <b>Público-alvo.....:</b> " + cat.getPubl_alvo());
                out.println("<br> <b>Estilo...........:</b> " + cat.getEstilo());
                out.println("<br> <b>Imagem URL.......:</b> " + cat.getImg_url());
                out.println("<br> <b>Ativa............:</b> " + cat.isAtiva());
                out.println("<br> <b>Ordem exibição...:</b> " + cat.getOrdem_exib());
            }
        %>
        <br><br>
        <a href="index.html">Voltar</a>
    </body>
</html>