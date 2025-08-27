
-- Things learned from the 

-- 1. How many movies are in the dataset, how many movies where De Niro was lead, and what is the range of their release years?

SELECT count(movie_id) FROM Movies;

SELECT COUNT(DISTINCT movie_id)
FROM DeNiroRoles
WHERE role_type = 'Lead';

SELECT MIN(release_year) FROM Movies;
SELECT MAX(release_year) FROM Movies;
-- 221 movies are in the dataset, 113 where De Niro was lead, release year range from 1965 to 2026.



-- 2. What are the five longest movies by runtime?

SELECT title, runtime_minutes, plot_summary FROM Movies
ORDER BY runtime_minutes DESC LIMIT 10 OFFSET 4;
-- 1900, The Concert for New York City, Once Upon a Time in America, The Irishman, Killers of the Flower Moon



-- 3. What is the average worldwide_gross, budget, and imdb_rating for movies where DeNiro had a lead role?

SELECT AVG(worldwide_gross), AVG(budget), AVG(imdb_rating) 
FROM Movies 
WHERE imdb_rating > 1 AND runtime_minutes > 50;
-- 44745036.7790698, 19744102.5872093, 6.62451162790698


-- 4 .What were the top 10 movies spend the most money?

SELECT title  FROM Movies 
ORDER BY budget DESC LIMIT 10;
-- Killers of the Flower Moon, The Irishman, Little Fockers, Arthur and the Invisibles, The Good Shepherd, Showtime,Meet the Fockers,Analyze This,Amsterdam, The Adventures of Rocky & Bullwinkle



-- 5. How many awards and nominations has DeNiro received in total based on the dataset?
-- sum
SELECT COUNT(*) AS oscar_nomination
FROM DeNiroRoles
WHERE oscar_nomination_status != 'N/A';









-- Objective 2

-- 1. Who are the top 5 directors De Niro has worked with most frequently?

SELECT Directors.director_name, COUNT(*) AS number_of_movies
FROM Movies
JOIN Directors
	ON Movies.director_id = Directors.director_id
GROUP BY Directors.director_name
ORDER BY number_of_movies DESC;

--Matin Scorsese, Laurent Bouzereau, David O. Russell, Barry Levinson, Brian De Palma
	
	

-- 2. What are the top 10 De Niro movies by worldwide gross? For each of these movies, what was the budget, and who was the director?

SELECT title, budget, worldwide_gross, director_name
FROM Movies
JOIN Directors
	ON Movies.director_id = Directors.director_id
ORDER BY worldwide_gross DESC LIMIT 10;



-- 3 .What are the movies with the largest financial loss? And what’s the rotten tomatoes scores?

SELECT title, worldwide_gross - budget AS Profit, rotten_tomatoes_score
FROM Movies
ORDER BY Profit LIMIT 10;



-- 4.What is the average imdb_rating, rotten_tomatoes_score, and metacritic_score for movies with each genre?

SELECT genre_name, AVG(imdb_rating), AVG(rotten_tomatoes_score), AVG(metacritic_score)
FROM Movies
JOIN MovieGenres
	ON Movies.movie_id = MovieGenres.movie_id
JOIN Genres
	ON MovieGenres.genre_id = Genres.genre_id
WHERE runtime_minutes > 50 AND imdb_rating > 2 AND rotten_tomatoes_score > 2 AND metacritic_score > 2
GROUP BY genre_name
ORDER BY AVG(rotten_tomatoes_score) DESC ;



-- 5. For movies where De Niro was the lead, how do their average ratings compare to the movies where he was a supporting role.

SELECT role_type, AVG(imdb_rating), AVG(rotten_tomatoes_score), AVG(metacritic_score)
FROM Movies
JOIN DeNiroRoles
	ON Movies.movie_id = DeNiroRoles.movie_id
GROUP BY role_type;





