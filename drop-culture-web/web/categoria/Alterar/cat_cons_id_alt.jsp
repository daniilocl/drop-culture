<%-- 
    Document   : cat_cons_id_alt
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
        <title>Drop Culture - Alterar Categoria</title>
    </head>
    <body>
        <h2>Gerenciamento de Categorias (CRTL) - Consultar Id para Alterar</h2>
        <%
            request.setCharacterEncoding("UTF-8");

            int id = Integer.parseInt(request.getParameter("id"));

            CategoriaDAO catDAO = new CategoriaDAO();
            Categoria cat = catDAO.consultarId(id);

            if (cat == null || cat.getId() == 0) {
                out.println("<br> <b>Categoria Não encontrada!!!</b> ");
            } else {
                out.println("<br> Categoria Localizada! ");
        %>
                <form method="post" action="cat_alt.jsp">
                    <p>Identificador <input type="number" name="id" value="<%=cat.getId()%>" readonly="true"></p>
                    <p>Nome <input type="text" name="nome" value="<%=cat.getNome()%>" required></p>
                    <p>Slug <input type="text" name="slug" value="<%=cat.getSlug()%>" required></p>
                    <p>Descrição <input type="text" name="descricao" value="<%=cat.getDesc() != null ? cat.getDesc() : ""%>"></p>
                    <p>Público-alvo <input type="text" name="publ_alvo" value="<%=cat.getPubl_alvo() != null ? cat.getPubl_alvo() : ""%>"></p>
                    <p>Estilo <input type="text" name="estilo" value="<%=cat.getEstilo() != null ? cat.getEstilo() : ""%>"></p>
                    <p>Imagem URL <input type="text" name="img_url" value="<%=cat.getImg_url() != null ? cat.getImg_url() : ""%>"></p>
                    <p>Ativa <input type="checkbox" name="ativa" value="true" <%=cat.isAtiva() ? "checked" : ""%>></p>
                    <p>Ordem de exibição <input type="number" name="ordem_exib" value="<%=cat.getOrdem_exib()%>"></p>
                    <p>
                        <input type="submit" value="Alterar">
                        <input type="reset" value="Limpar">
                    </p>
                </form>
        <%
            }
        %>
        <br>
        <a href="index.html">Voltar</a>
    </body>
</html>