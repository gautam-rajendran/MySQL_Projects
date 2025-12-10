/*Sub- Queries*/
use youtube;
select * from car_prices;

/*1. •	Find all cars priced higher than the average price of all cars.*/

select * from youtube.car_prices where price > (select avg(price) from youtube.car_prices);

/*2 •	Get all cars whose mileage is less than the minimum mileage of Toyota cars.*/
 select * from car_prices where mileage < (
 select min(mileage) from car_prices where make = "Toyota");
 
 /*3•	Display all cars whose price is greater than the average price of Honda cars.*/
 
 select * from car_prices where price >(
 select avg(price) from car_prices where make = "Honda");
 
 /*4. •	Find all cars that belong to the same state as the car with the highest price.*/
 
select * from car_prices where state=( select state from car_prices where price = (select max(price) from car_prices));

select * from car_prices where state = ( select state from car_prices order by price desc limit 1);

/*5•	Show all cars whose year is greater than the average year of Nissan cars.*/
select * from car_prices where year > (select avg(year) from car_prices where make = "Nissan");

select avg(year) from car_prices where make = "Nissan";

/*6•	Display cars having a price equal to the maximum price among Ford cars.*/

select * from car_prices where price = (select max(price) from car_prices where make="Ford");

/*7 •	List cars that are cheaper than the most expensive car in California (CA).*/
select * from car_prices where price <(
select max(price) from car_prices where state = "CA");

/*9 •	List all cars whose price is greater than the average price of cars in the same state. */

select * from car_prices as car
where price > (select avg(price) from car_prices as car2
where car.state = car2.state );

select distinct state from car_prices;

select avg(price),state from car_prices group by state;

/*10•	Get all cars whose price matches any of the top 3 prices in the table.*/
select * from car_prices where price in (
select distinct price from car_prices order by price desc limit 3);

select distinct price from car_prices order by price desc limit 3;

/*11•	Display all cars that have the same color as the most expensive Toyota.*/

select * from car_prices where color = (select color from car_prices where make = "Toyota" order by price desc limit 1);

select color from car_prices where make = "Toyota" order by price desc limit 1;

/*12 •	Find all cars where the price is higher than the average price of cars with the same model.*/

select avg(price), model from car_prices group by model;

select * from car_prices as car where price > ( select avg(price) from car_prices as car2 where car.model = car2.model);

/*13 •	Get all states having an average price greater than the average price in California (CA).*/

select distinct state from car_prices  as states where (select avg(price) from car_prices as avgstates where states.state = avgstates.state) > (
select avg(price) from car_prices where state="CA");

/*14 •	Show all cars whose mileage is less than the average mileage of cars having the same make.*/

select * from car_prices as car where mileage < (select avg(mileage) from car_prices as avemilegae where car.make=avemilegae.make);

select avg(price) from car_prices1;

/*15•	Compare between two tables — find all cars in car_prices whose price is higher than the average price in car_prices1.*/

select * from car_prices as car1 where car1.price > (
select avg(price) from car_prices1);

/*16 •	Find the make and model of cars whose price is above the overall average price and their mileage is below the overall average mileage.*/

select distinct make,model from car_prices as car1 where car1.price > (select avg(price) from car_prices) and car1.mileage < (select avg(price) from car_prices);

/*17 •	Display all car models that have a higher average price than the average price of Toyota cars in Florida (FL).*/
select model from car_prices as car1 where ( select avg(price) from car_prices as car2 where car1.model = car2.model)
 > (select avg(price) from car_prices where state="FL" and make = "Toyota") and state="FL";
 
 select avg(price) as average, make from car_prices where state = "FL" group by make;
 
 /*18 •	Find the top 5 most expensive cars whose price is greater than the average price of cars from the same state.*/
 
select distinct state ,make,model,price from car_prices as a
where price > 
(select avg(price)from car_prices as b
where a.state=b.state) order by price desc
limit 5;

/* 19 •	Retrieve cars that have a price greater than any Toyota car but less than the maximum price of all Honda cars.*/

select * from car_prices as a
where a.price > (select min(price) from car_prices where make = "Toyota")
and
a.price < (select max(price) from car_prices where make="Honda");

/*20 •	Show all distinct colors used by cars whose average mileage is less than the average mileage of cars in New York (NY).*/
select color from car_prices
group by color having avg(mileage) <(
select avg(mileage) from car_prices where state="NY");

select * from car_prices;
/*21•	Find the make and model of cars that are newer than the oldest car in Texas (TX) and cheaper than the average price of California (CA) cars.*/
 
 select distinct make, model from car_prices 
 where year > (select min(year) from car_prices where state="TX")
 and
 price < (select avg(price) from car_prices where state='CA');
 
 /*22 •	Get the list of car models that appear in both tables (car_prices and car_prices1) and have a higher price in car_prices than in car_prices1.*/
 select  distinct a.model as carprice from car_prices as a inner join car_prices1 as b
 on a.model=b.model
 where a.price > b.price;
 
 

