-- --------------------------------------------------------
-- Servidor:                     127.0.0.1
-- Versão do servidor:           9.2.0 - MySQL Community Server - GPL
-- OS do Servidor:               Win64
-- HeidiSQL Versão:              12.12.0.7135
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

-- Copiando estrutura para tabela formularios.avaliacao_avaliadores
CREATE TABLE IF NOT EXISTS `avaliacao_avaliadores` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `avaliacao_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `avaliacao_avaliadores_avaliacao_id_user_id_unique` (`avaliacao_id`,`user_id`),
  KEY `avaliacao_avaliadores_user_id_foreign` (`user_id`),
  CONSTRAINT `avaliacao_avaliadores_avaliacao_id_foreign` FOREIGN KEY (`avaliacao_id`) REFERENCES `avaliacoes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `avaliacao_avaliadores_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.avaliacao_conferentes
CREATE TABLE IF NOT EXISTS `avaliacao_conferentes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `avaliacao_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `avaliacao_conferentes_avaliacao_id_user_id_unique` (`avaliacao_id`,`user_id`),
  KEY `avaliacao_conferentes_user_id_foreign` (`user_id`),
  CONSTRAINT `avaliacao_conferentes_avaliacao_id_foreign` FOREIGN KEY (`avaliacao_id`) REFERENCES `avaliacoes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `avaliacao_conferentes_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.avaliacoes
CREATE TABLE IF NOT EXISTS `avaliacoes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `treinamento_id` bigint unsigned NOT NULL,
  `nome` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descricao` text COLLATE utf8mb4_unicode_ci,
  `instrucoes` text COLLATE utf8mb4_unicode_ci,
  `tempo_limite_minutos` int DEFAULT NULL,
  `nota_minima_aprovacao` decimal(3,1) NOT NULL DEFAULT '7.0',
  `tentativas_maximas` int NOT NULL DEFAULT '3',
  `ordem` int NOT NULL DEFAULT '1',
  `ativa` tinyint(1) NOT NULL DEFAULT '1',
  `criado_por` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `avaliacoes_criado_por_foreign` (`criado_por`),
  KEY `avaliacoes_treinamento_id_ordem_index` (`treinamento_id`,`ordem`),
  CONSTRAINT `avaliacoes_criado_por_foreign` FOREIGN KEY (`criado_por`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `avaliacoes_treinamento_id_foreign` FOREIGN KEY (`treinamento_id`) REFERENCES `treinamentos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.bancos
