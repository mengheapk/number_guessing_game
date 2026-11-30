--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    user_id integer NOT NULL,
    guesses integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 3, 930);
INSERT INTO public.games VALUES (2, 3, 451);
INSERT INTO public.games VALUES (3, 4, 340);
INSERT INTO public.games VALUES (4, 4, 13);
INSERT INTO public.games VALUES (5, 3, 977);
INSERT INTO public.games VALUES (6, 3, 877);
INSERT INTO public.games VALUES (7, 3, 463);
INSERT INTO public.games VALUES (8, 5, 511);
INSERT INTO public.games VALUES (9, 5, 52);
INSERT INTO public.games VALUES (10, 6, 915);
INSERT INTO public.games VALUES (11, 6, 370);
INSERT INTO public.games VALUES (12, 5, 139);
INSERT INTO public.games VALUES (13, 5, 721);
INSERT INTO public.games VALUES (14, 5, 876);
INSERT INTO public.games VALUES (15, 7, 741);
INSERT INTO public.games VALUES (16, 7, 121);
INSERT INTO public.games VALUES (17, 8, 817);
INSERT INTO public.games VALUES (18, 8, 85);
INSERT INTO public.games VALUES (19, 7, 131);
INSERT INTO public.games VALUES (20, 7, 685);
INSERT INTO public.games VALUES (21, 7, 334);
INSERT INTO public.games VALUES (22, 9, 231);
INSERT INTO public.games VALUES (23, 9, 918);
INSERT INTO public.games VALUES (24, 10, 193);
INSERT INTO public.games VALUES (25, 10, 224);
INSERT INTO public.games VALUES (26, 9, 817);
INSERT INTO public.games VALUES (27, 9, 529);
INSERT INTO public.games VALUES (28, 9, 443);
INSERT INTO public.games VALUES (29, 11, 800);
INSERT INTO public.games VALUES (30, 11, 477);
INSERT INTO public.games VALUES (31, 12, 895);
INSERT INTO public.games VALUES (32, 12, 30);
INSERT INTO public.games VALUES (33, 11, 892);
INSERT INTO public.games VALUES (34, 11, 268);
INSERT INTO public.games VALUES (35, 11, 793);
INSERT INTO public.games VALUES (36, 13, 598);
INSERT INTO public.games VALUES (37, 13, 829);
INSERT INTO public.games VALUES (38, 14, 473);
INSERT INTO public.games VALUES (39, 14, 535);
INSERT INTO public.games VALUES (40, 13, 131);
INSERT INTO public.games VALUES (41, 13, 93);
INSERT INTO public.games VALUES (42, 13, 761);
INSERT INTO public.games VALUES (43, 15, 364);
INSERT INTO public.games VALUES (44, 15, 474);
INSERT INTO public.games VALUES (45, 16, 105);
INSERT INTO public.games VALUES (46, 16, 627);
INSERT INTO public.games VALUES (47, 15, 353);
INSERT INTO public.games VALUES (48, 15, 318);
INSERT INTO public.games VALUES (49, 15, 56);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'user_1796021924861');
INSERT INTO public.users VALUES (2, 'user_1796021924860');
INSERT INTO public.users VALUES (3, 'user_1796021965779');
INSERT INTO public.users VALUES (4, 'user_1796021965778');
INSERT INTO public.users VALUES (5, 'user_1796021999535');
INSERT INTO public.users VALUES (6, 'user_1796021999534');
INSERT INTO public.users VALUES (7, 'user_1796022020983');
INSERT INTO public.users VALUES (8, 'user_1796022020982');
INSERT INTO public.users VALUES (9, 'user_1796022075180');
INSERT INTO public.users VALUES (10, 'user_1796022075179');
INSERT INTO public.users VALUES (11, 'user_1796022136881');
INSERT INTO public.users VALUES (12, 'user_1796022136880');
INSERT INTO public.users VALUES (13, 'user_1796022145550');
INSERT INTO public.users VALUES (14, 'user_1796022145549');
INSERT INTO public.users VALUES (15, 'user_1796022148866');
INSERT INTO public.users VALUES (16, 'user_1796022148865');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 49, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 16, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

