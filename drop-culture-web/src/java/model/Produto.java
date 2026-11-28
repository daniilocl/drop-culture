package model;

import java.util.Date;

public class Produto {

    // Atributos do produto de acordo com a tabela do banco de dados
    private int id_produto;
    private int id_categoria;
    private String sku;
    private String nome;
    private String marca;
    private String modelo;
    private String tamanho_br;
    private String cor;
    private String descricao;
    private double preco;
    private int estoque;
    private String imagem_url;
    private boolean ativo;
    private Date criado_em;
    private Date atualizado_em;

    // Construtor vazio
    public Produto() {
    }

    public int getId_produto() {
        return id_produto;
    }

    public void setId_produto(int id_produto) {
        this.id_produto = id_produto;
    }

    public int getId_categoria() {
        return id_categoria;
    }

    public void setId_categoria(int id_categoria) {
        this.id_categoria = id_categoria;
    }

    public String getSku() {
        return sku;
    }

    public void setSku(String sku) {
        this.sku = sku;
    }

    public String getNome() {
        return nome;
    }

    public void setNome(String nome) {
        this.nome = nome;
    }

    public String getMarca() {
        return marca;
    }

    public void setMarca(String marca) {
        this.marca = marca;
    }

    public String getModelo() {
        return modelo;
    }

    public void setModelo(String modelo) {
        this.modelo = modelo;
    }

    public String getTamanho_br() {
        return tamanho_br;
    }

    public void setTamanho_br(String tamanho_br) {
        this.tamanho_br = tamanho_br;
    }

    public String getCor() {
        return cor;
    }

    public void setCor(String cor) {
        this.cor = cor;
    }

    public String getDescricao() {
        return descricao;
    }

    public void setDescricao(String descricao) {
        this.descricao = descricao;
    }

    public double getPreco() {
        return preco;
    }

    public void setPreco(double preco) {
        this.preco = preco;
    }

    public int getEstoque() {
        return estoque;
    }

    public void setEstoque(int estoque) {
        this.estoque = estoque;
    }

    public String getImagem_url() {
        return imagem_url;
    }

    public void setImagem_url(String imagem_url) {
        this.imagem_url = imagem_url;
    }

    public boolean isAtivo() {
        return ativo;
    }

    public void setAtivo(boolean ativo) {
        this.ativo = ativo;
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

    public Produto(int id_produto, int id_categoria, String sku, String nome, String marca, String modelo, String tamanho_br, String cor, String descricao, double preco, int estoque, String imagem_url, boolean ativo, Date criado_em, Date atualizado_em) {
        this.id_produto = id_produto;
        this.id_categoria = id_categoria;
        this.sku = sku;
        this.nome = nome;
        this.marca = marca;
        this.modelo = modelo;
        this.tamanho_br = tamanho_br;
        this.cor = cor;
        this.descricao = descricao;
        this.preco = preco;
        this.estoque = estoque;
        this.imagem_url = imagem_url;
        this.ativo = ativo;
        this.criado_em = criado_em;
        this.atualizado_em = atualizado_em;
    }

}
