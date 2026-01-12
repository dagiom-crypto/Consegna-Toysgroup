/* TASK 4 */

/* TASK 4.1 */
/* Verificare che i campi definiti come PK siano univoci. */
/* Se le query non ritornano records l'univocità dei valori della PK è verificata */

SELECT id_categoria, COUNT(*) AS duplicati
FROM toysgroup.categoria
GROUP BY id_categoria
HAVING COUNT(*) > 1;

SELECT id_fornitore, COUNT(*) AS duplicati
FROM toysgroup.fornitore
GROUP BY id_fornitore
HAVING COUNT(*) > 1;

SELECT id_stato, COUNT(*) AS duplicati
FROM toysgroup.nazione
GROUP BY id_stato
HAVING COUNT(*) > 1;

SELECT id_negozio, COUNT(*) AS duplicati
FROM toysgroup.negozio
GROUP BY id_negozio
HAVING COUNT(*) > 1;

SELECT id_prodotto, COUNT(*) AS duplicati
FROM toysgroup.prodotto
GROUP BY id_prodotto
HAVING COUNT(*) > 1;

SELECT id_zona, COUNT(*) AS duplicati
FROM toysgroup.zona
GROUP BY id_zona
HAVING COUNT(*) > 1;

SELECT id_transazione, COUNT(*) AS duplicati
FROM toysgroup.vendite
GROUP BY id_transazione
HAVING COUNT(*) > 1;


/* TASK 4.2 */
/* Esporre l’elenco delle transazioni indicando nel result set il codice documento, la data, il nome del prodotto, la categoria del prodotto, 
il nome dello stato, il nome della regione di vendita e un campo booleano valorizzato 
in base alla condizione che siano passati più di 180 giorni dalla data vendita o meno (>180 -> True, <= 180 -> False). */
/* Il codice documento è stato interpretato come l'id della transazione. */

SELECT 
v.id_transazione AS codice_documento,
v.data_transazione,
p.nome_articolo,
c.nome_categoria,
n.nome_stato,
z.nome_zona,
CASE WHEN v.data_transazione > NOW() - INTERVAL 180 DAY THEN 'True' ELSE 'False' END AS entro_180gg
FROM toysgroup.vendite v 
LEFT JOIN toysgroup.prodotto p 
ON v.id_prodotto = p.id_prodotto 
LEFT JOIN toysgroup.categoria c 
ON v.id_categoria = c.id_categoria 
LEFT JOIN toysgroup.nazione n 
ON v.id_nazione =n.id_stato 
LEFT JOIN toysgroup.zona z 
ON v.id_zona = z.id_zona
ORDER BY v.data_transazione;


/* TASK 4.3 */
/* Esporre l’elenco dei prodotti che hanno venduto, in totale, una quantità maggiore della media delle vendite realizzate nell’ultimo anno censito.
Ogni valore della condizione deve risultare da una query e non deve essere inserito a mano. 
Nel result set devono comparire solo il codice prodotto e il totale venduto. */

SELECT
v.ID_PRODOTTO,
COUNT(*) AS NUMERO_PEZZI_VENDUTI
FROM toysgroup.prodotto p
LEFT JOIN toysgroup.vendite v 
ON p.id_prodotto = v.id_prodotto 
GROUP BY v.id_prodotto
HAVING COUNT(*) > 
( 
/* calcolo numero medio di pezzi venduti nell'ultimo anno registrato */
SELECT AVG(n_pezzi_per_prod) #1.2
FROM ( 
/*calcolo numero totale di pezzi venduti per prodotto nell'ultimo anno registrato */
SELECT 
ve.id_prodotto, 
COUNT(ve.id_prodotto) AS n_pezzi_per_prod 
FROM toysgroup.vendite ve
WHERE YEAR(ve.data_transazione) = (SELECT MAX(YEAR(ven.data_transazione)) FROM toysgroup.vendite ven)
GROUP BY ve.id_prodotto
) as TOT_VEND_PER_PROD
);



/* TASK 4.4 */
/* Esporre l’elenco dei soli prodotti venduti e per ognuno di questi il fatturato totale per anno. */

