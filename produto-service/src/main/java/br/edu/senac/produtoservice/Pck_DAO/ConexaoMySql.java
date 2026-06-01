package br.edu.senac.produtoservice.Pck_DAO;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConexaoMySql {
    private Connection oConexao;

    // Database connection details matching the activity instructions
    private String url = "jdbc:mysql://localhost:3306/testespring";
    private String usuario = "root";
    private String senha = "mysql4@11";

    public Connection getConexao() throws SQLException {
        oConexao = DriverManager.getConnection(url, usuario, senha);
        return oConexao;
    }

    public Connection getConexao(String login, String senha) throws SQLException {
        oConexao = DriverManager.getConnection(url, login, senha);
        return oConexao;
    }

    public void desconectar() {
        try {
            if (oConexao != null && !oConexao.isClosed()) {
                oConexao.close();
            }
        } catch (Exception erro) {
            erro.printStackTrace();
        }
    }
}
