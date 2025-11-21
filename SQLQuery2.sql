USE BACKU1_W3_D5;

print('1. Conteggio dei verbali trascritti')
SELECT COUNT(*) AS NumeroVerbali
FROM Verbale;

print('2. Conteggio dei verbali trascritti raggruppati per anagrafe')
SELECT a.IdAnagrafica, a.Cognome, a.Nome,
COUNT(v.IdVerbale) AS NumeroVerbali
FROM Anagrafica a
LEFT JOIN
Verbale v ON a.IdAnagrafica=v.IdAnagrafica
GROUP BY a.IdAnagrafica, a.Cognome, a.Nome
ORDER BY NumeroVerbali DESC;

print('3. Conteggio dei verbali trascritti raggruppati per tipo di violazione')
SELECT 
Violazione.IdViolazione,
Violazione.Descrizione AS TipoViolazione,
COUNT(Verbale.IdVerbale) AS NumeroVerbali
FROM Violazione
LEFT JOIN Verbale ON Violazione.IdViolazione = Verbale.IdViolazione
GROUP BY Violazione.IdViolazione, Violazione.Descrizione
ORDER BY NumeroVerbali DESC;

print('4. Totale dei punti decurtati per ogni anagrafe')
SELECT a.IdAnagrafica, a.Cognome, a.Nome,  
SUM(v.DecurtamentoPunti) AS TotalePuntiDecurtati  
FROM Anagrafica a  
LEFT JOIN Verbale v  
ON a.IdAnagrafica = v.IdAnagrafica  
GROUP BY  a.IdAnagrafica, a.Cognome, a.Nome  
ORDER BY TotalePuntiDecurtati DESC;

print('5. Cognome, Nome, Data violazione, Indirizzo violazione, importo e punti decurtati per tutti gli anagrafici residenti a Palermo')
SELECT a.Cognome, a.Nome, v.DataViolazione, v.IndirizzoViolazione, v.Importo, v.DecurtamentoPunti
FROM Verbale v
INNER JOIN Anagrafica a ON v.IdAnagrafica = a.IdAnagrafica
WHERE a.Città = 'Palermo'
ORDER BY v.DataViolazione;

print('6. Cognome, Nome, Indirizzo, Data violazione, importo e punti decurtati per le violazioni fatte tra il febbraio 2009 e luglio 2009')
SELECT a.Cognome, a.Nome, a.Indirizzo, v.DataViolazione, v.Importo, v.DecurtamentoPunti
FROM Verbale v
INNER JOIN Anagrafica a ON v.IdAnagrafica = a.IdAnagrafica
WHERE v.DataViolazione >= '2009-02-01T00:00:00' AND v.DataViolazione <= '2009-07-31T23:59:59'
ORDER BY v.DataViolazione;

print('7. Totale degli importi per ogni anagrafico')
SELECT a.IdAnagrafica, a.Cognome, a.Nome,
SUM(v.Importo) AS TotaleImporti
FROM Anagrafica a
LEFT JOIN Verbale v ON a.IdAnagrafica = v.IdAnagrafica
GROUP BY a.IdAnagrafica, a.Cognome, a.Nome
ORDER BY TotaleImporti DESC;

print('8. Visualizzazione di tutti gli anagrafici residenti a Palermo')
SELECT * FROM Anagrafica
WHERE Città = 'Palermo';

print('9. Query che visualizzi Data violazione, Importo e decurta mento punti relativi ad una certa data')
--SELECT * FROM VERBALE;--MESSO PER FAR PROVARE CON DATE DIVERSE
SELECT DataViolazione, Importo, DecurtamentoPunti
FROM Verbale
WHERE DataViolazione = '2009-02-11T21:30:00';

print('10. Conteggio delle violazioni contestate raggruppate per Nominativo dell’agente di Polizia')
SELECT Nominativo_Agente, COUNT(*) AS ConteggioViolazioniAssegnate
FROM Verbale
GROUP BY Nominativo_Agente
ORDER BY ConteggioViolazioniAssegnate DESC;

print('11. Cognome, Nome, Indirizzo, Data violazione, Importo e punti decurtati per tutte le violazioni che superino il decurtamento di 5 punti')
SELECT a.Cognome, a.Nome, a.Indirizzo, v.DataViolazione, v.Importo, v.DecurtamentoPunti
FROM Verbale v
INNER JOIN Anagrafica a ON v.IdAnagrafica = a.IdAnagrafica
WHERE v.DecurtamentoPunti > 5
ORDER BY v.DecurtamentoPunti DESC;

print('12. Cognome, Nome, Indirizzo, Data violazione, Importo e punti decurtati per tutte le violazioni che superino l’importo di 400 euro')
SELECT a.Cognome, a.Nome, v.IndirizzoViolazione, v.DataViolazione, v.Importo, v.DecurtamentoPunti
FROM Verbale v
INNER JOIN Anagrafica a ON v.IdAnagrafica = a.IdAnagrafica
WHERE v.Importo >= 400
ORDER BY v.Importo DESC;