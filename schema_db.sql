/*M!999999\- enable the sandbox mode */ 

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
DROP TABLE IF EXISTS `comuni`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `comuni` (
  `codice_belfiore` char(4) NOT NULL,
  `nome` varchar(120) NOT NULL,
  `provincia` char(2) NOT NULL,
  `soppresso` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`codice_belfiore`),
  KEY `idx_nome` (`nome`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `comunicazioni`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `comunicazioni` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_contratto` int(11) DEFAULT NULL,
  `id_utente` int(11) DEFAULT NULL,
  `tipo` enum('email','pec','raccomandata','telefonata','nota_interna','altro') NOT NULL DEFAULT 'email',
  `data_comunicazione` datetime NOT NULL DEFAULT current_timestamp(),
  `oggetto` varchar(255) DEFAULT NULL,
  `corpo` text DEFAULT NULL,
  `destinatari_json` longtext DEFAULT NULL,
  `allegati_json` longtext DEFAULT NULL,
  `inviata` tinyint(1) NOT NULL DEFAULT 0,
  `data_invio` datetime DEFAULT NULL,
  `errore_invio` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_contratto` (`id_contratto`),
  KEY `idx_utente` (`id_utente`),
  KEY `idx_data` (`data_comunicazione`),
  KEY `idx_tipo` (`tipo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `contratti`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `contratti` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_utente_creatore` int(11) DEFAULT NULL,
  `id_contratto_univoco` varchar(20) DEFAULT NULL COMMENT 'ID Contratto AdE (17-20 char)',
  `codice_identificativo_contratto` varchar(20) DEFAULT NULL,
  `stato` enum('BOZZA','ATTIVO','PROROGATO','CESSATO','RISOLTO','SCADUTO') NOT NULL DEFAULT 'BOZZA',
  `tipologia_contratto` varchar(2) NOT NULL DEFAULT 'L1',
  `ufficio_territoriale` varchar(10) DEFAULT NULL,
  `data_stipula` date DEFAULT NULL,
  `durata_dal` date DEFAULT NULL,
  `durata_al` date DEFAULT NULL,
  `data_fine_proroga` date DEFAULT NULL,
  `data_cessione` date DEFAULT NULL,
  `data_subentro` date DEFAULT NULL,
  `data_inizio_rinegoziazione` date DEFAULT NULL,
  `rinegoziazione_tipo` enum('aumento','diminuzione') DEFAULT NULL,
  `importo_canone` decimal(10,2) DEFAULT NULL,
  `numero_pagine` int(11) DEFAULT NULL,
  `numero_copie` int(11) DEFAULT NULL,
  `tipologia_adempimento` varchar(2) DEFAULT NULL COMMENT 'Ultimo tipo registrato',
  `cedolare_secca` tinyint(4) DEFAULT NULL COMMENT '1=100%, 2=mista, 3=nessuna',
  `casi_particolari` tinyint(4) DEFAULT NULL,
  `agevolazioni` tinyint(1) NOT NULL DEFAULT 0,
  `contratto_esente` tinyint(4) DEFAULT NULL,
  `pagamento_intera_durata` tinyint(1) NOT NULL DEFAULT 0,
  `corrispettivo` decimal(10,2) DEFAULT NULL,
  `tipologia_subentro` tinyint(4) DEFAULT NULL,
  `tipologia_proroga` tinyint(4) DEFAULT NULL,
  `annualita` varchar(4) DEFAULT NULL,
  `tardivita_annualita` tinyint(4) DEFAULT NULL,
  `condizione_sospensiva` tinyint(1) NOT NULL DEFAULT 0,
  `contratto_tempo_indeterminato` tinyint(1) NOT NULL DEFAULT 0,
  `clausola_penale_volontaria` tinyint(1) NOT NULL DEFAULT 0,
  `contratto_soggetto_iva` tinyint(1) NOT NULL DEFAULT 0,
  `contratto_non_allegato` tinyint(1) NOT NULL DEFAULT 0,
  `tipo_garanzia` tinyint(4) DEFAULT NULL,
  `importo_garanzia` decimal(10,2) DEFAULT NULL,
  `cf_garante` varchar(16) DEFAULT NULL,
  `cf_garante2` varchar(16) DEFAULT NULL,
  `garanzia_soggetta_iva` tinyint(1) NOT NULL DEFAULT 0,
  `numero_allegato_a` int(11) NOT NULL DEFAULT 0,
  `numero_allegato_b` int(11) NOT NULL DEFAULT 0,
  `numero_allegato_c` int(11) NOT NULL DEFAULT 0,
  `imposta_registro` decimal(10,2) NOT NULL DEFAULT 0.00,
  `imposta_bollo` decimal(10,2) NOT NULL DEFAULT 0.00,
  `sanzione_registro` decimal(10,2) NOT NULL DEFAULT 0.00,
  `sanzione_bollo` decimal(10,2) NOT NULL DEFAULT 0.00,
  `interessi_registro` decimal(10,2) NOT NULL DEFAULT 0.00,
  `interessi_bollo` decimal(10,2) NOT NULL DEFAULT 0.00,
  `ufficio_registrazione` varchar(10) DEFAULT NULL,
  `anno_registrazione` varchar(4) DEFAULT NULL,
  `serie_registrazione` varchar(2) DEFAULT NULL,
  `numero_registrazione` varchar(6) DEFAULT NULL,
  `sottonumero_registrazione` varchar(3) DEFAULT NULL,
  `eventi_eccezionali` tinyint(4) DEFAULT NULL,
  `canoni_variabili` text DEFAULT NULL COMMENT 'JSON array',
  `comunica_dati_catastali` tinyint(1) NOT NULL DEFAULT 0,
  `allegato_pdf` longblob DEFAULT NULL,
  `allegato_path` varchar(255) DEFAULT NULL,
  `allegato_sha256` char(64) DEFAULT NULL,
  `nome_allegato` varchar(255) DEFAULT NULL,
  `iban` varchar(34) DEFAULT NULL,
  `cf_intestatario_cc` varchar(16) DEFAULT NULL,
  `cf_intermediario` varchar(16) DEFAULT NULL,
  `data_impegno_intermediario` date DEFAULT NULL,
  `data_impegno` date DEFAULT NULL,
  `data_invio` date DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `ravvedimento_accettato` tinyint(1) DEFAULT 0,
  `ravvedimento_dettagli_json` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_uuid` (`id_contratto_univoco`),
  KEY `idx_stato` (`stato`),
  KEY `idx_durata` (`durata_dal`,`durata_al`),
  KEY `idx_codice_identificativo` (`codice_identificativo_contratto`),
  KEY `idx_data_stipula` (`data_stipula`),
  KEY `idx_durata_al` (`durata_al`),
  KEY `idx_creatore` (`id_utente_creatore`),
  FULLTEXT KEY `ft_contratti_search` (`id_contratto_univoco`,`codice_identificativo_contratto`),
  CONSTRAINT `fk_contratti_utente` FOREIGN KEY (`id_utente_creatore`) REFERENCES `utenti` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `contratti_condivisioni`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `contratti_condivisioni` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_contratto` int(11) NOT NULL,
  `id_utente` int(11) NOT NULL,
  `permesso` enum('view','edit') NOT NULL DEFAULT 'view',
  `condiviso_da` int(11) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_contratto_utente` (`id_contratto`,`id_utente`),
  KEY `idx_utente` (`id_utente`),
  KEY `idx_contratto` (`id_contratto`),
  KEY `condiviso_da` (`condiviso_da`),
  CONSTRAINT `contratti_condivisioni_ibfk_1` FOREIGN KEY (`id_contratto`) REFERENCES `contratti` (`id`) ON DELETE CASCADE,
  CONSTRAINT `contratti_condivisioni_ibfk_2` FOREIGN KEY (`id_utente`) REFERENCES `utenti` (`id`) ON DELETE CASCADE,
  CONSTRAINT `contratti_condivisioni_ibfk_3` FOREIGN KEY (`condiviso_da`) REFERENCES `utenti` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `contratto_conduttori`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `contratto_conduttori` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_contratto` int(11) NOT NULL,
  `id_conduttore` int(11) NOT NULL,
  `tipologia_conduttore` tinyint(4) DEFAULT 3,
  `tipo_cessione` tinyint(4) NOT NULL DEFAULT 3,
  `data_inizio` date DEFAULT NULL,
  `data_fine` date DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_contr_cond` (`id_contratto`,`id_conduttore`),
  KEY `id_conduttore` (`id_conduttore`),
  CONSTRAINT `contratto_conduttori_ibfk_1` FOREIGN KEY (`id_contratto`) REFERENCES `contratti` (`id`) ON DELETE CASCADE,
  CONSTRAINT `contratto_conduttori_ibfk_2` FOREIGN KEY (`id_conduttore`) REFERENCES `soggetti` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `contratto_immobili`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `contratto_immobili` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_contratto` int(11) NOT NULL,
  `id_immobile` int(11) NOT NULL,
  `tipologia_immobile` tinyint(4) NOT NULL DEFAULT 1,
  `intero_porzione` enum('I','P') NOT NULL DEFAULT 'I',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_contr_imm` (`id_contratto`,`id_immobile`),
  KEY `id_immobile` (`id_immobile`),
  CONSTRAINT `contratto_immobili_ibfk_1` FOREIGN KEY (`id_contratto`) REFERENCES `contratti` (`id`) ON DELETE CASCADE,
  CONSTRAINT `contratto_immobili_ibfk_2` FOREIGN KEY (`id_immobile`) REFERENCES `immobili` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `contratto_locatori`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `contratto_locatori` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_contratto` int(11) NOT NULL,
  `id_locatore` int(11) NOT NULL,
  `richiedente` tinyint(1) NOT NULL DEFAULT 0,
  `opzione_cedolare` tinyint(1) NOT NULL DEFAULT 0,
  `percentuale_possesso` decimal(5,2) NOT NULL DEFAULT 100.00,
  `tipo_cessione` tinyint(4) NOT NULL DEFAULT 3 COMMENT '1=Esce, 2=Entra, 3=Rimane',
  `data_inizio` date DEFAULT NULL,
  `data_fine` date DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_contr_loc` (`id_contratto`,`id_locatore`),
  KEY `id_locatore` (`id_locatore`),
  CONSTRAINT `contratto_locatori_ibfk_1` FOREIGN KEY (`id_contratto`) REFERENCES `contratti` (`id`) ON DELETE CASCADE,
  CONSTRAINT `contratto_locatori_ibfk_2` FOREIGN KEY (`id_locatore`) REFERENCES `soggetti` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `eventi_contratto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `eventi_contratto` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_contratto` int(11) NOT NULL,
  `tipo` varchar(30) NOT NULL COMMENT 'registrazione, proroga, cessione, risoluzione, subentro, annualita, conguaglio, rinegoziazione',
  `data_evento` date DEFAULT NULL,
  `data_invio` date DEFAULT NULL,
  `dettagli_json` text DEFAULT NULL,
  `allegato_pdf` longblob DEFAULT NULL,
  `allegato_path` varchar(255) DEFAULT NULL,
  `allegato_sha256` char(64) DEFAULT NULL,
  `nome_allegato` varchar(255) DEFAULT NULL,
  `imposta_registro` decimal(10,2) NOT NULL DEFAULT 0.00,
  `imposta_bollo` decimal(10,2) NOT NULL DEFAULT 0.00,
  `sanzione_registro` decimal(10,2) NOT NULL DEFAULT 0.00,
  `sanzione_bollo` decimal(10,2) NOT NULL DEFAULT 0.00,
  `interessi_registro` decimal(10,2) NOT NULL DEFAULT 0.00,
  `interessi_bollo` decimal(10,2) NOT NULL DEFAULT 0.00,
  `xml_generato` mediumtext DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_contratto` (`id_contratto`),
  KEY `idx_tipo` (`tipo`),
  KEY `idx_data_evento` (`data_evento`),
  CONSTRAINT `eventi_contratto_ibfk_1` FOREIGN KEY (`id_contratto`) REFERENCES `contratti` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `immobili`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `immobili` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `identificativo_interno` varchar(100) NOT NULL,
  `codice_comune` varchar(5) DEFAULT NULL,
  `provincia` varchar(2) DEFAULT NULL,
  `sezione` varchar(3) DEFAULT NULL,
  `tipo_catasto` enum('U','T') NOT NULL DEFAULT 'U',
  `categoria` varchar(4) DEFAULT NULL,
  `is_pertinenza` tinyint(1) NOT NULL DEFAULT 0,
  `comune` varchar(40) NOT NULL,
  `foglio` varchar(4) NOT NULL,
  `particella` varchar(5) NOT NULL,
  `subalterno` varchar(4) DEFAULT NULL,
  `rendita` decimal(10,2) DEFAULT NULL,
  `reddito_dominicale` decimal(10,2) DEFAULT NULL,
  `toponimo` varchar(20) DEFAULT NULL,
  `indirizzo` varchar(100) DEFAULT NULL,
  `civico` varchar(10) DEFAULT NULL,
  `in_via_di_accatastamento` tinyint(1) NOT NULL DEFAULT 0,
  `zona_censuaria` varchar(3) DEFAULT NULL,
  `classe` varchar(2) DEFAULT NULL,
  `consistenza` decimal(10,2) DEFAULT NULL,
  `partita_tavolare` varchar(7) DEFAULT NULL,
  `corpo_tavolare` varchar(3) DEFAULT NULL,
  `porzione_materiale` varchar(4) DEFAULT NULL,
  `superficie_ettari` int(11) DEFAULT NULL,
  `superficie_are` int(11) DEFAULT NULL,
  `superficie_centiare` int(11) DEFAULT NULL,
  `natura` varchar(3) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_comune` (`comune`),
  KEY `idx_identificativo` (`identificativo_interno`),
  KEY `idx_codice_comune` (`codice_comune`),
  FULLTEXT KEY `ft_immobili_search` (`comune`,`indirizzo`,`note`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `impostazioni`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `impostazioni` (
  `chiave` varchar(50) NOT NULL,
  `valore` text DEFAULT NULL,
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`chiave`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `log_attivita`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `log_attivita` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `id_utente` int(11) DEFAULT NULL,
  `data_ora` datetime DEFAULT current_timestamp(),
  `ip` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `azione` varchar(50) NOT NULL,
  `entita` varchar(50) DEFAULT NULL,
  `id_entita` int(11) DEFAULT NULL,
  `dettagli` text DEFAULT NULL,
  `esito` enum('ok','errore') DEFAULT 'ok',
  PRIMARY KEY (`id`),
  KEY `idx_data` (`data_ora`),
  KEY `idx_azione` (`azione`),
  KEY `idx_entita` (`entita`,`id_entita`),
  KEY `idx_utente_log` (`id_utente`),
  CONSTRAINT `fk_log_utente` FOREIGN KEY (`id_utente`) REFERENCES `utenti` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `hash` varchar(64) NOT NULL,
  `eseguita_il` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `hash` (`hash`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `notifiche`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifiche` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tipo` varchar(50) NOT NULL,
  `id_contratto` int(11) DEFAULT NULL,
  `data_scadenza` date DEFAULT NULL,
  `messaggio` text NOT NULL,
  `priorita` enum('info','warning','critical') DEFAULT 'info',
  `origine` varchar(30) NOT NULL DEFAULT 'manuale',
  `chiave_univoca` varchar(128) DEFAULT NULL,
  `letta` tinyint(1) DEFAULT 0,
  `data_lettura` datetime DEFAULT NULL,
  `data_creazione` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_chiave` (`chiave_univoca`),
  KEY `idx_letta` (`letta`),
  KEY `idx_contratto` (`id_contratto`),
  KEY `idx_scadenza` (`data_scadenza`),
  KEY `idx_origine` (`origine`),
  CONSTRAINT `notifiche_ibfk_1` FOREIGN KEY (`id_contratto`) REFERENCES `contratti` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `proprieta_immobili`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `proprieta_immobili` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_locatore` int(11) NOT NULL,
  `id_immobile` int(11) NOT NULL,
  `percentuale` decimal(5,2) NOT NULL DEFAULT 100.00,
  `data_inizio` date DEFAULT NULL,
  `data_fine` date DEFAULT NULL,
  `note` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_loc_imm` (`id_locatore`,`id_immobile`),
  KEY `idx_immobile` (`id_immobile`),
  CONSTRAINT `proprieta_immobili_ibfk_1` FOREIGN KEY (`id_locatore`) REFERENCES `soggetti` (`id`) ON DELETE CASCADE,
  CONSTRAINT `proprieta_immobili_ibfk_2` FOREIGN KEY (`id_immobile`) REFERENCES `immobili` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rli_import_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `rli_import_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_contratto` int(11) DEFAULT NULL,
  `nome_file` varchar(255) NOT NULL,
  `id_contratto_univoco` varchar(100) DEFAULT NULL,
  `codice_ade` varchar(50) DEFAULT NULL,
  `esito` enum('ok','skip','errore') NOT NULL,
  `messaggio` text DEFAULT NULL,
  `creati_json` longtext DEFAULT NULL,
  `collegati_json` longtext DEFAULT NULL,
  `user_ip` varchar(45) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_contratto` (`id_contratto`),
  KEY `idx_esito` (`esito`),
  KEY `idx_created` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `soggetti`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `soggetti` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `codice_fiscale` varchar(16) NOT NULL,
  `cognome` varchar(80) NOT NULL,
  `nome` varchar(80) DEFAULT NULL,
  `sesso` char(1) DEFAULT NULL,
  `data_nascita` date DEFAULT NULL,
  `comune_nascita` varchar(255) DEFAULT NULL,
  `prov_nascita` varchar(2) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `pec` varchar(150) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `tipologia_default` enum('LOCATORE','CONDUTTORE','ENTRAMBI') NOT NULL DEFAULT 'ENTRAMBI',
  `tipologia_conduttore` tinyint(4) DEFAULT NULL COMMENT '1=Coop/Studenti, 2=CF provvisorio, 3=Generico',
  `soggettivita_iva` tinyint(1) NOT NULL DEFAULT 0,
  `cf_rappresentante` varchar(16) DEFAULT NULL,
  `cognome_rappresentante` varchar(80) DEFAULT NULL,
  `nome_rappresentante` varchar(80) DEFAULT NULL,
  `codice_carica` varchar(2) DEFAULT NULL,
  `id_rappresentante` int(11) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_cf` (`codice_fiscale`),
  KEY `idx_cognome` (`cognome`),
  KEY `idx_cognome_nome` (`cognome`,`nome`),
  KEY `idx_rappresentante` (`id_rappresentante`),
  FULLTEXT KEY `ft_soggetti_search` (`cognome`,`nome`,`email`,`note`),
  CONSTRAINT `fk_soggetti_rappresentante` FOREIGN KEY (`id_rappresentante`) REFERENCES `soggetti` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `tassi_interesse_legale`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `tassi_interesse_legale` (
  `anno` int(11) NOT NULL,
  `tasso` decimal(6,4) NOT NULL,
  PRIMARY KEY (`anno`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `template_email`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `template_email` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `codice` varchar(50) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `oggetto` varchar(255) NOT NULL,
  `corpo` text NOT NULL,
  `attivo` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codice` (`codice`),
  KEY `idx_codice` (`codice`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `utenti`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `utenti` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `cognome` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `cf_intermediario` varchar(16) DEFAULT NULL,
  `smtp_host` varchar(255) DEFAULT NULL,
  `smtp_port` int(11) DEFAULT 587,
  `smtp_user` varchar(255) DEFAULT NULL,
  `smtp_pass` varchar(255) DEFAULT NULL,
  `smtp_from` varchar(255) DEFAULT NULL,
  `smtp_from_name` varchar(255) DEFAULT NULL,
  `ruolo` enum('admin','operator','viewer') NOT NULL DEFAULT 'operator',
  `tema` enum('light','dark','auto') NOT NULL DEFAULT 'light',
  `attivo` tinyint(1) NOT NULL DEFAULT 1,
  `ultimo_accesso` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_username` (`username`),
  KEY `idx_email` (`email`),
  KEY `idx_ruolo` (`ruolo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- =============================================================================
-- Dati di riferimento di sistema (idempotenti, nessun dato reale di clienti)
-- Stati Esteri principali — codici catastali Belfiore Zxxx (provincia = 'EE')
-- =============================================================================
INSERT IGNORE INTO `comuni` (`codice_belfiore`, `nome`, `provincia`, `soppresso`) VALUES
('Z100','ALBANIA','EE',0),('Z101','ANDORRA','EE',0),('Z102','AUSTRIA','EE',0),('Z103','BELGIO','EE',0),
('Z104','BULGARIA','EE',0),('Z105','CIPRO','EE',0),('Z106','CROAZIA','EE',0),('Z107','DANIMARCA','EE',0),
('Z108','ESTONIA','EE',0),('Z109','FINLANDIA','EE',0),('Z110','FRANCIA','EE',0),('Z111','GERMANIA','EE',0),
('Z112','GRECIA','EE',0),('Z113','IRLANDA','EE',0),('Z114','ISLANDA','EE',0),('Z115','LETTONIA','EE',0),
('Z116','LIECHTENSTEIN','EE',0),('Z117','LITUANIA','EE',0),('Z118','LUSSEMBURGO','EE',0),('Z119','MALTA','EE',0),
('Z120','MONACO','EE',0),('Z121','NORVEGIA','EE',0),('Z122','PAESI BASSI','EE',0),('Z123','POLONIA','EE',0),
('Z124','PORTOGALLO','EE',0),('Z125','REGNO UNITO','EE',0),('Z126','REPUBBLICA CECA','EE',0),('Z127','ROMANIA','EE',0),
('Z128','SAN MARINO','EE',0),('Z129','SLOVACCHIA','EE',0),('Z130','SLOVENIA','EE',0),('Z131','SPAGNA','EE',0),
('Z132','SVEZIA','EE',0),('Z133','SVIZZERA','EE',0),('Z134','UNGHERIA','EE',0),('Z135','CITTA DEL VATICANO','EE',0),
('Z136','SERBIA','EE',0),('Z137','MONTENEGRO','EE',0),('Z138','BOSNIA ED ERZEGOVINA','EE',0),('Z139','MACEDONIA DEL NORD','EE',0),
('Z140','MOLDAVIA','EE',0),('Z141','UCRAINA','EE',0),('Z142','BIELORUSSIA','EE',0),('Z143','RUSSIA','EE',0),
('Z144','TURCHIA','EE',0),('Z145','KOSOVO','EE',0),('Z146','GIBILTERRA','EE',0),('Z147','ISOLA DI MAN','EE',0),
('Z148','JERSEY','EE',0),('Z149','GUERNSEY','EE',0),('Z150','ISOLE FAROER','EE',0),('Z151','SVALBARD E JAN MAYEN','EE',0),
('Z152','ISOLE ALAND','EE',0),
('Z200','MAROCCO','EE',0),('Z201','ALGERIA','EE',0),('Z202','TUNISIA','EE',0),('Z203','LIBIA','EE',0),
('Z204','EGITTO','EE',0),('Z205','SUDAN','EE',0),('Z206','ETIOPIA','EE',0),('Z207','KENYA','EE',0),
('Z208','TANZANIA','EE',0),('Z209','UGANDA','EE',0),('Z210','NIGERIA','EE',0),('Z211','GHANA','EE',0),
('Z212','SENEGAL','EE',0),('Z213','COSTA D AVORIO','EE',0),('Z214','CAMERUN','EE',0),('Z215','CONGO','EE',0),
('Z216','SUDAFRICA','EE',0),('Z217','ZIMBABWE','EE',0),('Z218','ZAMBIA','EE',0),('Z219','MOZAMBICO','EE',0),
('Z220','ANGOLA','EE',0),('Z221','NAMIBIA','EE',0),('Z222','BOTSWANA','EE',0),('Z223','MADAGASCAR','EE',0),
('Z224','MAURITIUS','EE',0),('Z225','SEYCHELLES','EE',0),('Z226','CAPO VERDE','EE',0),('Z227','GUINEA','EE',0),
('Z228','MALI','EE',0),('Z229','BURKINA FASO','EE',0),('Z230','NIGER','EE',0),('Z231','CIAD','EE',0),
('Z232','REPUBBLICA CENTRAFRICANA','EE',0),('Z233','GABON','EE',0),('Z234','BENIN','EE',0),('Z235','TOGO','EE',0),
('Z236','SIERRA LEONE','EE',0),('Z237','LIBERIA','EE',0),('Z238','GAMBIA','EE',0),('Z239','MAURITANIA','EE',0),
('Z240','SOMALIA','EE',0),('Z241','ERITREA','EE',0),('Z242','GIBUTI','EE',0),('Z243','RUANDA','EE',0),
('Z244','BURUNDI','EE',0),('Z245','MALAWI','EE',0),('Z246','LESOTHO','EE',0),('Z247','ESWATINI','EE',0),
('Z248','COMORE','EE',0),('Z249','MAYOTTE','EE',0),('Z250','RIUNIONE','EE',0),('Z251','SANT ELENA','EE',0),
('Z252','SAHARA OCCIDENTALE','EE',0),
('Z300','STATI UNITI D AMERICA','EE',0),('Z301','CANADA','EE',0),('Z302','MESSICO','EE',0),('Z303','GUATEMALA','EE',0),
('Z304','BELIZE','EE',0),('Z305','HONDURAS','EE',0),('Z306','EL SALVADOR','EE',0),('Z307','NICARAGUA','EE',0),
('Z308','COSTA RICA','EE',0),('Z309','PANAMA','EE',0),('Z310','CUBA','EE',0),('Z311','GIAMAICA','EE',0),
('Z312','HAITI','EE',0),('Z313','REPUBBLICA DOMINICANA','EE',0),('Z314','BAHAMAS','EE',0),('Z315','BARBADOS','EE',0),
('Z316','TRINIDAD E TOBAGO','EE',0),('Z317','PORTO RICO','EE',0),('Z318','BERMUDA','EE',0),('Z319','GROENLANDIA','EE',0),
('Z320','SAINT PIERRE E MIQUELON','EE',0),('Z321','ANTIGUA E BARBUDA','EE',0),('Z322','DOMINICA','EE',0),('Z323','GRENADA','EE',0),
('Z324','SAINT KITTS E NEVIS','EE',0),('Z325','SAINT LUCIA','EE',0),('Z326','SAINT VINCENT E GRENADINE','EE',0),('Z327','ISOLE CAYMAN','EE',0),
('Z328','TURKS E CAICOS','EE',0),('Z329','ISOLE VERGINI BRITANNICHE','EE',0),('Z330','ISOLE VERGINI AMERICANE','EE',0),('Z331','ANGUILLA','EE',0),
('Z332','MONTSERRAT','EE',0),('Z333','ARUBA','EE',0),('Z334','CURACAO','EE',0),('Z335','SINT MAARTEN','EE',0),
('Z336','BONAIRE','EE',0),('Z337','SABA','EE',0),('Z338','SINT EUSTATIUS','EE',0),
('Z400','ARGENTINA','EE',0),('Z401','BOLIVIA','EE',0),('Z402','BRASILE','EE',0),('Z403','CILE','EE',0),
('Z404','COLOMBIA','EE',0),('Z405','ECUADOR','EE',0),('Z406','GUYANA','EE',0),('Z407','PARAGUAY','EE',0),
('Z408','PERU','EE',0),('Z409','SURINAME','EE',0),('Z410','URUGUAY','EE',0),('Z411','VENEZUELA','EE',0),
('Z412','ISOLE FALKLAND','EE',0),('Z413','GUYANA FRANCESE','EE',0),
('Z500','CINA','EE',0),('Z501','GIAPPONE','EE',0),('Z502','COREA DEL SUD','EE',0),('Z503','COREA DEL NORD','EE',0),
('Z504','MONGOLIA','EE',0),('Z505','TAIWAN','EE',0),('Z506','HONG KONG','EE',0),('Z507','MACAO','EE',0),
('Z508','INDIA','EE',0),('Z509','PAKISTAN','EE',0),('Z510','BANGLADESH','EE',0),('Z511','SRI LANKA','EE',0),
('Z512','NEPAL','EE',0),('Z513','BHUTAN','EE',0),('Z514','MALDIVE','EE',0),('Z515','AFGHANISTAN','EE',0),
('Z516','IRAN','EE',0),('Z517','IRAQ','EE',0),('Z518','SIRIA','EE',0),('Z519','LIBANO','EE',0),
('Z520','GIORDANIA','EE',0),('Z521','ARABIA SAUDITA','EE',0),('Z522','YEMEN','EE',0),('Z523','OMAN','EE',0),
('Z524','EMIRATI ARABI UNITI','EE',0),('Z525','QATAR','EE',0),('Z526','BAHREIN','EE',0),('Z527','KUWAIT','EE',0),
('Z528','ISRAELE','EE',0),('Z529','PALESTINA','EE',0),('Z530','KAZAKISTAN','EE',0),('Z531','UZBEKISTAN','EE',0),
('Z532','TURKMENISTAN','EE',0),('Z533','KIRGHIZISTAN','EE',0),('Z534','TAGIKISTAN','EE',0),('Z535','AZERBAIGIAN','EE',0),
('Z536','ARMENIA','EE',0),('Z537','GEORGIA','EE',0),
('Z600','AUSTRALIA','EE',0),('Z601','NUOVA ZELANDA','EE',0),('Z602','PAPUA NUOVA GUINEA','EE',0),('Z603','FIGI','EE',0),
('Z604','ISOLE SALOMONE','EE',0),('Z605','VANUATU','EE',0),('Z606','SAMOA','EE',0),('Z607','TONGA','EE',0),
('Z608','TUVALU','EE',0),('Z609','KIRIBATI','EE',0),('Z610','NAURU','EE',0),('Z611','PALAU','EE',0),
('Z612','MICRONESIA','EE',0),('Z613','ISOLE MARSHALL','EE',0),('Z614','NUOVA CALEDONIA','EE',0),('Z615','POLINESIA FRANCESE','EE',0),
('Z616','WALLIS E FUTUNA','EE',0),('Z617','GUAM','EE',0),('Z618','ISOLE MARIANNE SETTENTRIONALI','EE',0),('Z619','SAMOA AMERICANE','EE',0),
('Z620','ISOLE COOK','EE',0),('Z621','NIUE','EE',0),('Z622','TOKELAU','EE',0),('Z623','PITCAIRN','EE',0),
('Z624','ISOLA NORFOLK','EE',0),('Z625','ISOLA CHRISTMAS','EE',0),('Z626','ISOLE COCOS','EE',0),
('Z700','ANTARTIDE','EE',0),('Z701','TERRITORI FRANCESI DEL SUD','EE',0),('Z702','ISOLA BOUVET','EE',0),('Z703','ISOLE MINORI DEGLI STATI UNITI','EE',0),
('Z704','ISOLE MINORI REMOTE DELL OCEANIA','EE',0);

