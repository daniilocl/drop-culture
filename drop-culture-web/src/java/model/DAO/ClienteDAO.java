/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model.DAO;

import model.Cliente;
import config.ConectaBanco;
import java.sql.*;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.List;
import model.Categoria;

/**
 *
 * @author natha
 */
public class ClienteDAO {
    
    public boolean cadastrar(Cliente p_cli) throws ClassNotFoundException {
        Connection conexao = null;
        
        try {
            conexao = ConectaBanco.conectar();
            String sql = "INSERT INTO cliente (nome, sobrenome, email, telefone, cpf, cep, logradouro,"
                    + "numero, complemento, bairro, cidade, uf, ativo, criado_em, atualizado_em) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            
            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setString(1, p_cli.getNome());
            pstm.setString(2, p_cli.getSobrenome());
            pstm.setString(3, p_cli.getEmail());
            pstm.setString(4, p_cli.getTelefone());
            pstm.setString(5, p_cli.getCpf());
            pstm.setString(6, p_cli.getCep());
            pstm.setString(7, p_cli.getLogradouro());
            pstm.setString(8, p_cli.getNumero());
            pstm.setString(9, p_cli.getComplemento());
            pstm.setString(10, p_cli.getBairro());
            pstm.setString(11, p_cli.getCidade());
            pstm.setString(12, p_cli.getUf());
            pstm.setBoolean(13, p_cli.isAtivo());

            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
            java.util.Date dtCriacao = (p_cli.getCriado_em() != null) ? p_cli.getCriado_em() : new java.util.Date();
            java.util.Date dtAtualizacao = (p_cli.getAtualizado_em() != null) ? p_cli.getAtualizado_em() : new java.util.Date();
            pstm.setString(14, sdf.format(dtCriacao));
            pstm.setString(15, sdf.format(dtAtualizacao));

            pstm.executeUpdate();
            pstm.close();

            return true;
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return false;
        }
    }
    
