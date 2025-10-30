# Dados do Colaborador - Estrutura para API

## 1. DADOS PESSOAIS (Tabela: employees)

### Identificação Básica
- `id` - ID único do colaborador
- `user_id` - ID do usuário no sistema (relacionamento com tabela users)
- `nome` - Nome completo
- `nome_social` - Nome social (opcional)
- `email` - E-mail pessoal/corporativo
- `cpf` - CPF (único)
- `data_nasc` - Data de nascimento

### Informações Pessoais
- `sexo` - Sexo biológico
- `genero` - Identidade de gênero (mulher, homem, nao-binario, outros, prefiro-nao-informar)
- `pronouns` - Pronomes de tratamento
- `estado_civil` - Estado civil (solteiro, casado, divorciado, viuvo, uniao-estavel)
- `tem_filhos` - Possui filhos (sim/não)
- `ate_sete_anos` - Filhos até 7 anos (sim/não)

### Contatos
- `telefone_pessoal` - Telefone pessoal
- `telefone_corporativo` - Possui telefone corporativo (boolean)

## 2. DOCUMENTOS PESSOAIS

### Documentos Básicos
- `rg` - Número do RG
- `pis` - Número do PIS
- `nis` - Número do NIS
- `cnh` - Número da CNH

### Título de Eleitor
- `titulo_eleitor` - Número do título
- `titulo_eleitor_zona` - Zona eleitoral
- `titulo_eleitor_secao` - Seção eleitoral

### Certificado de Reservista
- `reservista_numero` - Número do certificado
- `reservista_serie` - Série
- `reservista_ra` - RA

### Carteira de Trabalho
- `ctps_number` - Número da CTPS
- `ctps_series` - Série da CTPS
- `ctps_issue_date` - Data de emissão

## 3. DADOS CORPORATIVOS

### Vínculo Empregatício
- `cargo_id` - ID do cargo (relacionamento com tabela cargos)
- `unit_id` - ID da unidade (relacionamento com tabela unidades)
- `data_admissao` - Data de admissão
- `salario` - Salário (decimal)
- `status` - Status do colaborador
- `created_by` - Criado por (ID do usuário)

### Configurações Corporativas
- `primeiro_emprego` - É primeiro emprego (boolean)
- `computador_corp` - Possui computador corporativo (boolean)
- `treinamento_matriz` - Participou do treinamento matriz (boolean)
- `substituicao_mao_obra` - É substituição de mão de obra (boolean)

### Dados de Substituição
- `colaborador_desligado_nome` - Nome do colaborador substituído
- `colaborador_desligado_cpf` - CPF do colaborador substituído

## 4. ARQUIVOS/FOTOS DE DOCUMENTOS

### Foto Pessoal
- `foto` - Foto antiga (campo legado)
- `foto_perfil` - Foto de perfil atual

### Documentos Pessoais
- `foto_rg_frente` - Foto da frente do RG
- `foto_rg_verso` - Foto do verso do RG
- `foto_cpf` - Foto do CPF
- `foto_reservista` - Foto do certificado de reservista
- `foto_titulo_eleitor` - Foto do título de eleitor
- `foto_carteira_trabalho` - Foto da carteira de trabalho

### Certidões
- `certidao_nascimento` - Certidão de nascimento (campo legado)
- `foto_certidao_nascimento` - Foto da certidão de nascimento
- `certidao_casamento` - Certidão de casamento (campo legado)
- `foto_certidao_casamento` - Foto da certidão de casamento
- `foto_certidao_filho` - Foto da certidão dos filhos

### Outros Documentos
- `foto_vacina` - Foto do cartão de vacina

## 5. VALIDAÇÃO E CONTROLE

### Status de Validação
- `validation_status` - Status de validação (JSON)
- `validation_notes` - Observações da validação

### Auditoria
- `created_at` - Data de criação do registro
- `updated_at` - Data da última atualização

## 6. DADOS DE DESLIGAMENTO

### Informações de Desligamento (na tabela employees)
- `data_desligamento` - Data do desligamento
- `motivo_desligamento` - Motivo do desligamento
- `observacoes_desligamento` - Observações sobre o desligamento

### Processo de Desligamento (tabela desligamentos)
- `employee_id` - ID do colaborador
- `nome_colaborador` - Nome do colaborador
- `cpf_colaborador` - CPF do colaborador
- `email_colaborador` - E-mail do colaborador
- `data_desligamento` - Data do desligamento
- `motivo_desligamento` - Motivo detalhado
- `observacoes` - Observações do processo
- `processado_por` - Processado por (ID do usuário)
- `status` - Status do processo de desligamento

## 7. DADOS DO USUÁRIO SISTEMA (Tabela: users)

### Acesso ao Sistema
- `id` - ID único do usuário
- `name` - Nome do usuário
- `email` - E-mail de acesso
- `cpf` - CPF (único)
- `password` - Senha (hash)
- `email_verified_at` - Data de verificação do e-mail
- `remember_token` - Token de lembrança

### Permissões e Roles
- Relacionamento com roles (perfis de acesso)
- Relacionamento com permissions (permissões específicas)

## 8. DADOS DO CARGO (Tabela: cargos)

### Informações do Cargo
- `id` - ID único do cargo
- `nome` - Nome do cargo
- `codigo_senior` - Código Senior
- `codigo_cbo` - Código CBO
- `role_id` - ID do perfil de acesso associado

## 9. DADOS DA UNIDADE (Tabela: unidades)

