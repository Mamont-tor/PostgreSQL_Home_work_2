SELECT name, lenght FROM tracks
WHERE lenght = (select max(lenght) FROM tracks);

SELECT name, lenght FROM tracks
WHERE lenght >= 210;

SELECT name FROM mus_collection 
WHERE year BETWEEN 2018 AND 2020;

SELECT name FROM artists
WHERE name NOT LIKE '% %';

SELECT name FROM tracks
WHERE name ILIKE 'my' OR name ILIKE 'my %' OR name ILIKE '% my' OR name ILIKE '% my %';

SELECT genre_id, count(*) from artists_genre
GROUP BY genre_id
ORDER BY genre_id;

SELECT COUNT(t.id) FROM tracks t 
LEFT JOIN albums a ON a.id = t.albums_id
WHERE a.year BETWEEN 2018 and 2020;

SELECT a.name, AVG(t.lenght) from albums a
LEFT JOIN tracks t ON a.id = t.albums_id
GROUP BY a.name;

SELECT a.name FROM artists a
WHERE a.name NOT IN 
	(SELECT a.name from artists a
	JOIN artists_albums aa ON a.id = aa.artists_id
	Join albums al ON aa.albums_id = al.id
	WHERE al.year =2020);

SELECT DISTINCT mc.name from mus_collection mc 
LEFT JOIN collection_tracks ct ON mc.id = ct.collection_id 
LEFT JOIN tracks t ON ct.tracks_id = t.id 
LEFT JOIN albums a ON t.albums_id = a.id 
LEFT JOIN artists_albums aa ON a.id = aa.albums_id 
LEFT JOIN artists ar ON aa.artists_id = ar.id 
WHERE ar."name" = 'Metallica';


