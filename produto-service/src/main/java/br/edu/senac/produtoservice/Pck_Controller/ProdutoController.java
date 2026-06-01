package br.edu.senac.produtoservice.Pck_Controller;

import java.sql.SQLException;
import java.util.List;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import br.edu.senac.produtoservice.Pck_Model.ProdutoModel;
import br.edu.senac.produtoservice.Pck_Persistencia.PersistenciaProduto;

@RestController
@RequestMapping("/produtos")
public class ProdutoController {
    private final PersistenciaProduto persistenciaProduto = new PersistenciaProduto();

    // GET /produtos -> List all products
    @GetMapping
    public ResponseEntity<?> listar() {
        try {
            List<ProdutoModel> lista = persistenciaProduto.listarProduto();
            return ResponseEntity.ok(lista);
        } catch (SQLException e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body("Erro ao acessar o banco de dados: " + e.getMessage());
        }
    }

    // GET /produtos/{codigo} -> Get product by code
    @GetMapping("/{codigo}")
    public ResponseEntity<?> buscarPorCodigo(@PathVariable int codigo) {
        try {
            ProdutoModel produto = persistenciaProduto.buscarProdutoPorCodigo(codigo);
            if (produto == null) {
                return ResponseEntity.status(HttpStatus.NOT_FOUND)
                        .body("Produto nao encontrado para o codigo: " + codigo);
            }
            return ResponseEntity.ok(produto);
        } catch (SQLException e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body("Erro ao acessar o banco de dados: " + e.getMessage());
        }
    }

    // POST /produtos -> Register new product
    @PostMapping
    public ResponseEntity<?> cadastrar(@RequestBody ProdutoModel produto) {
        try {
            // A model valida automaticamente no set do Jackson
            persistenciaProduto.inserirProduto(produto);
            return ResponseEntity.status(HttpStatus.CREATED).body("Produto cadastrado com sucesso!");
        } catch (IllegalArgumentException e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(e.getMessage());
        } catch (SQLException e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body("Erro ao cadastrar produto no banco: " + e.getMessage());
        }
    }

    // PUT /produtos/{codigo} -> Update existing product
    @PutMapping("/{codigo}")
    public ResponseEntity<?> atualizar(@PathVariable int codigo, @RequestBody ProdutoModel produto) {
        try {
            // Garante que o código na URL seja o código atualizado no modelo
            produto.setA03_codigo(codigo);
            
            // Verifica se o produto existe
            ProdutoModel existente = persistenciaProduto.buscarProdutoPorCodigo(codigo);
            if (existente == null) {
                return ResponseEntity.status(HttpStatus.NOT_FOUND)
                        .body("Produto nao encontrado para atualizacao. Codigo: " + codigo);
            }
            
            persistenciaProduto.atualizarProduto(produto);
            return ResponseEntity.ok("Produto atualizado com sucesso!");
        } catch (IllegalArgumentException e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(e.getMessage());
        } catch (SQLException e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body("Erro ao atualizar produto no banco: " + e.getMessage());
        }
    }

    // DELETE /produtos/{codigo} -> Delete product by code
    @DeleteMapping("/{codigo}")
    public ResponseEntity<?> excluir(@PathVariable int codigo) {
        try {
            ProdutoModel existente = persistenciaProduto.buscarProdutoPorCodigo(codigo);
            if (existente == null) {
                return ResponseEntity.status(HttpStatus.NOT_FOUND)
                        .body("Produto nao encontrado para exclusao. Codigo: " + codigo);
            }
            
            persistenciaProduto.excluirProduto(codigo);
            return ResponseEntity.ok("Produto excluido com sucesso!");
        } catch (SQLException e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body("Erro ao excluir produto no banco: " + e.getMessage());
        }
    }

    // Tratamento global de exceções IllegalArgumentException na controller
    @ExceptionHandler(IllegalArgumentException.class)
    public ResponseEntity<String> handleIllegalArgument(IllegalArgumentException e) {
        return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(e.getMessage());
    }
}
