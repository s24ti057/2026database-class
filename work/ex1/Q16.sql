SELECT category.name,
       COUNT(DISTINCT rental.rental_id) AS rental_count,
       SUM(payment.amount) AS total_sales
FROM category
JOIN film_category
ON category.category_id = film_category.category_id
JOIN inventory
ON film_category.film_id = inventory.film_id
JOIN rental
ON inventory.inventory_id = rental.inventory_id
LEFT JOIN payment
ON rental.rental_id = payment.rental_id
GROUP BY category.category_id, category.name
ORDER BY rental_count DESC;