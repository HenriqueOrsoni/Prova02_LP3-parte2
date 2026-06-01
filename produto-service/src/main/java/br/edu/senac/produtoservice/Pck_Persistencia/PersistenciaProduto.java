package br.edu.senac.produtoservice.Pck_Persistencia;

import java.sql.CallableStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import br.edu.senac.produtoservice.Pck_DAO.ConexaoMySql;
import br.edu.senac.produtoservice.Pck_Model.ProdutoModel;

public class PersistenciaProduto {
    private CallableStatement oCall;
    private ConexaoMySql oConectar = new ConexaoMySql();
    private ResultSet oResultSet;

    // insere produto usando procedure
    public void inserirProduto(ProdutoModel objProduto) throws SQLException {
        oCall = oConectar.getConexao().prepareCall("{call PROC_INS_PRODUTO_03(?,?,?)}");
        oCall.setString(1, objProduto.getA03_nome());
        oCall.setBigDecimal(2, java.math.BigDecimal.valueOf(objProduto.getA03_valor_unitario()));
        oCall.setInt(3, objProduto.getA03_quantidade_estoque());
        oCall.execute();
        oCall.close();
        oConectar.desconectar();
    }

    // atualiza produto usando procedure
    public void atualizarProduto(ProdutoModel objProduto) throws SQLException {
        oCall = oConectar.getConexao().prepareCall("{call PROC_UPD_PRODUTO_03(?,?,?,?)}");
        oCall.setInt(1, objProduto.getA03_codigo());
        oCall.setString(2, objProduto.getA03_nome());
        oCall.setBigDecimal(3, java.math.BigDecimal.valueOf(objProduto.getA03_valor_unitario()));
        oCall.setInt(4, objProduto.getA03_quantidade_estoque());
        oCall.execute();
        oCall.close();
        oConectar.desconectar();
    }

    // exclui produto usando procedure
    public void excluirProduto(int codigo) throws SQLException {
        oCall = oConectar.getConexao().prepareCall("{call PROC_DEL_PRODUTO_03(?)}");
        oCall.setInt(1, codigo);
        oCall.execute();
        oCall.close();
        oConectar.desconectar();
    }

    // consulta produto por codigo
    public ProdutoModel buscarProdutoPorCodigo(int codigo) throws SQLException {
        ProdutoModel objProduto = null;
        oCall = oConectar.getConexao().prepareCall("{call PROC_SEL_PRODUTO_ID_03(?)}");
        oCall.setInt(1, codigo);
        oResultSet = oCall.executeQuery();
        if (oResultSet.next()) {
            objProduto = new ProdutoModel();
            objProduto.setA03_codigo(oResultSet.getInt("A03_codigo"));
            objProduto.setA03_nome(oResultSet.getString("A03_nome"));
            objProduto.setA03_valor_unitario(oResultSet.getDouble("A03_valor_unitario"));
            objProduto.setA03_quantidade_estoque(oResultSet.getInt("A03_quantidade_estoque"));
        }
        oResultSet.close();
        oCall.close();
        oConectar.desconectar();
        return objProduto;
    }

    // consulta todos os produtos
    public ArrayList<ProdutoModel> listarProduto() throws SQLException {
        ArrayList<ProdutoModel> lista = new ArrayList<>();
        oCall = oConectar.getConexao().prepareCall("{call PROC_SEL_PRODUTO_03()}");
        oResultSet = oCall.executeQuery();
        while (oResultSet.next()) {
            ProdutoModel objProduto = new ProdutoModel();
            objProduto.setA03_codigo(oResultSet.getInt("A03_codigo"));
            objProduto.setA03_nome(oResultSet.getString("A03_nome"));
            objProduto.setA03_valor_unitario(oResultSet.getDouble("A03_valor_unitario"));
            objProduto.setA03_quantidade_estoque(oResultSet.getInt("A03_quantidade_estoque"));
            lista.add(objProduto);
        }
        oResultSet.close();
        oCall.close();
        oConectar.desconectar();
        return lista;
    }
}
