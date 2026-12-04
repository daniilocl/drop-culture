package model.DAO;

import config.ConectaBanco;
import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.ItemPedido;

/**
 *
 * @author daniilocl
 */
public class ItemPedidoDAO {

    private ItemPedido ler(ResultSet rs) throws SQLException {
        ItemPedido item = new ItemPedido();
        item.setId_item_pedido(rs.getInt("id_item_pedido"));
        item.setId_pedido(rs.getInt("id_pedido"));
        item.setId_produto(rs.getInt("id_produto"));
        item.setSku_snapshot(rs.getString("sku_snapshot"));
        item.setDescricao_snapshot(rs.getString("descricao_snapshot"));
        item.setQuantidade(rs.getInt("quantidade"));
        item.setPreco_unitario(rs.getBigDecimal("preco_unitario"));
        item.setDesconto_unitario(rs.getBigDecimal("desconto_unitario"));
        item.setSubtotal(rs.getBigDecimal("subtotal"));
        item.setCriado_em(rs.getTimestamp("criado_em"));
        item.setAtualizado_em(rs.getTimestamp("atualizado_em"));
        return item;
    }

    private BigDecimal desconto(ItemPedido item) {
        return item.getDesconto_unitario() == null ? BigDecimal.ZERO : item.getDesconto_unitario();
    }

    private boolean validar(ItemPedido item) {
        return item != null && item.getId_pedido() > 0 && item.getId_produto() > 0
                && item.getQuantidade() > 0 && desconto(item).signum() >= 0;
    }

    private void fechar(Connection conexao) {
        if (conexao != null) {
            try { conexao.close(); } catch (SQLException ex) { System.out.println(ex); }
        }
    }

    private void desfazer(Connection conexao) {
        if (conexao != null) {
            try { conexao.rollback(); } catch (SQLException ex) { System.out.println(ex); }
        }
    }

    private void verificarPedido(Connection conexao, int idPedido) throws SQLException {
        String sql = "SELECT id_pedido FROM pedido WHERE id_pedido = ? FOR UPDATE";
        try (PreparedStatement pstm = conexao.prepareStatement(sql)) {
            pstm.setInt(1, idPedido);
            try (ResultSet rs = pstm.executeQuery()) {
                if (!rs.next()) throw new SQLException("Pedido nao encontrado");
            }
        }
    }

    private Object[] buscarProduto(Connection conexao, int idProduto) throws SQLException {
        String sql = "SELECT sku, nome, preco FROM produto WHERE id_produto = ? AND ativo = 1";
        try (PreparedStatement pstm = conexao.prepareStatement(sql)) {
            pstm.setInt(1, idProduto);
            try (ResultSet rs = pstm.executeQuery()) {
                if (!rs.next()) throw new SQLException("Produto nao encontrado ou inativo");
                return new Object[]{rs.getString("sku"), rs.getString("nome"), rs.getBigDecimal("preco")};
            }
        }
    }

    private BigDecimal calcularSubtotal(ItemPedido item, BigDecimal preco) throws SQLException {
        if (desconto(item).compareTo(preco) > 0) {
            throw new SQLException("Desconto maior que o preco do produto");
        }
        return preco.subtract(desconto(item)).multiply(BigDecimal.valueOf(item.getQuantidade()));
    }

    private void atualizarTotal(Connection conexao, int idPedido) throws SQLException {
        String sql = "SELECT COALESCE(SUM(subtotal), 0) FROM item_pedido WHERE id_pedido = ?";
        BigDecimal subtotal;
        try (PreparedStatement pstm = conexao.prepareStatement(sql)) {
            pstm.setInt(1, idPedido);
            try (ResultSet rs = pstm.executeQuery()) {
                rs.next();
                subtotal = rs.getBigDecimal(1);
            }
        }
        BigDecimal descontoPedido;
        try (PreparedStatement pstm = conexao.prepareStatement(
                "SELECT desconto FROM pedido WHERE id_pedido = ? FOR UPDATE")) {
            pstm.setInt(1, idPedido);
            try (ResultSet rs = pstm.executeQuery()) {
                if (!rs.next()) throw new SQLException("Pedido nao encontrado");
                descontoPedido = rs.getBigDecimal(1);
            }
        }
        if (descontoPedido.compareTo(subtotal) > 0) {
            throw new SQLException("Desconto do pedido maior que o subtotal");
        }
        try (PreparedStatement pstm = conexao.prepareStatement(
                "UPDATE pedido SET subtotal = ?, valor_total = ? WHERE id_pedido = ?")) {
            pstm.setBigDecimal(1, subtotal);
            pstm.setBigDecimal(2, subtotal.subtract(descontoPedido));
            pstm.setInt(3, idPedido);
            if (pstm.executeUpdate() != 1) throw new SQLException("Erro ao atualizar pedido");
        }
    }

