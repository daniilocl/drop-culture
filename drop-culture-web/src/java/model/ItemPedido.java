package model;

import java.math.BigDecimal;
import java.util.Date;

/**
 *
 * @author daniilocl
 */
public class ItemPedido {
    private int id_item_pedido;
    private int id_pedido;
    private int id_produto;
    private String sku_snapshot;
    private String descricao_snapshot;
    private int quantidade;
    private BigDecimal preco_unitario;
    private BigDecimal desconto_unitario;
    private BigDecimal subtotal;
    private Date criado_em;
    private Date atualizado_em;

    public ItemPedido() {}

    public ItemPedido(
            int id_item_pedido,
            int id_pedido,
            int id_produto,
            String sku_snapshot,
            String descricao_snapshot,
            int quantidade,
            BigDecimal preco_unitario,
            BigDecimal desconto_unitario,
            BigDecimal subtotal,
            Date criado_em,
            Date atualizado_em) {
        this.id_item_pedido = id_item_pedido;
        this.id_pedido = id_pedido;
        this.id_produto = id_produto;
        this.sku_snapshot = sku_snapshot;
        this.descricao_snapshot = descricao_snapshot;
        this.quantidade = quantidade;
        this.preco_unitario = preco_unitario;
        this.desconto_unitario = desconto_unitario;
        this.subtotal = subtotal;
        this.criado_em = criado_em;
        this.atualizado_em = atualizado_em;
    }

    public int getId_item_pedido() {
        return id_item_pedido;
    }

    public void setId_item_pedido(int id_item_pedido) {
        this.id_item_pedido = id_item_pedido;
    }

    public int getId_pedido() {
        return id_pedido;
    }

    public void setId_pedido(int id_pedido) {
        this.id_pedido = id_pedido;
    }

    public int getId_produto() {
        return id_produto;
    }

    public void setId_produto(int id_produto) {
        this.id_produto = id_produto;
    }

    public String getSku_snapshot() {
        return sku_snapshot;
    }

    public void setSku_snapshot(String sku_snapshot) {
        this.sku_snapshot = sku_snapshot;
    }

    public String getDescricao_snapshot() {
        return descricao_snapshot;
    }

    public void setDescricao_snapshot(String descricao_snapshot) {
        this.descricao_snapshot = descricao_snapshot;
    }

    public int getQuantidade() {
        return quantidade;
    }

    public void setQuantidade(int quantidade) {
        this.quantidade = quantidade;
    }

    public BigDecimal getPreco_unitario() {
        return preco_unitario;
    }

    public void setPreco_unitario(BigDecimal preco_unitario) {
        this.preco_unitario = preco_unitario;
    }

    public BigDecimal getDesconto_unitario() {
        return desconto_unitario;
    }

    public void setDesconto_unitario(BigDecimal desconto_unitario) {
        this.desconto_unitario = desconto_unitario;
    }

    public BigDecimal getSubtotal() {
        return subtotal;
    }

    public void setSubtotal(BigDecimal subtotal) {
        this.subtotal = subtotal;
    }

    public Date getCriado_em() {
        return criado_em;
    }

    public void setCriado_em(Date criado_em) {
        this.criado_em = criado_em;
    }

    public Date getAtualizado_em() {
        return atualizado_em;
    }

    public void setAtualizado_em(Date atualizado_em) {
        this.atualizado_em = atualizado_em;
    }
}