    public Cliente consultarId(int p_id) throws ClassNotFoundException {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();
            String sql = "SELECT * FROM cliente WHERE id_cliente = ?";

            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setInt(1, p_id);
            ResultSet rs = pstm.executeQuery();
            
            Cliente cli = new Cliente();
            if (rs.next()) {
                cli.setId(rs.getInt("id_cliente"));
                cli.setNome(rs.getString("nome"));
                cli.setSobrenome(rs.getString("sobrenome"));
                cli.setEmail(rs.getString("email"));
                cli.setTelefone(rs.getString("telefone"));
                cli.setCpf(rs.getString("cpf"));
                cli.setCep(rs.getString("cep"));
                cli.setLogradouro(rs.getString("logradouro"));
                cli.setNumero(rs.getString("numero"));
                cli.setComplemento(rs.getString("complemento"));
                cli.setBairro(rs.getString("bairro"));
                cli.setCidade(rs.getString("cidade"));
                cli.setUf(rs.getString("uf"));
                cli.setAtivo(rs.getBoolean("ativo"));
                cli.setCriado_em(rs.getTimestamp("criado_em"));
                cli.setAtualizado_em(rs.getTimestamp("atualizado_em"));
            }

            pstm.close();
            return cli;
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return null;
        }
    }
    
    public List consultarGeral() throws ClassNotFoundException {
        List lstCli = new ArrayList<>();
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();
            String sql = "SELECT * FROM cliente";

            PreparedStatement pstm = conexao.prepareStatement(sql);
            ResultSet rs = pstm.executeQuery();
 
            int nreg = 0;
            while (rs.next()) {
                Cliente cli = new Cliente();
                cli.setId(rs.getInt("id_cliente"));
                cli.setNome(rs.getString("nome"));
                cli.setSobrenome(rs.getString("sobrenome"));
                cli.setEmail(rs.getString("email"));
                cli.setTelefone(rs.getString("telefone"));
                cli.setCpf(rs.getString("cpf"));
                cli.setCep(rs.getString("cep"));
                cli.setLogradouro(rs.getString("logradouro"));
                cli.setNumero(rs.getString("numero"));
                cli.setComplemento(rs.getString("complemento"));
                cli.setBairro(rs.getString("bairro"));
                cli.setCidade(rs.getString("cidade"));
                cli.setUf(rs.getString("uf"));
                cli.setAtivo(rs.getBoolean("ativo"));
                cli.setCriado_em(rs.getTimestamp("criado_em"));
                cli.setAtualizado_em(rs.getTimestamp("atualizado_em"));

                lstCli.add(cli);
                nreg++;
            }

            pstm.close();

            if (nreg == 0) {
                return null;
            } else {
                return lstCli;
            }
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return null;
        }
    }
    
    public boolean alterar(Cliente p_cli) throws ClassNotFoundException {
        Connection conexao = null;
        
        try {
            conexao = ConectaBanco.conectar();
            String sql = "UPDATE cliente SET nome=?, sobrenome=?, email=?, telefone=?, cpf=?, cep=?, logradouro=?, numero=?, "
                    + "complemento=?, bairro=?, cidade=?, uf=?, ativo=?, atualizado_em=? WHERE id_cliente=?";

            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setString(1, p_cli.getNome());
            pstm.setString(2, p_cli.getSobrenome());
            pstm.setString(3, p_cli.getEmail());
            pstm.setString(4, p_cli.getTelefone());
            pstm.setString(5, p_cli.getCpf());
            pstm.setString(6, p_cli.getCep());
            pstm.setString(7, p_cli.getLogradouro());
            pstm.setString(8, p_cli.getNumero());
            pstm.setString(9, p_cli.getComplemento());
            pstm.setString(10, p_cli.getBairro());
            pstm.setString(11, p_cli.getCidade());
            pstm.setString(12, p_cli.getUf());
            pstm.setBoolean(13, p_cli.isAtivo());

            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
            java.util.Date dtAtualizacao = (p_cli.getAtualizado_em() != null) ? p_cli.getAtualizado_em() : new java.util.Date();
            pstm.setString(14, sdf.format(dtAtualizacao));
            pstm.setInt(15, p_cli.getId());

            int result = pstm.executeUpdate();
            pstm.close();

            return result > 0;
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return false;
        }
    }
    
    public Cliente consultarNome(String p_nome) throws ClassNotFoundException{
        Connection conexao = null;
        
        try{
            conexao = ConectaBanco.conectar();
            String sql = "SELECT * FROM cliente WHERE nome = ?";
            
            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setString(1, p_nome);            
            ResultSet rs = pstm.executeQuery();
            
            Cliente cli = new Cliente();
            if (rs.next()){
                cli.setId(rs.getInt("id_cliente"));
                cli.setNome(rs.getString("nome"));
                cli.setSobrenome(rs.getString("sobrenome"));
                cli.setEmail(rs.getString("email"));
                cli.setTelefone(rs.getString("telefone"));
                cli.setCpf(rs.getString("cpf"));
                cli.setCep(rs.getString("cep"));
                cli.setLogradouro(rs.getString("logradouro"));
                cli.setNumero(rs.getString("numero"));
                cli.setComplemento(rs.getString("complemento"));
                cli.setBairro(rs.getString("bairro"));
                cli.setCidade(rs.getString("cidade"));
                cli.setUf(rs.getString("uf"));
                cli.setAtivo(rs.getBoolean("ativo"));
                cli.setCriado_em(rs.getTimestamp("criado_em"));
                cli.setAtualizado_em(rs.getTimestamp("atualizado_em"));
                }
            
            pstm.close();            
            return cli;
        }
        catch(SQLException ex){
            System.out.println("Erro - SQL: " + ex);            
            return null;
        }         
    }
    
    public boolean excluir(int p_id) throws ClassNotFoundException {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();
            String sql = "DELETE FROM cliente WHERE id_cliente = ?";

            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setInt(1, p_id);
            int result = pstm.executeUpdate();
            pstm.close();

            if (result == 1) {
                return true;
            } else {
                return false;
            }
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return false;
        }
    }

}