    public boolean cadastrar(ItemPedido item) {
        if (!validar(item)) return false;
        Connection conexao = null;
        try {
            conexao = ConectaBanco.conectar();
            if (conexao == null) return false;
            conexao.setAutoCommit(false);
            verificarPedido(conexao, item.getId_pedido());
            Object[] produto = buscarProduto(conexao, item.getId_produto());
            BigDecimal preco = (BigDecimal) produto[2];
            BigDecimal subtotal = calcularSubtotal(item, preco);

            String sql = "INSERT INTO item_pedido (id_pedido, id_produto, sku_snapshot, "
                    + "descricao_snapshot, quantidade, preco_unitario, desconto_unitario, subtotal) "
                    + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
            try (PreparedStatement pstm = conexao.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
                pstm.setInt(1, item.getId_pedido());
                pstm.setInt(2, item.getId_produto());
                pstm.setString(3, (String) produto[0]);
                pstm.setString(4, (String) produto[1]);
                pstm.setInt(5, item.getQuantidade());
                pstm.setBigDecimal(6, preco);
                pstm.setBigDecimal(7, desconto(item));
                pstm.setBigDecimal(8, subtotal);
                if (pstm.executeUpdate() != 1) throw new SQLException("Erro ao cadastrar item");
                try (ResultSet rs = pstm.getGeneratedKeys()) {
                    if (rs.next()) item.setId_item_pedido(rs.getInt(1));
                }
            }
            atualizarTotal(conexao, item.getId_pedido());
            conexao.commit();
            item.setSku_snapshot((String) produto[0]);
            item.setDescricao_snapshot((String) produto[1]);
            item.setPreco_unitario(preco);
            item.setSubtotal(subtotal);
            return true;
        } catch (SQLException ex) {
            desfazer(conexao);
            System.out.println("Erro - SQL: " + ex);
            return false;
        } finally { fechar(conexao); }
    }

    public ItemPedido consultarId(int id) {
        String sql = "SELECT * FROM item_pedido WHERE id_item_pedido = ?";
        try (Connection conexao = ConectaBanco.conectar()) {
            if (conexao == null) return null;
            try (PreparedStatement pstm = conexao.prepareStatement(sql)) {
                pstm.setInt(1, id);
                try (ResultSet rs = pstm.executeQuery()) {
                    return rs.next() ? ler(rs) : null;
                }
            }
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return null;
        }
    }

    public List<ItemPedido> consultarGeral() {
        return listar("SELECT * FROM item_pedido ORDER BY id_pedido DESC, id_item_pedido DESC", 0);
    }

    public List<ItemPedido> consultarPorPedido(int idPedido) {
        if (idPedido <= 0) return new ArrayList<>();
        return listar("SELECT * FROM item_pedido WHERE id_pedido = ? ORDER BY id_item_pedido", idPedido);
    }

    private List<ItemPedido> listar(String sql, int idPedido) {
        List<ItemPedido> lista = new ArrayList<>();
        try (Connection conexao = ConectaBanco.conectar()) {
            if (conexao == null) return null;
            try (PreparedStatement pstm = conexao.prepareStatement(sql)) {
                if (idPedido > 0) pstm.setInt(1, idPedido);
                try (ResultSet rs = pstm.executeQuery()) {
                    while (rs.next()) lista.add(ler(rs));
                }
            }
            return lista;
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return null;
        }
    }

