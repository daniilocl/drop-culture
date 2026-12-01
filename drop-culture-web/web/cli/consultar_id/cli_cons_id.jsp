<%-- 
    Document   : consulta_geral
    Created on : 30 de nov. de 2026, 23:20:17
    Author     : natha
--%>

<%-- 
    Document   : cli_cons_geral
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Cliente"%>
<%@page import="model.DAO.ClienteDAO"%>

<%!
    // Evita que os textos sejam interpretados como código HTML
    public String escapar(String texto) {
        if (texto == null) {
            return "";
        }

        return texto.replace("&", "&")
                    .replace("<", "<")
                    .replace(">", ">")
                    .replace("\"", """)
                    .replace("'", "'");
    }
%>

<!DOCTYPE html>
<html lang="pt-br">
    <head>
        <meta charset="UTF-8">
        <title>Drop Culture - Consulta de Cliente</title>
    </head>
    <body>
        <h2>Controle de Clientes (CONSULTAR POR ID)</h2>

        <%
            try {
                int id = Integer.parseInt(request.getParameter("id_cliente"));

                if (id <= 0) {
                    out.println("<b>ID inválido!</b>");
                } else {
                    ClienteDAO dao = new ClienteDAO();
                    Cliente cli = dao.consultarId(id); // ajuste o nome do método se for diferente no seu DAO

                    if (cli != null) {
                        out.println("<b>Cliente encontrado!!!</b><br><br>");
                        out.println("ID: " + cli.getId_cliente() + "<br>");
                        out.println("Nome: " + escapar(cli.getNome()) + "<br>");
                        out.println("Sobrenome: " + escapar(cli.getSobrenome()) + "<br>");
                        out.println("E-mail: " + escapar(cli.getEmail()) + "<br>");
                        out.println("Telefone: " + escapar(cli.getTelefone()) + "<br>");
                        out.println("CPF: " + escapar(cli.getCpf()) + "<br>");
                        out.println("CEP: " + escapar(cli.getCep()) + "<br>");
                        out.println("Logradouro: " + escapar(cli.getLogradouro()) + "<br>");
                        out.println("Número: " + escapar(cli.getNumero()) + "<br>");
                        out.println("Complemento: " + escapar(cli.getComplemento()) + "<br>");
                        out.println("Bairro: " + escapar(cli.getBairro()) + "<br>");
                        out.println("Cidade: " + escapar(cli.getCidade()) + "<br>");
                        out.println("UF: " + escapar(cli.getUf()) + "<br>");
                        out.println("Ativo: " + cli.isAtivo() + "<br>");
                    } else {
                        out.println("<b>Cliente não encontrado ou erro na consulta!</b>");
                    }
                }

            } catch (NumberFormatException ex) {
                out.println("<b>Informe um ID válido!</b>");

            } catch (Exception ex) {
                out.println("<b>Erro ao consultar o cliente!</b>");
                System.out.println("Erro: " + ex);
            }
        %>

        <p><a href="index.html">Voltar</a></p>

    </body>
</html>