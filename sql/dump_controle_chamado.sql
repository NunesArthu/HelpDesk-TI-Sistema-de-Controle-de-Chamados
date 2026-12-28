-- MySQL dump 10.13  Distrib 26.7.0, for Win64 (x86_64)
--
-- Host: localhost    Database: controle_chamado
-- ------------------------------------------------------
-- Server version	26.7.0

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `chamados`
--

DROP TABLE IF EXISTS `chamados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chamados` (
  `id_chamado` int NOT NULL AUTO_INCREMENT,
  `descricao` varchar(255) NOT NULL,
  `prioridade` varchar(10) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Aberto',
  `data_abertura` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL,
  `id_tecnico` int DEFAULT NULL,
  PRIMARY KEY (`id_chamado`),
  KEY `id_usuario` (`id_usuario`),
  KEY `id_tecnico` (`id_tecnico`),
  CONSTRAINT `chamados_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`),
  CONSTRAINT `chamados_ibfk_2` FOREIGN KEY (`id_tecnico`) REFERENCES `tecnicos` (`id_tecnico`),
  CONSTRAINT `chk_prioridade` CHECK ((`prioridade` in (_utf8mb4'Baixa',_utf8mb4'Media',_utf8mb4'Alta'))),
  CONSTRAINT `chk_status` CHECK ((`status` in (_utf8mb4'Aberto',_utf8mb4'Em andamento',_utf8mb4'Concluido')))
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chamados`
--

LOCK TABLES `chamados` WRITE;
/*!40000 ALTER TABLE `chamados` DISABLE KEYS */;
INSERT INTO `chamados` VALUES (21,'Teclado nao funciona','Alta','Concluido','2026-10-24 14:02:50',4,3),(22,'Falha no sistema operacional','Media','Em andamento','2026-10-24 14:02:50',5,4),(23,'Monitor com tela piscando','Baixa','Aberto','2026-10-24 14:02:50',6,NULL),(24,'Computador muito lento','Alta','Em andamento','2026-10-24 14:02:50',7,5),(25,'Suspeita de virus no computador','Alta','Aberto','2026-10-24 14:02:50',8,6),(26,'Falha no servidor de arquivos','Alta','Em andamento','2026-10-24 14:02:50',9,7),(27,'Mouse parou de funcionar','Baixa','Aberto','2026-10-24 14:02:50',10,NULL),(28,'Erro ao acessar o sistema','Media','Concluido','2026-10-24 14:02:50',3,8),(29,'Problema na configuracao do email','Media','Aberto','2026-10-24 14:02:50',1,9),(30,'Notebook superaquecendo','Alta','Em andamento','2026-10-24 14:02:50',2,10);
/*!40000 ALTER TABLE `chamados` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tecnicos`
--

DROP TABLE IF EXISTS `tecnicos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tecnicos` (
  `id_tecnico` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `especialidade` varchar(60) NOT NULL,
  PRIMARY KEY (`id_tecnico`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tecnicos`
--

LOCK TABLES `tecnicos` WRITE;
/*!40000 ALTER TABLE `tecnicos` DISABLE KEYS */;
INSERT INTO `tecnicos` VALUES (1,'Roberto Mendes','Hardware'),(2,'Beatriz Carvalho','Redes'),(3,'Thiago Ferreira','Suporte Tecnico'),(4,'Larissa Barros','Banco de Dados'),(5,'Eduardo Moreira','Manutencao de Computadores'),(6,'Camila Cardoso','Seguranca da Informacao'),(7,'Felipe Araujo','Infraestrutura de TI'),(8,'Mariana Teixeira','Sistemas'),(9,'Diego Monteiro','Desenvolvimento de Software'),(10,'Isabela Correia','Telefonia');
/*!40000 ALTER TABLE `tecnicos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id_usuario` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `setor` varchar(60) NOT NULL,
  PRIMARY KEY (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,'Joao Silva','Financeiro'),(2,'Ana Souza','Recursos Humanos'),(3,'Carlos Lima','Producao'),(4,'Maria Oliveira','Marketing'),(5,'Pedro Santos','TI'),(6,'Juliana Costa','Vendas'),(7,'Lucas Pereira','Logistica'),(8,'Fernanda Almeida','Administrativo'),(9,'Rafael Rodrigues','Contabilidade'),(10,'Camila Ferreira','Atendimento');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-10-24 14:51:51
