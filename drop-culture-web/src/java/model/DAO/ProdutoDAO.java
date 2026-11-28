package model.DAO;

import config.ConectaBanco;
import java.sql.*;
import model.Produto;
import java.util.ArrayList;
import java.util.List;

public class ProdutoDAO {

    // Cadastro de produto
    public boolean cadastrar(Produto p_prod) throws ClassNotFoundException {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();

            if (conexao == null) {
                return false;
            }

            String sql = "INSERT INTO produto (id_categoria, sku, nome, marca, modelo, tamanho_br, cor, descricao, preco, estoque, imagem_url, ativo) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

            PreparedStatement pstm = conexao.prepareStatement(sql);

            pstm.setInt(1, p_prod.getId_categoria());
            pstm.setString(2, p_prod.getSku());
            pstm.setString(3, p_prod.getNome());
            pstm.setString(4, p_prod.getMarca());
            pstm.setString(5, p_prod.getModelo());
            pstm.setString(6, p_prod.getTamanho_br());
            pstm.setString(7, p_prod.getCor());
            pstm.setString(8, p_prod.getDescricao());
            pstm.setDouble(9, p_prod.getPreco());
            pstm.setInt(10, p_prod.getEstoque());
            pstm.setString(11, p_prod.getImagem_url());
            pstm.setBoolean(12, p_prod.isAtivo());

            int result = pstm.executeUpdate();

            pstm.close();

            return result > 0;

        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return false;

        } finally {
            if (conexao != null) {
                try {
                    conexao.close();
                } catch (SQLException ex) {
                    System.out.println("Erro ao fechar a conexao: " + ex);
                }
            }
        }
    }

    // Consulta pelo ID
    public Produto consultarId(int p_id) throws ClassNotFoundException {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();

            if (conexao == null) {
                return null;
            }

            String sql = "SELECT * FROM produto WHERE id_produto = ?";

            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setInt(1, p_id);

            ResultSet rs = pstm.executeQuery();

            Produto prod = null;

            if (rs.next()) {
                prod = new Produto();

                prod.setId_produto(rs.getInt("id_produto"));
                prod.setId_categoria(rs.getInt("id_categoria"));
                prod.setSku(rs.getString("sku"));
                prod.setNome(rs.getString("nome"));
                prod.setMarca(rs.getString("marca"));
                prod.setModelo(rs.getString("modelo"));
                prod.setTamanho_br(rs.getString("tamanho_br"));
                prod.setCor(rs.getString("cor"));
                prod.setDescricao(rs.getString("descricao"));
                prod.setPreco(rs.getDouble("preco"));
                prod.setEstoque(rs.getInt("estoque"));
                prod.setImagem_url(rs.getString("imagem_url"));
                prod.setAtivo(rs.getBoolean("ativo"));
                prod.setCriado_em(rs.getTimestamp("criado_em"));
                prod.setAtualizado_em(rs.getTimestamp("atualizado_em"));
            }

            rs.close();
            pstm.close();

            return prod;

        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return null;

        } finally {
            if (conexao != null) {
                try {
                    conexao.close();
                } catch (SQLException ex) {
                    System.out.println("Erro ao fechar a conexao: " + ex);
                }
            }
        }
    }

    // Consulta geral
    public List<Produto> consultarGeral() throws ClassNotFoundException {
        List<Produto> lstProd = new ArrayList<>();
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();

            if (conexao == null) {
                return null;
            }

            String sql = "SELECT * FROM produto";

            PreparedStatement pstm = conexao.prepareStatement(sql);
            ResultSet rs = pstm.executeQuery();

            while (rs.next()) {
                Produto prod = new Produto();

                prod.setId_produto(rs.getInt("id_produto"));
                prod.setId_categoria(rs.getInt("id_categoria"));
                prod.setSku(rs.getString("sku"));
                prod.setNome(rs.getString("nome"));
                prod.setMarca(rs.getString("marca"));
                prod.setModelo(rs.getString("modelo"));
                prod.setTamanho_br(rs.getString("tamanho_br"));
                prod.setCor(rs.getString("cor"));
                prod.setDescricao(rs.getString("descricao"));
                prod.setPreco(rs.getDouble("preco"));
                prod.setEstoque(rs.getInt("estoque"));
                prod.setImagem_url(rs.getString("imagem_url"));
                prod.setAtivo(rs.getBoolean("ativo"));
                prod.setCriado_em(rs.getTimestamp("criado_em"));
                prod.setAtualizado_em(rs.getTimestamp("atualizado_em"));

                lstProd.add(prod);
            }

            rs.close();
            pstm.close();

            return lstProd;

        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return null;

        } finally {
            if (conexao != null) {
                try {
                    conexao.close();
                } catch (SQLException ex) {
                    System.out.println("Erro ao fechar a conexao: " + ex);
                }
            }
        }
    }

    // Alteração de produto
    public boolean alterar(Produto p_prod) throws ClassNotFoundException {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();

            if (conexao == null) {
                return false;
            }

            String sql = "UPDATE produto SET id_categoria=?, sku=?, nome=?, marca=?, modelo=?, tamanho_br=?, cor=?, descricao=?, preco=?, estoque=?, imagem_url=?, ativo=? WHERE id_produto=?";

            PreparedStatement pstm = conexao.prepareStatement(sql);

            pstm.setInt(1, p_prod.getId_categoria());
            pstm.setString(2, p_prod.getSku());
            pstm.setString(3, p_prod.getNome());
            pstm.setString(4, p_prod.getMarca());
            pstm.setString(5, p_prod.getModelo());
            pstm.setString(6, p_prod.getTamanho_br());
            pstm.setString(7, p_prod.getCor());
            pstm.setString(8, p_prod.getDescricao());
            pstm.setDouble(9, p_prod.getPreco());
            pstm.setInt(10, p_prod.getEstoque());
            pstm.setString(11, p_prod.getImagem_url());
            pstm.setBoolean(12, p_prod.isAtivo());
            pstm.setInt(13, p_prod.getId_produto());

            int result = pstm.executeUpdate();

            pstm.close();

            return result > 0;

        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return false;

        } finally {
            if (conexao != null) {
                try {
                    conexao.close();
                } catch (SQLException ex) {
                    System.out.println("Erro ao fechar a conexao: " + ex);
                }
            }
        }
    }

    // Exclusão de produto
    public boolean excluir(int p_id) throws ClassNotFoundException {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();

            if (conexao == null) {
                return false;
            }

            String sql = "DELETE FROM produto WHERE id_produto = ?";

            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setInt(1, p_id);

            int result = pstm.executeUpdate();

            pstm.close();

            return result > 0;

        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return false;

        } finally {
            if (conexao != null) {
                try {
                    conexao.close();
                } catch (SQLException ex) {
                    System.out.println("Erro ao fechar a conexao: " + ex);
                }
            }
        }
    }
}
