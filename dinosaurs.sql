-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
-- -----------------------------------------------------
-- Schema dinosaurs
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema dinosaurs
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `dinosaurs` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci ;
USE `dinosaurs` ;

-- -----------------------------------------------------
-- Table `dinosaurs`.`family`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `dinosaurs`.`family` (
  `family_id` INT NOT NULL,
  `family_name` VARCHAR(75) NOT NULL,
  PRIMARY KEY (`family_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `dinosaurs`.`time_period`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `dinosaurs`.`time_period` (
  `time_period_id` INT NOT NULL,
  `time_period` VARCHAR(75) NOT NULL,
  PRIMARY KEY (`time_period_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `dinosaurs`.`dinosaurs`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `dinosaurs`.`dinosaurs` (
  `dinosaur_id` INT NOT NULL,
  `dinosaur_name` VARCHAR(75) NOT NULL,
  `dinosaurs_scientific_name` VARCHAR(75) NOT NULL,
  `time_period_id` INT NOT NULL,
  `family_id` INT NOT NULL,
  PRIMARY KEY (`dinosaur_id`),
  INDEX `fk_dinosaurs_time_period_idx` (`time_period_id` ASC) VISIBLE,
  INDEX `fk_dinosaurs_family1_idx` (`family_id` ASC) VISIBLE,
  CONSTRAINT `fk_dinosaurs_family1`
    FOREIGN KEY (`family_id`)
    REFERENCES `dinosaurs`.`family` (`family_id`),
  CONSTRAINT `fk_dinosaurs_time_period`
    FOREIGN KEY (`time_period_id`)
    REFERENCES `dinosaurs`.`time_period` (`time_period_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `dinosaurs`.`location`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `dinosaurs`.`location` (
  `continent_id` INT NOT NULL,
  `continent` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`continent_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `dinosaurs`.`location_has_dinosaurs`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `dinosaurs`.`location_has_dinosaurs` (
  `continent_id` INT NOT NULL,
  `dinosaur_id` INT NOT NULL,
  PRIMARY KEY (`continent_id`, `dinosaur_id`),
  INDEX `fk_location_has_dinosaurs_dinosaurs1_idx` (`dinosaur_id` ASC) VISIBLE,
  INDEX `fk_location_has_dinosaurs_location1_idx` (`continent_id` ASC) VISIBLE,
  CONSTRAINT `fk_location_has_dinosaurs_dinosaurs1`
    FOREIGN KEY (`dinosaur_id`)
    REFERENCES `dinosaurs`.`dinosaurs` (`dinosaur_id`),
  CONSTRAINT `fk_location_has_dinosaurs_location1`
    FOREIGN KEY (`continent_id`)
    REFERENCES `dinosaurs`.`location` (`continent_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;

-- Insert statements
 INSERT INTO family (family_id, family_name) VALUES
(1, 'Allosauridae'),
(2, 'Tyrannosauridae'),
(3, 'Ceratopsidae'),
(4, 'Dromaeosauridae'),
(5, 'Stegosauridae'),
(6, 'Hadrosauridae');

INSERT INTO time_period (time_period_id, time_period) VALUES
(1, 'Triassic'),
(2, 'Jurassic'),
(3, 'Cretaceous');

INSERT INTO dinosaurs (dinosaur_id, dinosaur_name, dinosaurs_scientific_name, time_period_id, family_id) VALUES
(1, 'Allosaurus', 'Allosaurus fragilis', 2, 1),
(2, 'Tyrannosaurus', 'Tyrannosaurus rex', 3, 2),
(3, 'Triceratops', 'Triceratops horridus', 3, 3),
(4, 'Velociraptor', 'Velociraptor mongoliensis', 3, 4),
(5, 'Stegosaurus', 'Stegosaurus stenops', 2, 5),
(6, 'Parasaurolophus', 'Parasaurolophus walkeri', 3, 6);

INSERT INTO location (continent_id, continent) VALUES
(1, 'North America'),
(2, 'South America'),
(3, 'Europe'),
(4, 'Asia'),
(5, 'Africa'),
(6, 'Australia');

INSERT INTO location_has_dinosaurs (continent_id, dinosaur_id) VALUES
-- Allosaurus
(1, 1),
(3, 1),

-- Tyrannosaurus
(1, 2),

-- Triceratops
(1, 3),

-- Velociraptor
(4, 4),

-- Stegosaurus
(1, 5),
(3, 5),

-- Parasaurolophus
(1, 6);