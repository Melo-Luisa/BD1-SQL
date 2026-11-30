-- 1) Obter o nome de todos os jogadores exceto daquele cujo natp e 1271.
SELECT * FROM jogadores WHERE natp IS NOT 1271;
-- 2) Para cada jogador que venceu algum torneio obtenha o seu nome, o nome do torneio e o ano da vitoria no torneio.
SELECT j.pnome, lt.nomet, t.ano
FROM
    jogadores j
    JOIN torneios t ON j.numj = t.numj
    JOIN lista_torneios lt ON t.numt = lt.numt;
-- 4) Obter os nomes dos jogadores que venceram uma ou mais vezes o torneio 1.
SELECT j.pnome
FROM
    jogadores j
    JOIN torneios t ON j.numj = t.numj
    JOIN lista_torneios lt ON t.numt = lt.numt
WHERE
    lt.numt = '1';

-- ou sem duplicatas
SELECT DISTINCT
    j.pnome
FROM
    jogadores j
    JOIN torneios t ON j.numj = t.numj
    JOIN lista_torneios lt ON t.numt = lt.numt
WHERE
    lt.numt = '1';

--  6) Obter o(s) nome(s) do(s) jogador(es) mais velho(s) que todos os outros jogadores. - Usando consulta aninhada
SELECT nome
FROM jogadores
WHERE
    ano_n = (
        SELECT MIN(ano_n)
        FROM jogadores
    );

-- 8) Obter o nome de cada jogador que não foi vencedor de torneios vencidos pelo jogador cujo nome é 'Sampras'. --Hard
SELECT pnome
FROM jogadores j
    JOIN torneios t ON j.numj = t.numj
WHERE
    numj NOT IN(
        SELECT t.numj
        FROM torneios t
            JOIN jogadores j ON t.numj = j.numj
        WHERE
            j.pnome = 'Sampras'
    );