    public boolean alterar(ItemPedido item) {
        if (!validar(item) || item.getId_item_pedido() <= 0) return false;
        Connection conexao = null;
        try {
            conexao = ConectaBanco.conectar();
            if (conexao == null) return false;
            conexao.setAutoCommit(false);
            verificarPedido(conexao, item.getId_pedido());

            int idPedidoAntigo, idProdutoAntigo;
            Object[] produtoAntigo;
            String consulta = "SELECT id_pedido, id_produto, sku_snapshot, descricao_snapshot, "
                    + "preco_unitario FROM item_pedido WHERE id_item_pedido = ? FOR UPDATE";
            try (PreparedStatement pstm = conexao.prepareStatement(consulta)) {
                pstm.setInt(1, item.getId_item_pedido());
                try (ResultSet rs = pstm.executeQuery()) {
                    if (!rs.next()) throw new SQLException("Item nao encontrado");
                    idPedidoAntigo = rs.getInt("id_pedido");
                    idProdutoAntigo = rs.getInt("id_produto");
                    produtoAntigo = new Object[]{rs.getString("sku_snapshot"),
                        rs.getString("descricao_snapshot"), rs.getBigDecimal("preco_unitario")};
                }
            }
            if (idPedidoAntigo != item.getId_pedido()) throw new SQLException("Pedido nao pode ser alterado");
            // Mantem o preco original se o produto continua o mesmo.
            Object[] produto = idProdutoAntigo == item.getId_produto()
                    ? produtoAntigo : buscarProduto(conexao, item.getId_produto());
            BigDecimal preco = (BigDecimal) produto[2];
            BigDecimal subtotal = calcularSubtotal(item, preco);

            String sql = "UPDATE item_pedido SET id_produto = ?, sku_snapshot = ?, "
                    + "descricao_snapshot = ?, quantidade = ?, preco_unitario = ?, "
                    + "desconto_unitario = ?, subtotal = ? WHERE id_item_pedido = ?";
            try (PreparedStatement pstm = conexao.prepareStatement(sql)) {
                pstm.setInt(1, item.getId_produto());
                pstm.setString(2, (String) produto[0]);
                pstm.setString(3, (String) produto[1]);
                pstm.setInt(4, item.getQuantidade());
                pstm.setBigDecimal(5, preco);
                pstm.setBigDecimal(6, desconto(item));
                pstm.setBigDecimal(7, subtotal);
                pstm.setInt(8, item.getId_item_pedido());
                if (pstm.executeUpdate() != 1) throw new SQLException("Erro ao alterar item");
            }
            atualizarTotal(conexao, item.getId_pedido());
            conexao.commit();
            item.setSku_snapshot((String) produto[0]);
            item.setDescricao_snapshot((String) produto[1]);
            item.setPreco_unitario(preco);
            item.setSubtotal(subtotal);
            return true;
        } catch (SQLException ex) {
            desfazer(conexao);
            System.out.println("Erro - SQL: " + ex);
            return false;
        } finally { fechar(conexao); }
    }

    public boolean excluir(int id) {
        if (id <= 0) return false;
        Connection conexao = null;
        try {
            conexao = ConectaBanco.conectar();
            if (conexao == null) return false;
            conexao.setAutoCommit(false);
            int idPedido;
            try (PreparedStatement pstm = conexao.prepareStatement(
                    "SELECT id_pedido FROM item_pedido WHERE id_item_pedido = ?")) {
                pstm.setInt(1, id);
                try (ResultSet rs = pstm.executeQuery()) {
                    if (!rs.next()) return false;
                    idPedido = rs.getInt(1);
                }
            }
            verificarPedido(conexao, idPedido);
            try (PreparedStatement pstm = conexao.prepareStatement(
                    "DELETE FROM item_pedido WHERE id_item_pedido = ? AND id_pedido = ?")) {
                pstm.setInt(1, id);
                pstm.setInt(2, idPedido);
                if (pstm.executeUpdate() != 1) throw new SQLException("Item nao encontrado");
            }
            atualizarTotal(conexao, idPedido);
            conexao.commit();
            return true;
        } catch (SQLException ex) {
            desfazer(conexao);
            System.out.println("Erro - SQL: " + ex);
            return false;
        } finally { fechar(conexao); }
    }
}
