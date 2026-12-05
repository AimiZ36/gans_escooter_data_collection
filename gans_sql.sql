CREATE DATABASE gans;
USE gans;

CREATE TABLE IF NOT EXISTS `city` (
	`city_id` INTEGER UNSIGNED NOT NULL AUTO_INCREMENT UNIQUE,
	`city` VARCHAR(255) NOT NULL UNIQUE,
	`country` VARCHAR(255) NOT NULL,
	PRIMARY KEY(`city_id`)
);


CREATE TABLE IF NOT EXISTS `geo` (
	`city_id` INTEGER UNSIGNED NOT NULL UNIQUE,
	`latitude` DECIMAL(9,6) NOT NULL,
	`longitude` DECIMAL(9,6) NOT NULL,
	PRIMARY KEY(`city_id`)
);


CREATE TABLE IF NOT EXISTS `population` (
	`city_id` INTEGER UNSIGNED NOT NULL,
	`population` INTEGER NOT NULL,
	`year_retrieved` INTEGER NOT NULL,
	`pop_id` INTEGER UNSIGNED AUTO_INCREMENT UNIQUE,
	PRIMARY KEY(`pop_id`)
);

ALTER TABLE `geo`
ADD FOREIGN KEY(`city_id`) REFERENCES `City`(`city_id`)
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE `population`
ADD FOREIGN KEY(`city_id`) REFERENCES `City`(`city_id`)
ON UPDATE NO ACTION ON DELETE NO ACTION;

SELECT * FROM city;
DELETE FROM city WHERE city_id > 0;

SELECT c.city, c.country, g.latitude, g.longitude, p.population, p.year_retrieved
FROM city c
JOIN geo g ON c.city_id = g.city_id
JOIN population p ON c.city_id = p.city_id;

CREATE TABLE IF NOT EXISTS `weather` (
	`weather_id` INTEGER UNSIGNED NOT NULL AUTO_INCREMENT,
	`city_id` INTEGER UNSIGNED NOT NULL,
	`forecast_time` DATETIME NOT NULL,
	`temperature` FLOAT NOT NULL,
	`forecast` VARCHAR(255),
	`rain_in_last_3h` FLOAT,
	`wind_speed` FLOAT,
	`retrieval_time` DATETIME NOT NULL,
	PRIMARY KEY (`weather_id`),
	FOREIGN KEY (`city_id`) REFERENCES `city`(`city_id`)
		ON UPDATE NO ACTION ON DELETE NO ACTION
);

SELECT * FROM weather;
SELECT city_id,
    COUNT(*)
FROM weather
GROUP BY city_id;

CREATE TABLE IF NOT EXISTS `airports` (
	`airport_icao` VARCHAR(4) NOT NULL,
	`airport_iata` VARCHAR(3),
	`airport_name` VARCHAR(255),
	`city_id` INTEGER UNSIGNED NOT NULL,
	PRIMARY KEY (`airport_icao`),
	FOREIGN KEY (`city_id`) REFERENCES `city`(`city_id`)
);

CREATE TABLE IF NOT EXISTS `flights` (
	`flight_id` INTEGER UNSIGNED NOT NULL AUTO_INCREMENT,
	`airport_icao` VARCHAR(4) NOT NULL,
	`flight_number` VARCHAR(20),
	`scheduled_arrival` DATETIME,
	`origin_airport` VARCHAR(255),
	`retrieval_time` DATETIME NOT NULL,
	PRIMARY KEY (`flight_id`),
	FOREIGN KEY (`airport_icao`) REFERENCES `airports`(`airport_icao`)
);
