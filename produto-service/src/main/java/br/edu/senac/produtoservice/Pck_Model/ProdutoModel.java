package br.edu.senac.produtoservice.Pck_Model;

public class ProdutoModel {
    private int a03_codigo;
    private String a03_nome;
    private double a03_valor_unitario;
    private int a03_quantidade_estoque;

    public ProdutoModel() {}

    public int getA03_codigo() {
        return a03_codigo;
    }

    public void setA03_codigo(int a03_codigo) {
        if (a03_codigo < 0) {
            throw new IllegalArgumentException("Codigo nao pode ser negativo");
        }
        this.a03_codigo = a03_codigo;
    }

    public String getA03_nome() {
        return a03_nome;
    }

    public void setA03_nome(String a03_nome) {
        if (a03_nome == null || a03_nome.trim().isEmpty()) {
            throw new IllegalArgumentException("Nome do produto e obrigatorio");
        }
        if (a03_nome.length() > 50) {
            throw new IllegalArgumentException("Nome do produto deve ter no maximo 50 caracteres");
        }
        this.a03_nome = a03_nome;
    }

    public double getA03_valor_unitario() {
        return a03_valor_unitario;
    }

    public void setA03_valor_unitario(double a03_valor_unitario) {
        if (a03_valor_unitario <= 0) {
            throw new IllegalArgumentException("Valor unitario deve ser maior que zero");
        }
        this.a03_valor_unitario = a03_valor_unitario;
    }

    public int getA03_quantidade_estoque() {
        return a03_quantidade_estoque;
    }

    public void setA03_quantidade_estoque(int a03_quantidade_estoque) {
        if (a03_quantidade_estoque < 0) {
            throw new IllegalArgumentException("Estoque nao pode ser negativo");
        }
        this.a03_quantidade_estoque = a03_quantidade_estoque;
    }
}
