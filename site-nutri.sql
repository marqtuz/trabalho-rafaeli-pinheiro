-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 26/11/2025 às 01:14
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `nutri`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `contatos`
--

CREATE TABLE `contatos` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `mensagem` text NOT NULL,
  `data_envio` timestamp NOT NULL DEFAULT current_timestamp(),
  `aprovado` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `contatos`
--

INSERT INTO `contatos` (`id`, `nome`, `email`, `mensagem`, `data_envio`, `aprovado`) VALUES
(1, 'cleitin', 'marcoantoniogoncalvescco@gmail.com', 'svdgsgdsfgd', '2025-11-24 00:40:20', 0),
(2, 'xandao', 'marcoantoniogoncalvescco@gmail.com', 'fddndf', '2025-11-25 22:35:15', 0),
(3, 'geraldo', 'garaldo@gmail.com', 'eu', '2025-11-25 23:07:18', 0),
(4, 'isa', 'isinha@gmail.com', 'eu sou a isa', '2025-11-25 23:41:40', 0),
(5, 'rafaeli', 'rafaeli@gmail.com', 'sfdf', '2025-11-26 00:07:32', 0);

-- --------------------------------------------------------

--
-- Estrutura para tabela `orcamentos`
--

CREATE TABLE `orcamentos` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `telefone` varchar(30) DEFAULT NULL,
  `endereco` varchar(150) DEFAULT NULL,
  `cidade` varchar(100) DEFAULT NULL,
  `uf` varchar(2) DEFAULT NULL,
  `data_consulta` date DEFAULT NULL,
  `observacoes` text DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `aprovado` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `orcamentos`
--

INSERT INTO `orcamentos` (`id`, `nome`, `email`, `telefone`, `endereco`, `cidade`, `uf`, `data_consulta`, `observacoes`, `criado_em`, `aprovado`) VALUES
(1, 'rtyhggh', 'gddtg@gmail.com', '49991651655', 'rua sao leopoldo 177d', 'Chapecó', 'SC', '3333-03-04', 'rweerw', '2025-11-24 01:54:23', 0),
(2, 'everson zoio', 'Ezoio@gmail.com', '45959596999', 'rua tilusbango tilosbago', 'são paulo', 'SP', '2022-03-09', 'hardcore', '2025-11-25 22:41:11', 0),
(3, 'vdfdf', 'dgd@gmail.com', '5657676866', 'rua sei la', 'xap', 'SC', '2000-11-09', 'fdbd', '2025-11-25 23:05:00', 0),
(4, '', '', '', '', '', '', '0000-00-00', '', '2025-11-25 23:05:03', 0),
(5, 'isidora ', 'isinha@gmail.com', '49998671633', 'rua dos bobos', 'chapeco', 'SC', '2010-10-18', 'nutrição', '2025-11-25 23:43:07', 0),
(6, 'rafaeli', 'rafaeli@gmail.com', '49989889', 'riso', 'dvdfSC', 'SC', '2025-09-09', 'dgggf', '2025-11-26 00:06:29', 0),
(7, '', '', '', '', '', '', '0000-00-00', '', '2025-11-26 00:06:31', 0);

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `contatos`
--
ALTER TABLE `contatos`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `orcamentos`
--
ALTER TABLE `orcamentos`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `contatos`
--
ALTER TABLE `contatos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `orcamentos`
--
ALTER TABLE `orcamentos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
