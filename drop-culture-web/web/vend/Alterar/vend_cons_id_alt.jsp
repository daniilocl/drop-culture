<%-- 
    Document   : vend_cons_id_alt
    Created on : 3 de dez. de 2026
    Author     : Gabriel / Gustavo Silva
--%>

<%@page import="java.text.SimpleDateFormat"%>
<%@page import="model.Vendedor"%>
<%@page import="model.DAO.VendedorDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Drop Culture - Alterar Vendedor</title>
    </head>
    <body>
        <h2>Gerenciamento de Vendedores (CRTL) - Consultar Id para Alterar</h2>
        <%
            request.setCharacterEncoding("UTF-8");

            int id = Integer.parseInt(request.getParameter("id"));

            VendedorDAO vendDAO = new VendedorDAO();
            Vendedor vend = vendDAO.consultarId(id);

            if (vend == null || vend.getId_vendedor() == 0) {
                out.println("<br> <b>Vendedor Não encontrado!!!</b> ");
            } else {
                out.println("<br> Vendedor Localizado! ");
                String dataAdmStr = "";
                if (vend.getData_admissao() != null) {
                    dataAdmStr = new SimpleDateFormat("yyyy-MM-dd").format(vend.getData_admissao());
                }
        %>
                <form method="post" action="vend_alt.jsp">
                    <p>Identificador <input type="number" name="id" value="<%=vend.getId_vendedor()%>" readonly="true"></p>
                    <p>Nome <input type="text" name="nome" value="<%=vend.getNome()%>" required></p>
                    <p>Sobrenome <input type="text" name="sobrenome" value="<%=vend.getSobrenome()%>" required></p>
                    <p>E-mail <input type="email" name="email" value="<%=vend.getEmail()%>" required></p>
                    <p>Telefone <input type="text" name="telefone" value="<%=vend.getTelefone() != null ? vend.getTelefone() : ""%>"></p>
                    <p>Matrícula <input type="text" name="matricula" value="<%=vend.getMatricula()%>" required></p>
                    <p>Cargo <input type="text" name="cargo" value="<%=vend.getCargo() != null ? vend.getCargo() : ""%>"></p>
                    <p>Data de admissão <input type="date" name="data_admissao" value="<%=dataAdmStr%>"></p>
                    <p>Turno <input type="text" name="turno" value="<%=vend.getTurno() != null ? vend.getTurno() : ""%>"></p>
                    <p>Ativo <input type="checkbox" name="ativo" value="true" <%=vend.isAtivo() ? "checked" : ""%>></p>
                    <p>Observações <input type="text" name="observacoes" value="<%=vend.getObservacoes() != null ? vend.getObservacoes() : ""%>"></p>
                    <p>
                        <input type="submit" value="Alterar">
                        <input type="reset" value="Limpar">
                    </p>
                </form>
        <%
            }
        %>
        <br>
        <a href="alterar.html">Voltar</a>
    </body>
</html>