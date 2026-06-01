import urllib.request
import json
import urllib.error

base_url = "http://localhost:8082/produtos"

def send_request(method, url, data=None):
    req = urllib.request.Request(url, method=method)
    if data:
        req.add_header('Content-Type', 'application/json')
        json_data = json.dumps(data).encode('utf-8')
    else:
        json_data = None
        
    try:
        with urllib.request.urlopen(req, data=json_data) as response:
            status = response.status
            body = response.read().decode('utf-8')
            try:
                parsed_body = json.loads(body)
                return status, parsed_body
            except json.JSONDecodeError:
                return status, body
    except urllib.error.HTTPError as e:
        body = e.read().decode('utf-8')
        return e.code, body
    except Exception as e:
        return "ERROR", str(e)

def run_all_tests():
    print("=" * 60)
    print("INICIANDO TESTES DO PRODUTO-SERVICE")
    print("=" * 60)

    # 1. Listar produtos
    print("\n[Teste 1] GET /produtos (Listar produtos inicial)")
    status, res = send_request("GET", base_url)
    print(f"Status: {status}")
    print(f"Resposta:\n{json.dumps(res, indent=2) if isinstance(res, list) else res}")

    # 2. Cadastrar produto
    print("\n[Teste 2] POST /produtos (Cadastrar produto 'Mouse Gamer')")
    new_product = {
        "a03_nome": "Mouse Gamer",
        "a03_valor_unitario": 85.90,
        "a03_quantidade_estoque": 20
    }
    status, res = send_request("POST", base_url, new_product)
    print(f"Status: {status}")
    print(f"Resposta: {res}")

    # 3. Listar produtos apos cadastro
    print("\n[Teste 3] GET /produtos (Listar apos cadastro)")
    status, res = send_request("GET", base_url)
    print(f"Status: {status}")
    print(f"Resposta:\n{json.dumps(res, indent=2) if isinstance(res, list) else res}")

    # Encontrar o ID do produto cadastrado
    test_id = 1
    if isinstance(res, list) and len(res) > 0:
        for p in res:
            if p.get("a03_nome") == "Mouse Gamer":
                test_id = p.get("a03_codigo")
                break

    # 4. Buscar produto por codigo
    print(f"\n[Teste 4] GET /produtos/{test_id} (Buscar por codigo)")
    status, res = send_request("GET", f"{base_url}/{test_id}")
    print(f"Status: {status}")
    print(f"Resposta:\n{json.dumps(res, indent=2) if isinstance(res, dict) else res}")

    # 5. Atualizar produto
    print(f"\n[Teste 5] PUT /produtos/{test_id} (Atualizar 'Teclado Mecanico')")
    updated_product = {
        "a03_nome": "Teclado Mecanico",
        "a03_valor_unitario": 180.00,
        "a03_quantidade_estoque": 15
    }
    status, res = send_request("PUT", f"{base_url}/{test_id}", updated_product)
    print(f"Status: {status}")
    print(f"Resposta: {res}")

    # 6. Teste de erro: sem nome
    print("\n[Teste 6] POST /produtos (Erro: Sem Nome)")
    invalid_product_1 = {
        "a03_nome": "",
        "a03_valor_unitario": 50.00,
        "a03_quantidade_estoque": 10
    }
    status, res = send_request("POST", base_url, invalid_product_1)
    print(f"Status: {status}")
    print(f"Resposta: {res}")

    # 7. Teste de erro: valor zerado
    print("\n[Teste 7] POST /produtos (Erro: Valor Zerado)")
    invalid_product_2 = {
        "a03_nome": "Cabo HDMI",
        "a03_valor_unitario": 0,
        "a03_quantidade_estoque": 10
    }
    status, res = send_request("POST", base_url, invalid_product_2)
    print(f"Status: {status}")
    print(f"Resposta: {res}")

    # 8. Teste de erro: estoque negativo
    print("\n[Teste 8] POST /produtos (Erro: Estoque Negativo)")
    invalid_product_3 = {
        "a03_nome": "Monitor",
        "a03_valor_unitario": 900.00,
        "a03_quantidade_estoque": -5
    }
    status, res = send_request("POST", base_url, invalid_product_3)
    print(f"Status: {status}")
    print(f"Resposta: {res}")

    # 9. Excluir produto
    print(f"\n[Teste 9] DELETE /produtos/{test_id} (Excluir produto)")
    status, res = send_request("DELETE", f"{base_url}/{test_id}")
    print(f"Status: {status}")
    print(f"Resposta: {res}")

    print("\n" + "=" * 60)
    print("FIM DOS TESTES")
    print("=" * 60)

if __name__ == "__main__":
    run_all_tests()
