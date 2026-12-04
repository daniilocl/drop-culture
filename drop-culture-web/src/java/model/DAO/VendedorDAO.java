/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model.DAO;

/**
 *
 * @author gabriel
 */
import config.ConectaBanco;
import java.sql.*;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.List;
import model.Vendedor;

public class VendedorDAO {

    public boolean cadastrar(Vendedor p_vend) throws ClassNotFoundException {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();
            String sql = "INSERT INTO vendedor (nome, sobrenome, email, telefone, matricula, cargo, data_admissao, turno, ativo, observacoes, criado_em, atualizado_em) "
                    + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setString(1, p_vend.getNome());
            pstm.setString(2, p_vend.getSobrenome());
            pstm.setString(3, p_vend.getEmail());
            pstm.setString(4, p_vend.getTelefone());
            pstm.setString(5, p_vend.getMatricula());
            pstm.setString(6, p_vend.getCargo());

            SimpleDateFormat sdfData = new SimpleDateFormat("yyyy-MM-dd");
            java.util.Date dtAdmissao = (p_vend.getData_admissao() != null) ? p_vend.getData_admissao() : new java.util.Date();
            pstm.setString(7, sdfData.format(dtAdmissao));

            pstm.setString(8, p_vend.getTurno());
            pstm.setBoolean(9, p_vend.isAtivo());
            pstm.setString(10, p_vend.getObservacoes());

            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
            java.util.Date dtCriacao = (p_vend.getCriado_em() != null) ? p_vend.getCriado_em() : new java.util.Date();
            java.util.Date dtAtualizacao = (p_vend.getAtualizado_em() != null) ? p_vend.getAtualizado_em() : new java.util.Date();
            pstm.setString(11, sdf.format(dtCriacao));
            pstm.setString(12, sdf.format(dtAtualizacao));

            pstm.executeUpdate();
            pstm.close();

            return true;
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return false;
        }
    }

    public Vendedor consultarId(int p_id) throws ClassNotFoundException {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();
            String sql = "SELECT * FROM vendedor WHERE id_vendedor = ?";

            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setInt(1, p_id);
            ResultSet rs = pstm.executeQuery();

            Vendedor vend = new Vendedor();
            if (rs.next()) {
                vend.setId_vendedor(rs.getInt("id_vendedor"));
                vend.setNome(rs.getString("nome"));
                vend.setSobrenome(rs.getString("sobrenome"));
                vend.setEmail(rs.getString("email"));
                vend.setTelefone(rs.getString("telefone"));
                vend.setMatricula(rs.getString("matricula"));
                vend.setCargo(rs.getString("cargo"));
                vend.setData_admissao(rs.getDate("data_admissao"));
                vend.setTurno(rs.getString("turno"));
                vend.setAtivo(rs.getBoolean("ativo"));
                vend.setObservacoes(rs.getString("observacoes"));
                vend.setCriado_em(rs.getTimestamp("criado_em"));
                vend.setAtualizado_em(rs.getTimestamp("atualizado_em"));
            }

            pstm.close();
            return vend;
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return null;
        }
    }

    public List consultarGeral() throws ClassNotFoundException {
        List lstVend = new ArrayList<>();
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();
            String sql = "SELECT * FROM vendedor";

            PreparedStatement pstm = conexao.prepareStatement(sql);
            ResultSet rs = pstm.executeQuery();

            int nreg = 0;
            while (rs.next()) {
                Vendedor vend = new Vendedor();
                vend.setId_vendedor(rs.getInt("id_vendedor"));
                vend.setNome(rs.getString("nome"));
                vend.setSobrenome(rs.getString("sobrenome"));
                vend.setEmail(rs.getString("email"));
                vend.setTelefone(rs.getString("telefone"));
                vend.setMatricula(rs.getString("matricula"));
                vend.setCargo(rs.getString("cargo"));
                vend.setData_admissao(rs.getDate("data_admissao"));
                vend.setTurno(rs.getString("turno"));
                vend.setAtivo(rs.getBoolean("ativo"));
                vend.setObservacoes(rs.getString("observacoes"));
                vend.setCriado_em(rs.getTimestamp("criado_em"));
                vend.setAtualizado_em(rs.getTimestamp("atualizado_em"));
                lstVend.add(vend);
                nreg++;
            }

            pstm.close();
            if (nreg == 0) {
                return null;
            } else {
                return lstVend;
            }
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return null;
        }
    }

    public boolean alterar(Vendedor p_vend) throws ClassNotFoundException {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();
            String sql = "UPDATE vendedor SET nome = ?, sobrenome = ?, email = ?, telefone = ?, matricula = ?, "
                    + "cargo = ?, data_admissao = ?, turno = ?, ativo = ?, observacoes = ?, atualizado_em = ? "
                    + "WHERE id_vendedor = ?";

            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setString(1, p_vend.getNome());
            pstm.setString(2, p_vend.getSobrenome());
            pstm.setString(3, p_vend.getEmail());
            pstm.setString(4, p_vend.getTelefone());
            pstm.setString(5, p_vend.getMatricula());
            pstm.setString(6, p_vend.getCargo());

            SimpleDateFormat sdfData = new SimpleDateFormat("yyyy-MM-dd");
            java.util.Date dtAdmissao = (p_vend.getData_admissao() != null) ? p_vend.getData_admissao() : new java.util.Date();
            pstm.setString(7, sdfData.format(dtAdmissao));

            pstm.setString(8, p_vend.getTurno());
            pstm.setBoolean(9, p_vend.isAtivo());
            pstm.setString(10, p_vend.getObservacoes());

            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
            java.util.Date dtAtualizacao = (p_vend.getAtualizado_em() != null) ? p_vend.getAtualizado_em() : new java.util.Date();
            pstm.setString(11, sdf.format(dtAtualizacao));

            pstm.setInt(12, p_vend.getId_vendedor());

            pstm.executeUpdate();
            pstm.close();

            return true;
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return false;
        }
    }

    public boolean excluir(int p_id) throws ClassNotFoundException {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();
            String sql = "DELETE FROM vendedor WHERE id_vendedor = ?";

            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setInt(1, p_id);

            pstm.executeUpdate();
            pstm.close();

            return true;
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return false;
        }
    }
}