SELECT 
/* v.id_prodotto, */
p.nome_articolo,
YEAR(v.data_transazione) AS ANNO,
SUM(v.importo) AS FATTURATO_TOTALE_ANNUO
FROM toysgroup.vendite v
LEFT JOIN toysgroup.prodotto p
ON v.id_prodotto = p.id_prodotto
GROUP BY v.id_prodotto, YEAR(v.data_transazione)
ORDER BY YEAR(v.data_transazione), SUM(v.importo) DESC;


/* TASK 4.5 */
/* Esporre il fatturato totale per stato per anno. Ordina il risultato per data e per fatturato decrescente. */

SELECT 
n.nome_stato AS STATO,
YEAR(v.data_transazione) AS ANNO,
SUM(v.importo) AS FATTURATO_TOTALE
FROM toysgroup.vendite v
LEFT JOIN toysgroup.nazione n
ON v.id_nazione = n.id_stato
GROUP BY n.nome_stato, YEAR(v.data_transazione)
ORDER BY YEAR(v.data_transazione), SUM(v.importo) DESC;


/* TASK 4.6 */
/* Rispondere alla seguente domanda: qual è la categoria di articoli maggiormente richiesta dal mercato? */

SELECT 
c.nome_categoria ,
COUNT(*) AS NUMERO_ARTICOLI_VENDUTI
from toysgroup.vendite v
LEFT JOIN toysgroup.categoria c
ON v.id_categoria = c.id_categoria
GROUP BY c.nome_categoria, c.ID_CATEGORIA
ORDER BY COUNT(*) DESC
LIMIT 1;


/* TASK 4.7 */
/* Rispondere alla seguente domanda: quali sono i prodotti invenduti? Proponi due approcci risolutivi differenti. */

SELECT
p.id_prodotto,
p.nome_articolo
FROM toysgroup.prodotto p
LEFT JOIN toysgroup.vendite v
ON p.id_prodotto = v.id_prodotto
WHERE v.id_prodotto IS NULL;


SELECT
p.id_prodotto,
p.nome_articolo
FROM toysgroup.prodotto p
WHERE p.id_prodotto 
NOT IN 
(
SELECT DISTINCT v.id_prodotto
FROM toysgroup.vendite v
);


/* TASK 4.8 */
/* Creare una vista sui prodotti in modo tale da esporre una “versione denormalizzata” delle informazioni
utili (codice prodotto, nome prodotto, nome categoria) */

CREATE VIEW toysgroup.dettaglio_prodotti as 
SELECT 
p.ID_PRODOTTO AS CODICE_PRODOTTO,
p.NOME_ARTICOLO AS NOME_PRODOTTO,
c.NOME_CATEGORIA AS CATEGORIA_PRODOTTO
FROM toysgroup.prodotto p 
LEFT JOIN toysgroup.categoria c 
ON p.id_categoria = c.id_categoria
;


/* TASK 4.9 */
/* Creare una vista per le informazioni geografiche */
/* Sono state create due viste, una normalizzata e una parzialmente denormalizzata */

CREATE VIEW toysgroup.informazioni_geografiche as 
SELECT 
z.ID_ZONA,
s.ID_STATO,
n.ID_NEGOZIO
FROM toysgroup.negozio n
LEFT JOIN toysgroup.nazione s
ON n.id_stato = s.id_stato
LEFT JOIN toysgroup.zona z 
ON s.id_zona = z.id_zona
ORDER BY z.id_zona
;

CREATE VIEW toysgroup.informazioni_geografiche_denorm as 
SELECT 
z.ID_ZONA,
z.NOME_ZONA,
s.ID_STATO,
s.NOME_STATO,
n.ID_NEGOZIO,
n.NOME_NEGOZIO,
n.INDIRIZZO
FROM toysgroup.negozio n
LEFT JOIN toysgroup.nazione s
ON n.id_stato = s.id_stato
LEFT JOIN toysgroup.zona z 
ON s.id_zona = z.id_zona
ORDER BY z.id_zona
;

