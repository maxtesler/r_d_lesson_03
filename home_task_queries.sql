
/*
 Завдання на SQL до лекції 03.
 */


/*
1.
Вивести кількість фільмів в кожній категорії.
Результат відсортувати за спаданням.
*/

select c.name as CategoryName,
	count(f.film_id) as FilmsCount 
from film f
	join film_category fc 		on fc.film_id = f.film_id 
	join category c 			on c.category_id = fc.category_id 
group by CategoryName
order by FilmsCount asc;

/*
2.
Вивести 10 акторів, чиї фільми брали на прокат найбільше.
Результат відсортувати за спаданням.
*/

select concat(a.first_name, ' ', a.last_name) as Actor,
    count(r.rental_id ) as RentalCount
from rental r 
    join inventory i 			on r.inventory_id = i.inventory_id
    join film_actor fa 			on i.film_id = fa.film_id
    join actor a 				on a.actor_id = fa.actor_id 
group by Actor
order by RentalCount desc
limit 10;

/*
3.
Вивести категорія фільмів, на яку було витрачено найбільше грошей
в прокаті
*/

select c.name as Category,
	sum(p.amount) as TotalRevenue
from payment p
	join rental r        	on p.rental_id = r.rental_id
	join inventory i     	on r.inventory_id = i.inventory_id
	join film_category fc 	on i.film_id = fc.film_id
	join category c      	on fc.category_id = c.category_id
group by c.name
order by TotalRevenue desc
limit 1;

/*
4.
Вивести назви фільмів, яких не має в inventory.
Запит має бути без оператора IN
*/

select f.Title as MovieTitle 
from film f 
where not exists (
	select 1
	from inventory i 
	where i.film_id = f.film_id 
);

/*
5.
Вивести топ 3 актори, які найбільше зʼявлялись в категорії фільмів “Children”.
*/

--в тимчасову таблицю cte виберемо фільми з категорією Children, після порахуємо по кожному актору к-сть фільмів
;with cte as (	select a.* 
				from film a
					join film_category fc  			on fc.film_id = a.film_id 
					join category c 				on c.category_id = fc.category_id
				where c.name = 'Children'	)
	select concat(a.first_name, ' ', a.last_name) as Actor,
		count(c.film_id) as MovieCount
	from cte c
		join film_actor fa 			on fa.film_id = c.film_id 
		join actor a 				on a.actor_id = fa.actor_id
	group by Actor
	order by MovieCount desc
	limit 3;






