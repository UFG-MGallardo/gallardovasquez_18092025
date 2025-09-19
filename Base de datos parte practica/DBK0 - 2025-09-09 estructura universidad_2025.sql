-- MySQL Workbench Synchronization
-- Generated: 2025-09-07 09:15
-- Model: New Model
-- Version: 1.0
-- Project: Name of the project
-- Author: Jaime Cortez Flores

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

CREATE SCHEMA IF NOT EXISTS `universidad_2025` DEFAULT CHARACTER SET utf8mb4 ;

CREATE TABLE IF NOT EXISTS `universidad_2025`.`estudiante` (
  `id_estudiante` INT(11) NOT NULL AUTO_INCREMENT,
  `fecha_nacimiento_estudiante` DATE NOT NULL COMMENT 'Tabla que registra todos los estudiantes',
  `estado_registro_estudiante` TINYINT(4) NOT NULL DEFAULT 1,
  `id_genero` INT(11) NOT NULL,
  PRIMARY KEY (`id_estudiante`),
  UNIQUE INDEX `id_estudiante_UNIQUE` (`id_estudiante` ASC),
  INDEX `fk_estudiante_genero1_idx` (`id_genero` ASC),
  CONSTRAINT `fk_estudiante_genero1`
    FOREIGN KEY (`id_genero`)
    REFERENCES `universidad_2025`.`genero` (`id_genero`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;

CREATE TABLE IF NOT EXISTS `universidad_2025`.`nombre_estudiante` (
  `id_nombre_estudiante` INT(11) NOT NULL AUTO_INCREMENT,
  `nombres_estudiante` VARCHAR(50) CHARACTER SET 'utf8mb4' COLLATE 'utf8mb4_general_ci' NOT NULL,
  `apellidos_estudiante` VARCHAR(50) CHARACTER SET 'utf8mb4' COLLATE 'utf8mb4_general_ci' NOT NULL,
  `estado_registro_estudiante` TINYINT(4) NOT NULL DEFAULT 1,
  `id_estudiante` INT(11) NOT NULL,
  PRIMARY KEY (`id_nombre_estudiante`),
  UNIQUE INDEX `id_nombre_estudiante_UNIQUE` (`id_nombre_estudiante` ASC),
  INDEX `fk_nombre_estudiante_estudiante1_idx` (`id_estudiante` ASC),
  CONSTRAINT `fk_nombre_estudiante_estudiante1`
    FOREIGN KEY (`id_estudiante`)
    REFERENCES `universidad_2025`.`estudiante` (`id_estudiante`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;

CREATE TABLE IF NOT EXISTS `universidad_2025`.`tipo_documento` (
  `id_tipo_documento` INT(11) NOT NULL AUTO_INCREMENT COMMENT 'Tabla que registra el catálogo de todos los tipo de documentos personales para identificación de estudiantes.',
  `nombre_tipo_documento` VARCHAR(45) CHARACTER SET 'utf8mb4' COLLATE 'utf8mb4_general_ci' NOT NULL,
  `estado_registro_tipo_documento` TINYINT(4) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id_tipo_documento`),
  UNIQUE INDEX `id_tipo_documento_UNIQUE` (`id_tipo_documento` ASC))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;

CREATE TABLE IF NOT EXISTS `universidad_2025`.`documento_personal` (
  `id_documento_personal` INT(11) NOT NULL AUTO_INCREMENT,
  `numero_documento` VARCHAR(45) CHARACTER SET 'utf8mb4' COLLATE 'utf8mb4_general_ci' NOT NULL,
  `estado_registro_documento_personal` TINYINT(4) NOT NULL DEFAULT 1,
  `id_estudiante` INT(11) NOT NULL,
  `id_tipo_documento` INT(11) NOT NULL,
  PRIMARY KEY (`id_documento_personal`),
  UNIQUE INDEX `id_documento_personal_UNIQUE` (`id_documento_personal` ASC),
  INDEX `fk_documento_personal_estudiante1_idx` (`id_estudiante` ASC),
  INDEX `fk_documento_personal_tipo_documento1_idx` (`id_tipo_documento` ASC),
  CONSTRAINT `fk_documento_personal_estudiante1`
    FOREIGN KEY (`id_estudiante`)
    REFERENCES `universidad_2025`.`estudiante` (`id_estudiante`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_documento_personal_tipo_documento1`
    FOREIGN KEY (`id_tipo_documento`)
    REFERENCES `universidad_2025`.`tipo_documento` (`id_tipo_documento`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;

CREATE TABLE IF NOT EXISTS `universidad_2025`.`contacto_estudiante` (
  `id_contacto_estudiante` INT(11) NOT NULL AUTO_INCREMENT,
  `contacto_estudiante` VARCHAR(45) NOT NULL,
  `estado_registro_contacto_estudiante` TINYINT(4) NOT NULL DEFAULT 1,
  `ultimo_contacto_estudiante` TINYINT(4) NOT NULL DEFAULT 1,
  `id_estudiante` INT(11) NOT NULL,
  `id_tipo_contacto` INT(11) NOT NULL,
  PRIMARY KEY (`id_contacto_estudiante`),
  UNIQUE INDEX `id_contacto_estudiante_UNIQUE` (`id_contacto_estudiante` ASC),
  INDEX `fk_contacto_estudiante_estudiante_idx` (`id_estudiante` ASC),
  INDEX `fk_contacto_estudiante_tipo_contacto1_idx` (`id_tipo_contacto` ASC),
  CONSTRAINT `fk_contacto_estudiante_estudiante`
    FOREIGN KEY (`id_estudiante`)
    REFERENCES `universidad_2025`.`estudiante` (`id_estudiante`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_contacto_estudiante_tipo_contacto1`
    FOREIGN KEY (`id_tipo_contacto`)
    REFERENCES `universidad_2025`.`tipo_contacto` (`id_tipo_contacto`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;

CREATE TABLE IF NOT EXISTS `universidad_2025`.`tipo_contacto` (
  `id_tipo_contacto` INT(11) NOT NULL AUTO_INCREMENT,
  `nombre_tipo_contacto` VARCHAR(45) CHARACTER SET 'utf8mb4' COLLATE 'utf8mb4_general_ci' NOT NULL,
  `estado_registro_tipo_contacto` TINYINT(4) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id_tipo_contacto`),
  UNIQUE INDEX `id_tipo_contacto_UNIQUE` (`id_tipo_contacto` ASC))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;

CREATE TABLE IF NOT EXISTS `universidad_2025`.`genero` (
  `id_genero` INT(11) NOT NULL AUTO_INCREMENT,
  `nombre_genero` VARCHAR(45) NOT NULL,
  `estado_registro_genero` TINYINT(4) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id_genero`),
  UNIQUE INDEX `id_genero_UNIQUE` (`id_genero` ASC))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
