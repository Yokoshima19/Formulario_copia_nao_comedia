# 🧪 Guia de Testes - Formulário de Admissão

## 📋 Testes Criados

### 1. **Testes Unitários** (`tests/Unit/`)
- `AdmissaoRequestTest.php` - Validações do FormRequest
- `EmployeeModelTest.php` - Modelo Employee e relacionamentos

### 2. **Testes de Feature** (`tests/Feature/`)
- `AdmissaoControllerTest.php` - Funcionalidades do controller
- `FileUploadTest.php` - Upload e manipulação de arquivos

### 3. **Factories** (`database/factories/`)
- `EmployeeFactory.php` - Dados fake para Employee
- `CargoFactory.php` - Dados fake para Cargo
- `UnitFactory.php` - Dados fake para Unit

## 🚀 Como Executar os Testes

### Comandos Básicos:

```bash
# Executar todos os testes
php artisan test

# Executar apenas testes unitários
php artisan test tests/Unit

# Executar apenas testes de feature
php artisan test tests/Feature

# Executar teste específico
php artisan test --filter="nome_do_teste"

# Executar com relatório de cobertura
php artisan test --coverage-text
```

### Script Automatizado:
```bash
# Windows
run-tests.bat

# Ou manualmente:
php artisan test --coverage-html=storage/app/coverage-report
```

## 📊 Cobertura dos Testes

### ✅ **Funcionalidades Testadas:**

**Validações:**
- Campos obrigatórios
- Formato de email
- Enum de sexo/gênero
- Validação de arquivos

**Controller:**
- Criação de colaborador
- Edição de colaborador
- Visualização de dados
- Exclusão de colaborador
- Autenticação necessária

**Upload de Arquivos:**
- Upload de múltiplos arquivos
- Validação de tipos de arquivo
- Substituição de arquivos antigos
- Nomenclatura correta dos arquivos

**Modelo:**
- Relacionamentos (Cargo, Unit, User)
- Campos fillable
- Casts de atributos
- Criação com dados válidos

## 🎯 **Cenários de Teste Cobertos:**

1. **Casos de Sucesso:**
   - Criação com dados válidos
   - Upload de arquivos corretos
   - Edição de dados existentes

2. **Casos de Erro:**
   - Dados inválidos
   - Campos obrigatórios faltando
   - Tipos de arquivo inválidos
   - Acesso sem autenticação

3. **Edge Cases:**
   - Substituição de arquivos
   - Validações condicionais
   - Relacionamentos inexistentes

## 📈 **Resultados Esperados:**

```
Tests: XX passed
Duration: X.XXs
Coverage: XX%
```

## 🔧 **Configuração:**

- **Banco de Dados:** SQLite em memória (`:memory:`)
- **Storage:** Fake disk para testes de upload
- **Autenticação:** Usuários fake com roles

## 📝 **Adicionando Novos Testes:**

1. Criar arquivo na pasta apropriada (`tests/Unit` ou `tests/Feature`)
2. Estender `TestCase`
3. Usar `RefreshDatabase` para testes com banco
4. Nomear métodos com `test_` ou usar `/** @test */`

Exemplo:
```php
/** @test */
public function it_does_something()
{
    // Arrange
    $data = ['campo' => 'valor'];
    
    // Act
    $result = $this->post('/route', $data);
    
    // Assert
    $result->assertStatus(200);
}
```