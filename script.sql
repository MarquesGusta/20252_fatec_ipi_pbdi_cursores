-- cursor para atualizar campos e remover linhas
-- opera de cima para baixo e de baixo para cima
-- de cima para baixo: remover todas as tiplas em que video_count é desconhecido
-- de baixo para cima: exibir as tuplas remanescentes
DO $$
DECLARE
     cur_delete REFCURSOR;
     tupla RECORD;
BEGIN
     -- scroll viabiliza a navegação de baixo para cima
     OPEN cur_delete SCROLL FOR
     SELECT * FROM tb_top_youtubers;
     LOOP
          FETCH cur_delete INTO tupla;
          EXIT WHEN NOT FOUND;
               IF tupla.video_count IS NULL THEN
                    DELETE FROM tb_top_youtubers WHERE CURRENT OF cur_delete;
               END IF;
     END LOOP;
     LOOP
          FETCH BACKWARD FROM cur_delete INTO tupla;
          EXIT WHEN NOT FOUND;
          RAISE NOTICE '%', tupla;
     END LOOP;
     CLOSE cur_delete;
END;
$$



-- cursor (vinculado e vinculado) com parametros nomeados e posicionados(pela ordem)
-- DO $$
-- DECLARE
-- 	--1. declaração
-- 	v_ano INT := 2010;
--      v_inscritos INT := 60000000;
--      cur_ano_inscritos CURSOR(ano INT, inscritos INT) FOR
--      SELECT youtuber FROM tb_top_youtubers
--      WHERE sarted >= ano AND subscribers >= inscritos;
--      v_youtuber VARCHAR(200);
-- BEGIN
-- 	-- passando argumentos pela ordem posicional
--      -- OPEN cur_ano_inscritos(v_ano, v_inscritos)
--      -- passando argumentos por nome
--      OPEN cur_ano_inscritos(ano := v_ano, inscritos := v_inscritos);
--      LOOP
--           FETCH cur_ano_inscritos INTO v_youtuber;
--           EXIT WHEN NOT FOUND;
--           RAISE NOTICE '%', v_youtuber;
--      END LOOP;
--      CLOSE cur_ano_inscritos;
-- END;
-- $$


-- DO $$
-- DECLARE
-- 	--1. declaração
-- 	cur_nomes_e_inscritos REFCURSOR;
-- 	v_nome_tabela VARCHAR(200) := 'tb_top_youtubers';
--      tupla RECORD;
--      resultado TEXT DEFAULT '';
-- BEGIN
-- 	--2. abertura
-- 	OPEN cur_nomes_e_inscritos FOR EXECUTE
-- 		format('SELECT youtuber, subscribers FROM %s', v_nome_tabela);
-- 	LOOP
-- 	--3. recuperação dos dados
-- 		FETCH cur_nomes_e_inscritos INTO tupla;
-- 		EXIT WHEN NOT FOUND;
--           resultado := resultado || tupla.youtuber || ':' || tupla.subscribers || ',';
-- 	END LOOP;
-- 	--4. fechamento
-- 	CLOSE cur_nomes_e_inscritos;
-- 	RAISE NOTICE '%s', resultado;
-- END;
-- $$


-- 2.7
-- cursor vinculado(bound)
-- DO $$
-- DECLARE
-- 	--1. declaração
--      cur_nomes_e_inscritos CURSOR FOR
--      SELECT youtuber, subscribers FROM tb_top_youtubers;
--      tupla RECORD;
--      resultado TEXT DEFAULT '';
-- BEGIN
-- 	--2. abertura
--      OPEN cur_nomes_e_inscritos;

-- 	--3. recuperação dos dados
--      FETCH cur_nomes_e_inscritos INTO tupla;
--      WHILE FOUND LOOP
--           resultado := resultado || tupla.youtuber || ':' || tupla.subscribers || ',';
--           FETCH cur_nomes_e_inscritos INTO tupla;
--      END LOOP;

-- 	--4. fechamento
--      CLOSE cur_nomes_e_inscritos;
--      RAISE NOTICE '%', resultado;
-- END;
-- $$

-- DO $$
-- DECLARE
-- 	--1. declaração
-- 	-- isso é um cursor não vinculado de query dinâmica
-- 	cur_nomes_a_partir_de REFCURSOR;
-- 	v_youtuber VARCHAR(200);
-- 	v_ano INT := 2008;
-- 	v_nome_tabela VARCHAR(200) := 'tb_top_youtubers';
-- BEGIN
-- 	--2. abertura
-- 	OPEN cur_nomes_a_partir_de FOR EXECUTE
-- 		format('SELECT youtuber FROM %s WHERE sarted >= $1', v_nome_tabela)USING v_ano;
-- 	LOOP
-- 	--3. recuperação dos dados
-- 		FETCH cur_nomes_a_partir_de INTO v_youtuber;
-- 		EXIT WHEN NOT FOUND;
-- 		RAISE NOTICE '%s', v_youtuber;
-- 	END LOOP;
-- 	--4. fechamento
-- 	CLOSE cur_nomes_a_partir_de;
-- END;
-- $$

-- DO
-- $$
-- DECLARE
-- 	--1. declaração
-- 	-- isso é um cursor não vinculado(sem especificar o SELECT dele)
-- 	cur_nomes_youtubers REFCURSOR;
-- 	v_youtuber VARCHAR(200);
-- BEGIN
-- 	--2. abertura
-- 	OPEN cur_nomes_youtubers FOR
-- 		SELECT youtuber FROM tb_top_youtubers;
-- 	LOOP
-- 		--3. recuperação dos dados
-- 		FETCH cur_nomes_youtubers INTO v_youtuber;
-- 		EXIT WHEN NOT FOUND;
-- 		RAISE NOTICE '%', v_youtuber;
-- 	END LOOP;
-- 	--4. fechamento
-- 	CLOSE cur_nomes_youtubers;
-- END;
-- $$

-- CREATE TABLE tb_top_youtubers(
-- 	cod_top_youtubers SERIAL PRIMARY KEY,
-- 	rank INT,
-- 	youtuber VARCHAR(200),
-- 	subscribers INT,
-- 	video_views VARCHAR(200),
-- 	video_count INT,
-- 	category VARCHAR(200),
-- 	sarted INT
-- );

-- select * from tb_top_youtubers;