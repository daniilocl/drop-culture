package model.DAO;

import config.ConectaBanco;

import model.Pedido;

import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author daniilocl
 */
public class PedidoDAO {
    private Pedido ler(ResultSet rs) throws SQLException {
        Pedido p = new Pedido();
        p.setId_pedido(rs.getInt("id_pedido"));
        p.setId_cliente(rs.getInt("id_cliente"));
        p.setId_vendedor(rs.getInt("id_vendedor"));
        p.setNumero_pedido(rs.getString("numero_pedido"));
        p.setData_pedido(rs.getTimestamp("data_pedido"));
        p.setStatus(rs.getString("status"));
        p.setSubtotal(rs.getBigDecimal("subtotal"));
        p.setDesconto(rs.getBigDecimal("desconto"));
        p.setValor_total(rs.getBigDecimal("valor_total"));
        p.setForma_pagamento(rs.getString("forma_pagamento"));
        p.setObservacoes(rs.getString("observacoes"));
        p.setCriado_em(rs.getTimestamp("criado_em"));
        p.setAtualizado_em(rs.getTimestamp("atualizado_em"));
        return p;
    }

    private BigDecimal desconto(Pedido p) {
        return p.getDesconto() == null ? BigDecimal.ZERO : p.getDesconto();
    }

    public boolean cadastrar(Pedido p) {
        if (p == null
                || p.getId_cliente() <= 0
                || p.getId_vendedor() <= 0
                || p.getNumero_pedido() == null
                || p.getNumero_pedido().trim().isEmpty()
                || desconto(p).signum() != 0) {
            return false;
        }
        String sql =
                "INSERT INTO pedido"
                    + " (id_cliente,id_vendedor,numero_pedido,status,forma_pagamento,observacoes)"
                    + " VALUES (?,?,?,?,?,?)";
        try (Connection c = ConectaBanco.conectar()) {
            if (c == null) return false;
            try (PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
                ps.setInt(1, p.getId_cliente());
                ps.setInt(2, p.getId_vendedor());
                ps.setString(3, p.getNumero_pedido().trim());
                ps.setString(
                        4,
                        p.getStatus() == null || p.getStatus().trim().isEmpty()
                                ? "PENDENTE"
                                : p.getStatus().trim());
                ps.setString(5, p.getForma_pagamento());
                ps.setString(6, p.getObservacoes());
                if (ps.executeUpdate() != 1) return false;
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) p.setId_pedido(rs.getInt(1));
                }
                return true;
            }
        } catch (SQLException ex) {
            System.out.println("Erro ao cadastrar pedido: " + ex);
            return false;
        }
    }

    public Pedido consultarId(int id) {
        if (id <= 0) return null;
        try (Connection c = ConectaBanco.conectar()) {
            if (c == null) return null;
            try (PreparedStatement ps =
                    c.prepareStatement("SELECT * FROM pedido WHERE id_pedido=?")) {
                ps.setInt(1, id);
                try (ResultSet rs = ps.executeQuery()) {
                    return rs.next() ? ler(rs) : null;
                }
            }
        } catch (SQLException ex) {
            System.out.println("Erro ao consultar pedido: " + ex);
            return null;
        }
    }

    public List<Pedido> consultarGeral() {
        List<Pedido> lista = new ArrayList<>();
        try (Connection c = ConectaBanco.conectar()) {
            if (c == null) return null;
            try (PreparedStatement ps =
                            c.prepareStatement("SELECT * FROM pedido ORDER BY id_pedido DESC");
                    ResultSet rs = ps.executeQuery()) {
                while (rs.next()) lista.add(ler(rs));
            }
            return lista;
        } catch (SQLException ex) {
            System.out.println("Erro na consulta geral dos pedidos: " + ex);
            return null;
        }
    }

    public boolean alterar(Pedido p) {
        if (p == null
                || p.getId_pedido() <= 0
                || p.getId_cliente() <= 0
                || p.getId_vendedor() <= 0
                || p.getNumero_pedido() == null
                || p.getNumero_pedido().trim().isEmpty()
                || desconto(p).signum() < 0) return false;
        Connection c = null;
        try {
            c = ConectaBanco.conectar();
            if (c == null) return false;
            c.setAutoCommit(false);
            BigDecimal subtotal;
            try (PreparedStatement ps =
                    c.prepareStatement(
                            "SELECT subtotal FROM pedido WHERE id_pedido=? FOR UPDATE")) {
                ps.setInt(1, p.getId_pedido());
                try (ResultSet rs = ps.executeQuery()) {
                    if (!rs.next()) {
                        c.rollback();
                        return false;
                    }
                    subtotal = rs.getBigDecimal(1);
                }
            }
            if (desconto(p).compareTo(subtotal) > 0) {
                c.rollback();
                return false;
            }
            String sql =
                    "UPDATE pedido SET"
                        + " id_cliente=?,id_vendedor=?,numero_pedido=?,status=?,desconto=?,valor_total=?,forma_pagamento=?,observacoes=?"
                        + " WHERE id_pedido=?";
            try (PreparedStatement ps = c.prepareStatement(sql)) {
                ps.setInt(1, p.getId_cliente());
                ps.setInt(2, p.getId_vendedor());
                ps.setString(3, p.getNumero_pedido().trim());
                ps.setString(4, p.getStatus() == null ? "PENDENTE" : p.getStatus());
                ps.setBigDecimal(5, desconto(p));
                ps.setBigDecimal(6, subtotal.subtract(desconto(p)));
                ps.setString(7, p.getForma_pagamento());
                ps.setString(8, p.getObservacoes());
                ps.setInt(9, p.getId_pedido());
                if (ps.executeUpdate() != 1) {
                    c.rollback();
                    return false;
                }
            }
            c.commit();
            return true;
        } catch (SQLException ex) {
            if (c != null)
                try {
                    c.rollback();
                } catch (SQLException ignored) {
                }
            System.out.println("Erro ao alterar pedido: " + ex);
            return false;
        } finally {
            if (c != null)
                try {
                    c.close();
                } catch (SQLException ignored) {
                }
        }
    }

    public boolean excluir(int id) {
        if (id <= 0) return false;
        // Os itens do pedido sao excluidos junto com ele.
        try (Connection c = ConectaBanco.conectar()) {
            if (c == null) return false;
            try (PreparedStatement ps =
                    c.prepareStatement("DELETE FROM pedido WHERE id_pedido=?")) {
                ps.setInt(1, id);
                return ps.executeUpdate() == 1;
            }
        } catch (SQLException ex) {
            System.out.println("Erro ao excluir pedido: " + ex);
            return false;
        }
    }
}
