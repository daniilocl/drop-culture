<%-- 
    Document   : vend_cons_id_alt
    Created on : 3 de dez. de 2026
    Author     : Gabriel / Gustavo Silva
--%>

<%@page import="java.text.SimpleDateFormat"%>
<%@page import="model.Vendedor"%>
<%@page import="model.DAO.VendedorDAO"%>
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Drop Culture - Alterar Vendedor</title>
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&display=swap" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="../../css/crud.css" rel="stylesheet">
    </head>
    <body>
        <main class="container-fluid crud-container px-0">
        <div class="crud-heading"><span class="crud-label">DROP CULTURE / VENDEDORES</span><h1>Alterar vendedor.</h1></div>
        <div class="card crud-panel"><div class="card-body">
        <%
            request.setCharacterEncoding("UTF-8");

            int id = Integer.parseInt(request.getParameter("id"));

            VendedorDAO vendDAO = new VendedorDAO();
            Vendedor vend = vendDAO.consultarId(id);

            if (vend == null || vend.getId_vendedor() == 0) {
                out.println("<div class=\"alert alert-warning\" role=\"alert\">Vendedor Não encontrado!!!</div>");
            } else {
                out.println("<div class=\"alert alert-success\" role=\"alert\">Vendedor Localizado!</div>");
                String dataAdmStr = "";
                if (vend.getData_admissao() != null) {
                    dataAdmStr = new SimpleDateFormat("yyyy-MM-dd").format(vend.getData_admissao());
                }
        %>
                <form method="post" action="vend_alt.jsp">
            <div class="row g-4">
                    <div class="col-12 col-md-6"><label class="form-label" for="id">Identificador</label><input class="form-control" id="id" type="number" name="id" value="<%=vend.getId_vendedor()%>" readonly="true"></div>
                    <div class="col-12 col-md-6"><label class="form-label" for="nome">Nome</label><input class="form-control" id="nome" type="text" name="nome" value="<%=vend.getNome() == null ? "" : String.valueOf(vend.getNome()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;")%>" required></div>
                    <div class="col-12 col-md-6"><label class="form-label" for="sobrenome">Sobrenome</label><input class="form-control" id="sobrenome" type="text" name="sobrenome" value="<%=vend.getSobrenome() == null ? "" : String.valueOf(vend.getSobrenome()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;")%>" required></div>
                    <div class="col-12 col-md-6"><label class="form-label" for="email">E-mail</label><input class="form-control" id="email" type="email" name="email" value="<%=vend.getEmail() == null ? "" : String.valueOf(vend.getEmail()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;")%>" required></div>
                    <div class="col-12 col-md-6"><label class="form-label" for="telefone">Telefone</label><input class="form-control" id="telefone" type="text" name="telefone" value="<%=vend.getTelefone() == null ? "" : String.valueOf(vend.getTelefone()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;")%>"></div>
                    <div class="col-12 col-md-6"><label class="form-label" for="matricula">Matrícula</label><input class="form-control" id="matricula" type="text" name="matricula" value="<%=vend.getMatricula() == null ? "" : String.valueOf(vend.getMatricula()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;")%>" required></div>
                    <div class="col-12 col-md-6"><label class="form-label" for="cargo">Cargo</label><input class="form-control" id="cargo" type="text" name="cargo" value="<%=vend.getCargo() == null ? "" : String.valueOf(vend.getCargo()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;")%>"></div>
                    <div class="col-12 col-md-6"><label class="form-label" for="data_admissao">Data de admissão</label><input class="form-control" id="data_admissao" type="date" name="data_admissao" value="<%=dataAdmStr%>"></div>
                    <div class="col-12 col-md-6"><label class="form-label" for="turno">Turno</label><input class="form-control" id="turno" type="text" name="turno" value="<%=vend.getTurno() == null ? "" : String.valueOf(vend.getTurno()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;")%>"></div>
                    <div class="col-12"><div class="form-check form-switch"><input class="form-check-input" id="ativo" type="checkbox" name="ativo" value="true" <%=vend.isAtivo() ? "checked" : ""%>><label class="form-check-label" for="ativo">Ativo</label></div></div>
                    <div class="col-12 col-md-6"><label class="form-label" for="observacoes">Observações</label><input class="form-control" id="observacoes" type="text" name="observacoes" value="<%=vend.getObservacoes() == null ? "" : String.valueOf(vend.getObservacoes()).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;")%>"></div>
                    </div><div class="crud-actions d-flex flex-wrap gap-3"><input class="btn btn-primary" type="submit" value="Alterar">
                        <input class="btn btn-outline-secondary" type="reset" value="Limpar">
                    </div>
                </form>
        <%
            }
        %>
        <br>
        <a class="btn btn-outline-secondary mt-3" href="alterar.html">Voltar</a>
        </div></div>
        </main>
    </body>
</html>
