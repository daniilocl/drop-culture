<%-- 
    Document   : cli_cad
    Created on : 30 de nov. de 2026, 21:01:59
    Author     : natha
--%>

<%@page import="model.Cliente"%>
<%@page import="model.DAO.ClienteDAO"%>
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Drop Culture - Resultado do cadastro</title>
    <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="../../css/crud.css" rel="stylesheet">
</head>
<body>
    <main class="container-fluid crud-container px-0">
        <div class="crud-heading">
            <span class="crud-label">DROP CULTURE / CLIENTES</span>
            <h1>Resultado do cadastro.</h1>
            <p>Acompanhe o retorno da operação.</p>
        </div>
        <div class="card crud-panel">
            <div class="card-body">
<%
    request.setCharacterEncoding("UTF-8");
    if ("POST".equals(request.getMethod())) {
        try {
Cliente cli = new Cliente(
                        0,
                        request.getParameter("nome"),
                        request.getParameter("sobrenome"),
                        request.getParameter("email"),
                        request.getParameter("telefone"),
                        request.getParameter("cpf"),
                        request.getParameter("cep"),
                        request.getParameter("logradouro"),
                        request.getParameter("numero"),
                        request.getParameter("complemento"),
                        request.getParameter("bairro"),
                        request.getParameter("cidade"),
                        request.getParameter("uf"),
                        request.getParameter("ativo") != null,
                        null,
                        null
                );

                
                ClienteDAO cliDAO = new ClienteDAO();
            if (cliDAO.cadastrar(cli)) {
%>
<div class="alert alert-success" role="alert">Cliente cadastrado com sucesso!</div>
<%          } else { %>
<div class="alert alert-danger" role="alert">Cliente não cadastrado. Verifique os dados informados.</div>
<%          }
        } catch (Exception ex) {
            System.out.println("Erro: " + ex);
%>
<div class="alert alert-danger" role="alert">Não foi possível concluir a operação.</div>
<%      }
    } else { %>
<div class="alert alert-warning" role="alert">Operação inválida.</div>
<%  } %>
<div class="crud-actions d-flex flex-wrap gap-3"><a class="btn btn-outline-secondary" href="index.html">Voltar</a>
<a class="btn btn-outline-secondary" href="../consulta_geral/cli_cons_geral.jsp">Listar clientes</a></div>
            </div>
        </div>
    </main>
</body>
</html>