### Informações da Unidade
- `id` - ID único da unidade
- `codigo_filial` - Código da filial
- `nome` - Nome da unidade
- `razao_social` - Razão social
- `cnpj_cei` - CNPJ/CEI
- `codigo_empregadora` - Código da empregadora
- `responsavel_id` - ID do responsável
- `descricao` - Descrição da unidade
- `ativo` - Status ativo/inativo

## 10. DADOS DE TREINAMENTO E DESENVOLVIMENTO

### Trilhas de Treinamento (user_trilhas)
- `user_id` - ID do usuário
- `trilha_id` - ID da trilha
- `data_inicio` - Data de início
- `data_conclusao` - Data de conclusão
- `progresso_percentual` - Progresso em percentual
- `status` - Status da trilha
- `nota_final` - Nota final obtida
- `certificado_gerado` - Certificado foi gerado

### Avaliações (respostas_avaliacao)
- `avaliacao_id` - ID da avaliação
- `user_id` - ID do usuário
- `questao_id` - ID da questão
- `opcao_escolhida_id` - Opção escolhida
- `resposta_dissertativa` - Resposta dissertativa
- `pontos_obtidos` - Pontos obtidos
- `tentativa` - Número da tentativa
- `finalizada` - Avaliação finalizada
- `nota_final` - Nota final
- `aprovado` - Status de aprovação
- `tempo_gasto_minutos` - Tempo gasto
- `data_inicio` - Data de início
- `data_finalizacao` - Data de finalização

## 11. ESTRUTURA SUGERIDA PARA API

```json
{
  "colaborador": {
    "id": "integer",
    "dados_pessoais": {
      "nome": "string",
      "nome_social": "string|null",
      "email": "string",
      "cpf": "string",
      "data_nascimento": "date",
      "sexo": "string|null",
      "genero": "enum|null",
      "pronouns": "string|null",
      "estado_civil": "enum|null",
      "tem_filhos": "enum|null",
      "filhos_ate_sete_anos": "enum|null",
      "telefone_pessoal": "string|null"
    },
    "documentos": {
      "rg": "string|null",
      "pis": "string|null",
      "nis": "string|null",
      "cnh": "string|null",
      "titulo_eleitor": {
        "numero": "string|null",
        "zona": "string|null",
        "secao": "string|null"
      },
      "reservista": {
        "numero": "string|null",
        "serie": "string|null",
        "ra": "string|null"
      },
      "ctps": {
        "numero": "string|null",
        "serie": "string|null",
        "data_emissao": "date|null"
      }
    },
    "dados_corporativos": {
      "cargo": {
        "id": "integer",
        "nome": "string",
        "codigo_senior": "string",
        "codigo_cbo": "string"
      },
      "unidade": {
        "id": "integer",
        "nome": "string",
        "codigo_filial": "string",
        "cnpj_cei": "string"
      },
      "data_admissao": "date|null",
      "salario": "decimal|null",
      "status": "string",
      "primeiro_emprego": "boolean",
      "telefone_corporativo": "boolean",
      "computador_corporativo": "boolean",
      "treinamento_matriz": "boolean",
      "substituicao_mao_obra": "boolean"
    },
    "arquivos": {
      "foto_perfil": "string|null",
      "documentos": {
        "rg_frente": "string|null",
        "rg_verso": "string|null",
        "cpf": "string|null",
        "reservista": "string|null",
        "titulo_eleitor": "string|null",
        "carteira_trabalho": "string|null",
        "certidao_nascimento": "string|null",
        "certidao_casamento": "string|null",
        "certidao_filhos": "string|null",
        "cartao_vacina": "string|null"
      }
    },
    "validacao": {
      "status": "json|null",
      "observacoes": "text|null"
    },
    "desligamento": {
      "data": "date|null",
      "motivo": "string|null",
      "observacoes": "text|null",
      "status_processo": "string|null"
    },
    "treinamentos": [
      {
        "trilha_id": "integer",
        "nome_trilha": "string",
        "data_inicio": "datetime|null",
        "data_conclusao": "datetime|null",
        "progresso_percentual": "decimal",
        "status": "string",
        "nota_final": "decimal|null",
        "certificado_gerado": "boolean"
      }
    ],
    "avaliacoes": [
      {
        "avaliacao_id": "integer",
        "nome_avaliacao": "string",
        "nota_final": "decimal|null",
        "aprovado": "boolean|null",
        "data_realizacao": "datetime|null",
        "tentativas": "integer"
      }
    ],
    "auditoria": {
      "criado_em": "datetime",
      "atualizado_em": "datetime",
      "criado_por": "integer"
    }
  }
}
```

## 12. OBSERVAÇÕES IMPORTANTES

1. **Campos Obrigatórios**: nome, email, cpf, data_nascimento
2. **Campos Únicos**: cpf (tanto em users quanto em employees)
3. **Relacionamentos**: cargo_id, unit_id, user_id são chaves estrangeiras
4. **Arquivos**: Todos os campos de foto/documento são caminhos para arquivos
5. **Validação**: O campo validation_status é JSON e pode conter status específicos por documento
6. **Desligamento**: Existe tanto na tabela employees quanto em uma tabela específica de desligamentos
7. **Treinamentos**: Relacionamento many-to-many através de trilhas e avaliações
8. **Permissões**: Sistema de roles e permissions do Spatie Laravel Permission

Esta estrutura contempla todos os dados relacionados aos colaboradores no sistema e pode ser utilizada como base para a integração com APIs externas.