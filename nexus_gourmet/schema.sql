-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `mydb` DEFAULT CHARACTER SET utf8 ;
USE `mydb` ;

-- -----------------------------------------------------
-- Table `mydb`.`user`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`user` ;

CREATE TABLE IF NOT EXISTS `mydb`.`user` (
  `id_usuario` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(100) NOT NULL,
  `senha` VARCHAR(225) NOT NULL,
  `cargo` ENUM('ADMIN', 'GARCOM', 'COZINHA') NOT NULL,
  PRIMARY KEY (`id_usuario`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`table`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`table` ;

CREATE TABLE IF NOT EXISTS `mydb`.`table` (
  `id_Mesa` INT NOT NULL AUTO_INCREMENT,
  `numero` INT NOT NULL,
  `status` ENUM('Livre', 'Ocupado') NOT NULL,
  `capacidade` INT NOT NULL,
  PRIMARY KEY (`id_Mesa`),
  UNIQUE INDEX `idMesa_UNIQUE` (`id_Mesa` ASC) VISIBLE,
  UNIQUE INDEX `Numero_UNIQUE` (`numero` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`product`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`product` ;

CREATE TABLE IF NOT EXISTS `mydb`.`product` (
  `id_Produto` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(100) NOT NULL,
  `preco` DECIMAL(10,2) NOT NULL,
  `categoria` ENUM('Bebida', 'Prato', 'Sobremesa') NOT NULL,
  PRIMARY KEY (`id_Produto`),
  UNIQUE INDEX `Nome_Produto_UNIQUE` (`nome` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`order`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`order` ;

CREATE TABLE IF NOT EXISTS `mydb`.`order` (
  `id_Comanda` INT NOT NULL AUTO_INCREMENT,
  `data_abertura` DATETIME NULL,
  `status` ENUM('Em preparo', 'Pendente', ' Pronto', 'Entregue', 'Cancelado') NOT NULL,
  `user_id_usuario` INT NOT NULL,
  `table_id_Mesa` INT NOT NULL,
  PRIMARY KEY (`id_Comanda`),
  UNIQUE INDEX `id_Comanda_UNIQUE` (`id_Comanda` ASC) VISIBLE,
  INDEX `fk_order_user_idx` (`user_id_usuario` ASC) VISIBLE,
  INDEX `fk_order_table1_idx` (`table_id_Mesa` ASC) VISIBLE,
  CONSTRAINT `fk_order_user`
    FOREIGN KEY (`user_id_usuario`)
    REFERENCES `mydb`.`user` (`id_usuario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_order_table1`
    FOREIGN KEY (`table_id_Mesa`)
    REFERENCES `mydb`.`table` (`id_Mesa`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`productorder`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`productorder` ;

CREATE TABLE IF NOT EXISTS `mydb`.`productorder` (
  `id_productorder` INT NOT NULL AUTO_INCREMENT,
  `quantidade` INT NOT NULL,
  `observacao` VARCHAR(225) NULL,
  `order_id_Comanda` INT NOT NULL,
  `product_id_Produto` INT NOT NULL,
  PRIMARY KEY (`id_productorder`),
  INDEX `fk_productorder_order1_idx` (`order_id_Comanda` ASC) VISIBLE,
  INDEX `fk_productorder_produtc1_idx` (`product_id_Produto` ASC) VISIBLE,
  CONSTRAINT `fk_productorder_order1`
    FOREIGN KEY (`order_id_Comanda`)
    REFERENCES `mydb`.`order` (`id_Comanda`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_productorder_produtc1`
    FOREIGN KEY (`product_id_Produto`)
    REFERENCES `mydb`.`product` (`id_Produto`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
