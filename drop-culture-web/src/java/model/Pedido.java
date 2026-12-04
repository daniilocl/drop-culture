package model;

import java.math.BigDecimal;
import java.util.Date;

/**
 *
 * @author daniilocl
 */
public class Pedido {
    private int id_pedido;
    private int id_cliente;
    private int id_vendedor;
    private String numero_pedido;
    private Date data_pedido;
    private String status;
    private BigDecimal subtotal;
    private BigDecimal desconto;
    private BigDecimal valor_total;
    private String forma_pagamento;
    private String observacoes;
    private Date criado_em;
    private Date atualizado_em;

    public Pedido() {}

    public Pedido(
            int id_pedido,
            int id_cliente,
            int id_vendedor,
            String numero_pedido,
            Date data_pedido,
            String status,
            BigDecimal subtotal,
            BigDecimal desconto,
            BigDecimal valor_total,
            String forma_pagamento,
            String observacoes,
            Date criado_em,
            Date atualizado_em) {
        this.id_pedido = id_pedido;
        this.id_cliente = id_cliente;
        this.id_vendedor = id_vendedor;
        this.numero_pedido = numero_pedido;
        this.data_pedido = data_pedido;
        this.status = status;
        this.subtotal = subtotal;
        this.desconto = desconto;
        this.valor_total = valor_total;
        this.forma_pagamento = forma_pagamento;
        this.observacoes = observacoes;
        this.criado_em = criado_em;
        this.atualizado_em = atualizado_em;
    }

    public int getId_pedido() {
        return id_pedido;
    }

    public void setId_pedido(int id_pedido) {
        this.id_pedido = id_pedido;
    }

    public int getId_cliente() {
        return id_cliente;
    }

    public void setId_cliente(int id_cliente) {
        this.id_cliente = id_cliente;
    }

    public int getId_vendedor() {
        return id_vendedor;
    }

    public void setId_vendedor(int id_vendedor) {
        this.id_vendedor = id_vendedor;
    }

    public String getNumero_pedido() {
        return numero_pedido;
    }

    public void setNumero_pedido(String numero_pedido) {
        this.numero_pedido = numero_pedido;
    }

    public Date getData_pedido() {
        return data_pedido;
    }

    public void setData_pedido(Date data_pedido) {
        this.data_pedido = data_pedido;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public BigDecimal getSubtotal() {
        return subtotal;
    }

    public void setSubtotal(BigDecimal subtotal) {
        this.subtotal = subtotal;
    }

    public BigDecimal getDesconto() {
        return desconto;
    }

    public void setDesconto(BigDecimal desconto) {
        this.desconto = desconto;
    }

    public BigDecimal getValor_total() {
        return valor_total;
    }

    public void setValor_total(BigDecimal valor_total) {
        this.valor_total = valor_total;
    }

    public String getForma_pagamento() {
        return forma_pagamento;
    }

    public void setForma_pagamento(String forma_pagamento) {
        this.forma_pagamento = forma_pagamento;
    }

    public String getObservacoes() {
        return observacoes;
    }

    public void setObservacoes(String observacoes) {
        this.observacoes = observacoes;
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
