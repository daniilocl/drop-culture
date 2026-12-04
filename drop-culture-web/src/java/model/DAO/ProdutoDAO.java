package model.DAO;

import config.ConectaBanco;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Produto;

public class ProdutoDAO {

    private boolean validarProduto(Produto prod) {
        if (prod == null || prod.getId_categoria() <= 0) {
            return false;
        }

        if (prod.getSku() == null || prod.getSku().trim().isEmpty()
                || prod.getNome() == null || prod.getNome().trim().isEmpty()
                || prod.getMarca() == null || prod.getMarca().trim().isEmpty()
                || prod.getModelo() == null || prod.getModelo().trim().isEmpty()
                || prod.getTamanho_br() == null || prod.getTamanho_br().trim().isEmpty()) {
            return false;
        }

        if (prod.getSku().length() > 40 || prod.getNome().length() > 150
                || prod.getMarca().length() > 100 || prod.getModelo().length() > 100
                || prod.getTamanho_br().length() > 10
                || (prod.getCor() != null && prod.getCor().length() > 60)
                || (prod.getImagem_url() != null && prod.getImagem_url().length() > 255)) {
            return false;
        }

        if (!(prod.getPreco() >= 0 && prod.getPreco() <= 99999999.99)
                || prod.getEstoque() < 0) {
            return false;
        }

        return true;
    }

    public boolean cadastrar(Produto p_prod) throws ClassNotFoundException {
        if (!validarProduto(p_prod)) {
            return false;
        }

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

    public Produto consultarId(int p_id) throws ClassNotFoundException {
        if (p_id <= 0) {
            return null;
        }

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

    public boolean alterar(Produto p_prod) throws ClassNotFoundException {
        if (!validarProduto(p_prod) || p_prod.getId_produto() <= 0) {
            return false;
        }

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

    public boolean excluir(int p_id) throws ClassNotFoundException {
        if (p_id <= 0) {
            return false;
        }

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
