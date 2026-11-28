/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model.DAO;

import config.ConectaBanco;
import java.sql.*;
import java.text.SimpleDateFormat;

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

}

