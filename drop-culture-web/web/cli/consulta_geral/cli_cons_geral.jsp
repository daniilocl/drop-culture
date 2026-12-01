<%-- 
    Document   : consulta_geral
    Created on : 30 de nov. de 2026, 22:35:26
    Author     : natha
--%>

<%-- 
    Document   : cli_cons_geral
--%>

<%@page import="model.Cliente"%>
<%@page import="model.DAO.ClienteDAO"%>
<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Cadastro de Clientes</title>
    </head>
    <body>

            <h2>Cadastro de Clientes - Consultar Geral</h2>
            <%
                request.setCharacterEncoding("UTF-8");

                //Consultar Geral
                ClienteDAO cliDAO = new ClienteDAO();

                // Instância obj.
                List<Cliente> lstCli = new ArrayList<>();
                lstCli = cliDAO.consultarGeral();

                out.println("<br> <b>Lista Simples Geral (Registros)</b> ");

                int nreg=0;
                for(int i=0; i<=lstCli.size()-1 ;i++){
                    out.println("<br><br> <b>#</b> " + (i+1));
                    out.println("<br> <b>Identificador.....:</b> " + lstCli.get(i).getCod());
                    out.println("<br> <b>Nome.............:</b> " + lstCli.get(i).getNome());
                    out.println("<br> <b>Sobrenome.......:</b> " + lstCli.get(i).getSobrenome());
                    out.println("<br> <b>E-mail..........:</b> " + lstCli.get(i).getEmail());
                    out.println("<br> <b>Telefone........:</b> " + lstCli.get(i).getTelefone());
                    out.println("<br> <b>CPF.............:</b> " + lstCli.get(i).getCpf());
                    out.println("<br> <b>CEP.............:</b> " + lstCli.get(i).getCep());
                    out.println("<br> <b>Logradouro......:</b> " + lstCli.get(i).getLogradouro());
                    out.println("<br> <b>Número..........:</b> " + lstCli.get(i).getNumero());
                    out.println("<br> <b>Complemento....:</b> " + lstCli.get(i).getComplemento());
                    out.println("<br> <b>Bairro..........:</b> " + lstCli.get(i).getBairro());
                    out.println("<br> <b>Cidade..........:</b> " + lstCli.get(i).getCidade());
                    out.println("<br> <b>UF..............:</b> " + lstCli.get(i).getUf());
                    out.println("<br> <b>Ativo...........:</b> " + lstCli.get(i).getAtivo());
                    nreg++;
                }

                out.println("<br><br> <b>Total de Registros</b>: " + nreg);
            %>

    </body>
</html>