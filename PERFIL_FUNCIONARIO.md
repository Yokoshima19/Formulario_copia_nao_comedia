# Configuração do Perfil de Funcionário

## Resumo das Alterações

O perfil de **Funcionário** foi configurado para ter acesso limitado ao sistema, com apenas as permissões básicas necessárias.

## Permissões do Perfil Funcionário

O perfil `Funcionario` possui as seguintes permissões:

1. **ver painel** - Permite acesso ao dashboard principal
2. **acessar capacitacao usuario** - Permite acesso ao menu "Capacitação Usuário"
3. **ver meu perfil** - Permite acesso e edição do próprio perfil

## Menus Visíveis para Funcionários

- **Dashboard** - Página inicial do sistema
- **Capacitação Usuário** - Acesso às trilhas de capacitação disponíveis
- **Meu Perfil** - Edição dos dados pessoais e senha

## Menus Ocultos para Funcionários

- **Admissões** - Restrito a usuários com permissão `gerenciar usuarios`
- **Desligamentos** - Restrito a usuários com permissão `gerenciar usuarios`
- **Capacitação** (Treinamentos/Trilhas/Gestão) - Restrito a usuários com permissão `gerenciar usuarios`
- **Administração** - Restrito a usuários com permissão `gerenciar usuarios`

## Arquivos Modificados

1. **database/seeders/PermissionsSeeder.php** - Adicionadas novas permissões e configuração do perfil
2. **resources/views/master/admin.blade.php** - Implementadas verificações de permissão no menu
3. **routes/web.php** - Adicionados middlewares de permissão nas rotas
4. **app/Http/Middleware/CheckDashboardAccess.php** - Novo middleware (criado mas não usado)
5. **bootstrap/app.php** - Registrado novo middleware

## Como Aplicar as Configurações

Execute o script de configuração:

```bash
configurar-funcionario.bat
```

Ou execute manualmente:

```bash
php artisan db:seed --class=PermissionsSeeder
php artisan permission:cache-reset
```

## Testando a Configuração

1. Crie um usuário com perfil "Funcionario"
2. Faça login com esse usuário
3. Verifique se apenas os menus permitidos estão visíveis:
   - Capacitação Usuário
   - Meu Perfil
   - Dashboard (página inicial)

## Acesso do Perfil Master

O perfil **Master** tem acesso TOTAL e IRRESTRITO a:
- Todos os menus do sistema
- Todas as rotas e funcionalidades
- Todas as permissões existentes
- Funcionalidades exclusivas (Configuração de Médias, Test Runner)

## Observações Importantes

- O perfil `Master` SEMPRE terá acesso total, independente das permissões
- Outros perfis (RH, Financeiro) mantêm suas permissões específicas
- A configuração usa `role_or_permission` para garantir acesso do Master
- As permissões são verificadas tanto no frontend (menus) quanto no backend (rotas)