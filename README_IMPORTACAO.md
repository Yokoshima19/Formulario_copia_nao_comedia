# Sistema de Importação Genérico

## Arquitetura Implementada

### Componentes Principais:
- **ImporterInterface**: Interface base para todos os importadores
- **ImportService**: Service principal que coordena a importação
- **CsvProcessor**: Processador otimizado com chunks de 1000 registros
- **ImportResult**: Classe para resultado da importação
- **ImportableTrait**: Trait para controllers com funcionalidade de importação

### Como Usar:

#### 1. Para usar em um Controller existente:
```php
use App\Http\Controllers\Traits\ImportableTrait;
use App\Importers\CargoImporter;

class CargosController extends Controller
{
    use ImportableTrait;
    
    public function importarCsv(Request $request)
    {
        return $this->importCsv($request, CargoImporter::class);
    }
}
```

#### 2. Para criar um novo importador:
```php
namespace App\Importers;

use App\Contracts\ImporterInterface;

class NovoImporter implements ImporterInterface
{
    public function validate(array $row): bool
    {
        // Validação dos dados da linha
        return !empty($row['campo_obrigatorio']);
    }

    public function transform(array $row): array
    {
        // Transformação dos dados
        return [
            'campo' => trim($row['campo']),
            'valor' => (float) $row['valor']
        ];
    }

    public function getUniqueKeys(): array
    {
        // Chaves para upsert
        return ['codigo'];
    }

    public function getModel(): string
    {
        return MinhaModel::class;
    }

    public function getRequiredColumns(): array
    {
        // Colunas obrigatórias no CSV
        return ['campo_obrigatorio'];
    }
}
```

#### 3. Registrar no config/importers.php:
```php
return [
    'cargos' => \App\Importers\CargoImporter::class,
    'novo_tipo' => \App\Importers\NovoImporter::class,
];
```

### Vantagens:
- ✅ **Performance**: Processamento em chunks de 1000 registros
- ✅ **Flexibilidade**: Cada tabela tem seu próprio importador
- ✅ **Reutilização**: Código genérico para qualquer importação
- ✅ **Validação**: Validação customizável por importador
- ✅ **Logs**: Sistema completo de logging
- ✅ **Transações**: Rollback automático em caso de erro
- ✅ **Encoding**: Detecção automática de encoding (UTF-8, ISO-8859-1, Windows-1252)

### Formato CSV Esperado:
```
nome;codigo_senior;codigo_cbo;salario
Desenvolvedor;DEV001;317110;5000.00
Analista;ANA001;252515;4500.50
```

### Uso Futuro:
Para criar importação para uma nova tabela, basta:
1. Criar o importador implementando `ImporterInterface`
2. Adicionar o trait `ImportableTrait` no controller
3. Criar o método `importarCsv()` chamando `$this->importCsv($request, SeuImporter::class)`