CREATE TABLE IF NOT EXISTS `bancos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `codigo` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nome` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `bancos_codigo_unique` (`codigo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.cache
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.cache_locks
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.cargos
CREATE TABLE IF NOT EXISTS `cargos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `salario` decimal(10,2) DEFAULT NULL,
  `codigo_senior` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo_cbo` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT '1',
  `role_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `cargos_nome_unique` (`nome`),
  KEY `cargos_role_id_foreign` (`role_id`),
  CONSTRAINT `cargos_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=243 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.cargo_atribuicoes
CREATE TABLE IF NOT EXISTS `cargo_atribuicoes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `cargo_id` bigint unsigned NOT NULL,
  `requer_cnh` tinyint(1) NOT NULL DEFAULT '0',
  `requer_certificado_formacao` tinyint(1) NOT NULL DEFAULT '0',
  `requer_comprovante_escolaridade` tinyint(1) NOT NULL DEFAULT '1',
  `requer_certificado_reservista` tinyint(1) NOT NULL DEFAULT '0',
  `requer_telefone_corporativo` tinyint(1) NOT NULL DEFAULT '0',
  `requer_computador_corporativo` tinyint(1) NOT NULL DEFAULT '0',
  `requer_treinamento_matriz` tinyint(1) NOT NULL DEFAULT '0',
  `fornece_vale_transporte` tinyint(1) NOT NULL DEFAULT '1',
  `valor_vale_transporte` decimal(8,2) DEFAULT NULL,
  `nivel_escolaridade_minima` enum('fundamental','medio','tecnico','superior','pos_graduacao') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'medio',
  `experiencia_minima_meses` int DEFAULT NULL,
  `descricao_atividades` text COLLATE utf8mb4_unicode_ci,
  `observacoes` text COLLATE utf8mb4_unicode_ci,
  `ativo` tinyint(1) NOT NULL DEFAULT '1',
  `tipo_contrato` enum('clt','pj','estagio','temporario') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'clt',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `cargo_atribuicoes_cargo_id_foreign` (`cargo_id`),
  CONSTRAINT `cargo_atribuicoes_cargo_id_foreign` FOREIGN KEY (`cargo_id`) REFERENCES `cargos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.cargo_trilhas
CREATE TABLE IF NOT EXISTS `cargo_trilhas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `cargo_id` bigint unsigned NOT NULL,
  `trilha_id` bigint unsigned NOT NULL,
  `obrigatoria` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `cargo_trilhas_cargo_id_trilha_id_unique` (`cargo_id`,`trilha_id`),
  KEY `cargo_trilhas_cargo_id_index` (`cargo_id`),
  KEY `cargo_trilhas_trilha_id_index` (`trilha_id`),
  CONSTRAINT `cargo_trilhas_cargo_id_foreign` FOREIGN KEY (`cargo_id`) REFERENCES `cargos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `cargo_trilhas_trilha_id_foreign` FOREIGN KEY (`trilha_id`) REFERENCES `trilhas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=469 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.cartoes_transporte
CREATE TABLE IF NOT EXISTS `cartoes_transporte` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `employee_id` bigint unsigned NOT NULL,
  `tipo_cartao` enum('riocard','jae') COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero_cartao` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `vinculado_empresa` tinyint(1) NOT NULL DEFAULT '0',
  `empresa_vinculada` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nome_titular` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cpf_titular` varchar(14) COLLATE utf8mb4_unicode_ci NOT NULL,
  `data_emissao` date DEFAULT NULL,
  `data_validade` date DEFAULT NULL,
  `valor_credito` decimal(8,2) DEFAULT NULL,
  `status` enum('ativo','bloqueado','cancelado') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ativo',
  `observacoes` text COLLATE utf8mb4_unicode_ci,
  `foto_cartao` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `comprovante_recarga` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `data_entrega` date DEFAULT NULL,
  `responsavel_entrega` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `cartoes_transporte_numero_cartao_unique` (`numero_cartao`),
  KEY `cartoes_transporte_employee_id_index` (`employee_id`),
  KEY `cartoes_transporte_tipo_cartao_status_index` (`tipo_cartao`,`status`),
  CONSTRAINT `cartoes_transporte_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.dados_bancarios
CREATE TABLE IF NOT EXISTS `dados_bancarios` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `employee_id` bigint unsigned NOT NULL,
  `banco_id` bigint unsigned NOT NULL,
  `agencia` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `agencia_digito` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `conta` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `conta_digito` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_conta` enum('corrente','poupanca') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'corrente',
  `chave_pix` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tipo_chave_pix` enum('cpf','email','telefone','aleatoria') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `titular` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cpf_titular` varchar(14) COLLATE utf8mb4_unicode_ci NOT NULL,
  `operacao` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `dados_bancarios_employee_id_foreign` (`employee_id`),
  KEY `dados_bancarios_banco_id_foreign` (`banco_id`),
  CONSTRAINT `dados_bancarios_banco_id_foreign` FOREIGN KEY (`banco_id`) REFERENCES `bancos` (`id`),
  CONSTRAINT `dados_bancarios_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.dependentes
CREATE TABLE IF NOT EXISTS `dependentes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `employee_id` bigint unsigned NOT NULL,
  `nome` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `data_nascimento_dep` date NOT NULL,
  `certidao_nascimento` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `caderneta_vacinacao_frente` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `caderneta_vacinacao_verso` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cpf` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `declaracao_escolaridade` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `dependentes_employee_id_foreign` (`employee_id`),
  CONSTRAINT `dependentes_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.desligamentos
CREATE TABLE IF NOT EXISTS `desligamentos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `employee_id` bigint unsigned NOT NULL,
  `nome_colaborador` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cpf_colaborador` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_colaborador` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `data_desligamento` date NOT NULL,
  `motivo_desligamento` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `observacoes` text COLLATE utf8mb4_unicode_ci,
  `status` enum('pendente','finalizado') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pendente',
  `processado_por` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `desligamentos_employee_id_foreign` (`employee_id`),
  KEY `desligamentos_processado_por_foreign` (`processado_por`),
  CONSTRAINT `desligamentos_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE CASCADE,
  CONSTRAINT `desligamentos_processado_por_foreign` FOREIGN KEY (`processado_por`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.employees
CREATE TABLE IF NOT EXISTS `employees` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned DEFAULT NULL,
  `nome` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nome_social` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cpf` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `data_nasc` date NOT NULL,
  `sexo` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `genero` enum('mulher','homem','nao-binario','outros','prefiro-nao-informar') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pronouns` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado_civil` enum('solteiro','casado','divorciado','viuvo','uniao-estavel') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tem_filhos` enum('sim','nao') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tem_conta_itau` tinyint(1) NOT NULL DEFAULT '0',
  `tem_cartao_transporte` tinyint(1) NOT NULL DEFAULT '0',
  `ate_sete_anos` enum('sim','nao') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefone_pessoal` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rg` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pis` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nis` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cnh` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `titulo_eleitor` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `titulo_eleitor_zona` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `titulo_eleitor_secao` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reservista_numero` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reservista_serie` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reservista_ra` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ctps_number` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ctps_series` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ctps_issue_date` date DEFAULT NULL,
  `cargo_id` bigint unsigned DEFAULT NULL,
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '0-Pendente, 1-Análise, 2-Concluído',
  `created_by` bigint unsigned DEFAULT NULL,
  `unit_id` bigint unsigned DEFAULT NULL,
  `data_admissao` date DEFAULT NULL,
  `salario` decimal(10,2) DEFAULT NULL,
  `primeiro_emprego` tinyint(1) NOT NULL DEFAULT '0',
  `telefone_corporativo` tinyint(1) NOT NULL DEFAULT '0',
  `computador_corp` tinyint(1) NOT NULL DEFAULT '0',
  `treinamento_matriz` tinyint(1) NOT NULL DEFAULT '0',
  `substituicao_mao_obra` tinyint(1) NOT NULL DEFAULT '0',
  `colaborador_desligado_nome` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `colaborador_desligado_cpf` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto_perfil` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto_rg_frente` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto_rg_verso` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto_cpf` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto_reservista` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `certidao_nascimento` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `certidao_casamento` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto_vacina` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto_certidao_filho` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `validation_status` json DEFAULT NULL,
  `validation_notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `foto_titulo_eleitor` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto_carteira_trabalho` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `data_desligamento` date DEFAULT NULL,
  `motivo_desligamento` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `observacoes_desligamento` text COLLATE utf8mb4_unicode_ci,
  `foto_comprovante_residencia` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto_comprovante_escolaridade` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto_certificado_reservista` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto_cnh` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto_vacina_covid` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `employees_cpf_unique` (`cpf`),
  UNIQUE KEY `employees_user_id_unique` (`user_id`),
  KEY `employees_cargo_id_foreign` (`cargo_id`),
  KEY `employees_created_by_foreign` (`created_by`),
  KEY `employees_unit_id_foreign` (`unit_id`),
  CONSTRAINT `employees_cargo_id_foreign` FOREIGN KEY (`cargo_id`) REFERENCES `cargos` (`id`) ON DELETE SET NULL,
  CONSTRAINT `employees_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `employees_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `unidades` (`id`) ON DELETE SET NULL,
  CONSTRAINT `employees_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.failed_jobs
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.migrations
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.model_has_permissions
CREATE TABLE IF NOT EXISTS `model_has_permissions` (
  `permission_id` bigint unsigned NOT NULL,
  `model_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`),
  CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.model_has_roles
CREATE TABLE IF NOT EXISTS `model_has_roles` (
  `role_id` bigint unsigned NOT NULL,
  `model_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`),
  CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.notification_emails
CREATE TABLE IF NOT EXISTS `notification_emails` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'admissao',
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.opcoes_questao
CREATE TABLE IF NOT EXISTS `opcoes_questao` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `questao_id` bigint unsigned NOT NULL,
  `texto` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `correta` tinyint(1) NOT NULL DEFAULT '0',
  `ordem` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `opcoes_questao_questao_id_ordem_index` (`questao_id`,`ordem`),
  CONSTRAINT `opcoes_questao_questao_id_foreign` FOREIGN KEY (`questao_id`) REFERENCES `questoes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.password_reset_tokens
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.permissions
CREATE TABLE IF NOT EXISTS `permissions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(125) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(125) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.personal_access_tokens
CREATE TABLE IF NOT EXISTS `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.questoes
CREATE TABLE IF NOT EXISTS `questoes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `avaliacao_id` bigint unsigned NOT NULL,
  `tipo` enum('multipla_escolha','dissertativa','verdadeiro_falso') COLLATE utf8mb4_unicode_ci NOT NULL,
  `pergunta` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `pontuacao` decimal(4,2) NOT NULL DEFAULT '1.00',
  `ordem` int NOT NULL,
  `obrigatoria` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `questoes_avaliacao_id_ordem_index` (`avaliacao_id`,`ordem`),
  CONSTRAINT `questoes_avaliacao_id_foreign` FOREIGN KEY (`avaliacao_id`) REFERENCES `avaliacoes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.respostas_avaliacao
CREATE TABLE IF NOT EXISTS `respostas_avaliacao` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `avaliacao_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `questao_id` bigint unsigned NOT NULL,
  `opcao_escolhida_id` bigint unsigned DEFAULT NULL,
  `resposta_dissertativa` text COLLATE utf8mb4_unicode_ci,
  `pontos_obtidos` decimal(4,2) NOT NULL DEFAULT '0.00',
  `tentativa` int NOT NULL DEFAULT '1',
  `finalizada` tinyint(1) NOT NULL DEFAULT '0',
  `nota_final` decimal(4,2) DEFAULT NULL,
  `aprovado` tinyint(1) DEFAULT NULL,
  `tempo_gasto_minutos` int DEFAULT NULL,
  `data_inicio` datetime NOT NULL,
  `data_finalizacao` datetime DEFAULT NULL,
  `corrigido_por` bigint unsigned DEFAULT NULL,
  `data_correcao` datetime DEFAULT NULL,
  `observacoes_correcao` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `respostas_avaliacao_questao_id_foreign` (`questao_id`),
  KEY `respostas_avaliacao_opcao_escolhida_id_foreign` (`opcao_escolhida_id`),
  KEY `respostas_avaliacao_corrigido_por_foreign` (`corrigido_por`),
  KEY `respostas_avaliacao_avaliacao_id_user_id_tentativa_index` (`avaliacao_id`,`user_id`,`tentativa`),
  KEY `respostas_avaliacao_user_id_finalizada_index` (`user_id`,`finalizada`),
  CONSTRAINT `respostas_avaliacao_avaliacao_id_foreign` FOREIGN KEY (`avaliacao_id`) REFERENCES `avaliacoes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `respostas_avaliacao_corrigido_por_foreign` FOREIGN KEY (`corrigido_por`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `respostas_avaliacao_opcao_escolhida_id_foreign` FOREIGN KEY (`opcao_escolhida_id`) REFERENCES `opcoes_questao` (`id`) ON DELETE SET NULL,
  CONSTRAINT `respostas_avaliacao_questao_id_foreign` FOREIGN KEY (`questao_id`) REFERENCES `questoes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `respostas_avaliacao_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.roles
CREATE TABLE IF NOT EXISTS `roles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.role_has_permissions
CREATE TABLE IF NOT EXISTS `role_has_permissions` (
  `permission_id` bigint unsigned NOT NULL,
  `role_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`role_id`),
  KEY `role_has_permissions_role_id_foreign` (`role_id`),
  CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.sessions
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.tentativas_avaliacao
CREATE TABLE IF NOT EXISTS `tentativas_avaliacao` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `avaliacao_id` bigint unsigned NOT NULL,
  `treinamento_id` bigint unsigned NOT NULL,
  `trilha_id` bigint unsigned DEFAULT NULL,
  `numero_tentativa` int NOT NULL,
  `nota_obtida` decimal(4,2) DEFAULT NULL,
  `aprovado` tinyint(1) NOT NULL DEFAULT '0',
  `data_inicio` datetime NOT NULL,
  `data_finalizacao` datetime DEFAULT NULL,
  `tempo_gasto_minutos` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `tentativas_avaliacao_avaliacao_id_foreign` (`avaliacao_id`),
  KEY `tentativas_avaliacao_treinamento_id_foreign` (`treinamento_id`),
  KEY `tentativas_avaliacao_trilha_id_foreign` (`trilha_id`),
  KEY `tentativas_avaliacao_user_id_avaliacao_id_index` (`user_id`,`avaliacao_id`),
  CONSTRAINT `tentativas_avaliacao_avaliacao_id_foreign` FOREIGN KEY (`avaliacao_id`) REFERENCES `avaliacoes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `tentativas_avaliacao_treinamento_id_foreign` FOREIGN KEY (`treinamento_id`) REFERENCES `treinamentos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `tentativas_avaliacao_trilha_id_foreign` FOREIGN KEY (`trilha_id`) REFERENCES `trilhas` (`id`) ON DELETE SET NULL,
  CONSTRAINT `tentativas_avaliacao_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.treinamentos
CREATE TABLE IF NOT EXISTS `treinamentos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descricao` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `objetivos` json DEFAULT NULL,
  `duracao_minutos` int NOT NULL,
  `nivel` enum('basico','intermediario','avancado','obrigatorio') COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo` enum('online','presencial') COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('ativo','inativo','arquivado') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ativo',
  `video_url` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `video_id` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `material_complementar` json DEFAULT NULL,
  `local` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `endereco` text COLLATE utf8mb4_unicode_ci,
  `capacidade_maxima` int DEFAULT NULL,
  `data_inicio` datetime DEFAULT NULL,
  `data_fim` datetime DEFAULT NULL,
  `criado_por` bigint unsigned NOT NULL,
  `executado_por` bigint unsigned DEFAULT NULL,
  `corrigido_por` bigint unsigned DEFAULT NULL,
  `tem_avaliacao` tinyint(1) NOT NULL DEFAULT '1',
  `nota_minima_aprovacao` decimal(3,1) NOT NULL DEFAULT '7.0',
  `tentativas_maximas` int NOT NULL DEFAULT '3',
  `data_publicacao` datetime DEFAULT NULL,
  `data_expiracao` datetime DEFAULT NULL,
  `certificado_template` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tags` json DEFAULT NULL,
  `categoria` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `obrigatorio` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `treinamentos_executado_por_foreign` (`executado_por`),
  KEY `treinamentos_corrigido_por_foreign` (`corrigido_por`),
  KEY `treinamentos_tipo_index` (`tipo`),
  KEY `treinamentos_status_index` (`status`),
  KEY `treinamentos_criado_por_index` (`criado_por`),
  KEY `treinamentos_data_publicacao_index` (`data_publicacao`),
  CONSTRAINT `treinamentos_corrigido_por_foreign` FOREIGN KEY (`corrigido_por`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `treinamentos_criado_por_foreign` FOREIGN KEY (`criado_por`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `treinamentos_executado_por_foreign` FOREIGN KEY (`executado_por`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.trilhas
CREATE TABLE IF NOT EXISTS `trilhas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descricao` text COLLATE utf8mb4_unicode_ci,
  `objetivo` text COLLATE utf8mb4_unicode_ci,
  `duracao_total_horas` decimal(5,2) DEFAULT NULL,
  `nivel` enum('basico','intermediario','avancado') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'basico',
  `categoria` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cor_tema` varchar(7) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#3B82F6',
  `icone` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'fas fa-route',
  `imagem` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `criado_por` bigint unsigned NOT NULL,
  `status` enum('ativo','inativo','rascunho') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'rascunho',
  `obrigatoria` tinyint(1) NOT NULL DEFAULT '0',
  `data_publicacao` datetime DEFAULT NULL,
  `data_expiracao` datetime DEFAULT NULL,
  `gera_certificado` tinyint(1) NOT NULL DEFAULT '1',
  `template_certificado` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nota_minima_conclusao` decimal(3,1) NOT NULL DEFAULT '7.0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `trilhas_status_index` (`status`),
  KEY `trilhas_categoria_index` (`categoria`),
  KEY `trilhas_criado_por_index` (`criado_por`),
  CONSTRAINT `trilhas_criado_por_foreign` FOREIGN KEY (`criado_por`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.trilha_treinamentos
CREATE TABLE IF NOT EXISTS `trilha_treinamentos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `trilha_id` bigint unsigned NOT NULL,
  `treinamento_id` bigint unsigned NOT NULL,
  `ordem` int NOT NULL,
  `obrigatorio` tinyint(1) NOT NULL DEFAULT '1',
  `pre_requisito` tinyint(1) NOT NULL DEFAULT '0',
  `liberar_apos_anterior` tinyint(1) NOT NULL DEFAULT '1',
  `dias_prazo` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_trilha_treinamento` (`trilha_id`,`treinamento_id`),
  KEY `trilha_treinamentos_trilha_id_ordem_index` (`trilha_id`,`ordem`),
  KEY `trilha_treinamentos_treinamento_id_index` (`treinamento_id`),
  CONSTRAINT `trilha_treinamentos_treinamento_id_foreign` FOREIGN KEY (`treinamento_id`) REFERENCES `treinamentos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `trilha_treinamentos_trilha_id_foreign` FOREIGN KEY (`trilha_id`) REFERENCES `trilhas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.unidades
CREATE TABLE IF NOT EXISTS `unidades` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `codigo_filial` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Código da filial conforme o arquivo CSV',
  `nome` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `razao_social` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Razão Social da empresa principal',
  `cnpj_cei` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'CNPJ ou CEI da filial',
  `codigo_empregadora` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Código da empregadora conforme o arquivo CSV',
  `responsavel_id` bigint unsigned DEFAULT NULL,
  `descricao` text COLLATE utf8mb4_unicode_ci,
  `ativo` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `unidades_responsavel_id_foreign` (`responsavel_id`),
  CONSTRAINT `unidades_responsavel_id_foreign` FOREIGN KEY (`responsavel_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=121 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cpf` varchar(11) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_cpf_unique` (`cpf`)
) ENGINE=InnoDB AUTO_INCREMENT=134 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.user_treinamentos
CREATE TABLE IF NOT EXISTS `user_treinamentos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `treinamento_id` bigint unsigned NOT NULL,
  `trilha_id` bigint unsigned DEFAULT NULL,
  `data_inicio` datetime NOT NULL,
  `data_conclusao` datetime DEFAULT NULL,
  `status` enum('iniciado','em_andamento','concluido') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'iniciado',
  `nota_final` decimal(4,2) DEFAULT NULL,
  `aprovado` tinyint(1) NOT NULL DEFAULT '0',
  `tempo_gasto_minutos` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_treinamentos_user_id_treinamento_id_unique` (`user_id`,`treinamento_id`),
  KEY `user_treinamentos_treinamento_id_foreign` (`treinamento_id`),
  KEY `user_treinamentos_trilha_id_foreign` (`trilha_id`),
  CONSTRAINT `user_treinamentos_treinamento_id_foreign` FOREIGN KEY (`treinamento_id`) REFERENCES `treinamentos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `user_treinamentos_trilha_id_foreign` FOREIGN KEY (`trilha_id`) REFERENCES `trilhas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `user_treinamentos_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

-- Copiando estrutura para tabela formularios.user_trilhas
CREATE TABLE IF NOT EXISTS `user_trilhas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `trilha_id` bigint unsigned NOT NULL,
  `data_inicio` datetime NOT NULL,
  `data_conclusao` datetime DEFAULT NULL,
  `progresso_percentual` decimal(5,2) NOT NULL DEFAULT '0.00',
  `status` enum('nao_iniciado','em_andamento','concluido','pausado') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'nao_iniciado',
  `nota_final` decimal(4,2) DEFAULT NULL,
  `certificado_gerado` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_user_trilha` (`user_id`,`trilha_id`),
  KEY `user_trilhas_user_id_status_index` (`user_id`,`status`),
  KEY `user_trilhas_trilha_id_progresso_percentual_index` (`trilha_id`,`progresso_percentual`),
  CONSTRAINT `user_trilhas_trilha_id_foreign` FOREIGN KEY (`trilha_id`) REFERENCES `trilhas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `user_trilhas_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exportação de dados foi desmarcado.

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
