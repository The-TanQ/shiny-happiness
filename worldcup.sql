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

DROP DATABASE worldcup;
--
-- Name: worldcup; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE worldcup WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE worldcup OWNER TO freecodecamp;

\connect worldcup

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
    year integer NOT NULL,
    round character varying(20) NOT NULL,
    winner_id integer NOT NULL,
    opponent_id integer NOT NULL,
    winner_goals integer NOT NULL,
    opponent_goals integer NOT NULL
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
-- Name: teams; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.teams (
    team_id integer NOT NULL,
    name character varying(20) NOT NULL
);


ALTER TABLE public.teams OWNER TO freecodecamp;

--
-- Name: teams_team_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.teams_team_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.teams_team_id_seq OWNER TO freecodecamp;

--
-- Name: teams_team_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.teams_team_id_seq OWNED BY public.teams.team_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: teams team_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams ALTER COLUMN team_id SET DEFAULT nextval('public.teams_team_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (149, 2018, 'Final', 273, 274, 4, 2);
INSERT INTO public.games VALUES (150, 2018, 'Third Place', 275, 276, 2, 0);
INSERT INTO public.games VALUES (151, 2018, 'Semi-Final', 274, 276, 2, 1);
INSERT INTO public.games VALUES (152, 2018, 'Semi-Final', 273, 275, 1, 0);
INSERT INTO public.games VALUES (153, 2018, 'Quarter-Final', 274, 277, 3, 2);
INSERT INTO public.games VALUES (154, 2018, 'Quarter-Final', 276, 278, 2, 0);
INSERT INTO public.games VALUES (155, 2018, 'Quarter-Final', 275, 279, 2, 1);
INSERT INTO public.games VALUES (156, 2018, 'Quarter-Final', 273, 280, 2, 0);
INSERT INTO public.games VALUES (157, 2018, 'Eighth-Final', 276, 281, 2, 1);
INSERT INTO public.games VALUES (158, 2018, 'Eighth-Final', 278, 282, 1, 0);
INSERT INTO public.games VALUES (159, 2018, 'Eighth-Final', 275, 283, 3, 2);
INSERT INTO public.games VALUES (160, 2018, 'Eighth-Final', 279, 284, 2, 0);
INSERT INTO public.games VALUES (161, 2018, 'Eighth-Final', 274, 285, 2, 1);
INSERT INTO public.games VALUES (162, 2018, 'Eighth-Final', 277, 286, 2, 1);
INSERT INTO public.games VALUES (163, 2018, 'Eighth-Final', 280, 287, 2, 1);
INSERT INTO public.games VALUES (164, 2018, 'Eighth-Final', 273, 288, 4, 3);
INSERT INTO public.games VALUES (165, 2014, 'Final', 289, 288, 1, 0);
INSERT INTO public.games VALUES (166, 2014, 'Third Place', 290, 279, 3, 0);
INSERT INTO public.games VALUES (167, 2014, 'Semi-Final', 288, 290, 1, 0);
INSERT INTO public.games VALUES (168, 2014, 'Semi-Final', 289, 279, 7, 1);
INSERT INTO public.games VALUES (169, 2014, 'Quarter-Final', 290, 291, 1, 0);
INSERT INTO public.games VALUES (170, 2014, 'Quarter-Final', 288, 275, 1, 0);
INSERT INTO public.games VALUES (171, 2014, 'Quarter-Final', 279, 281, 2, 1);
INSERT INTO public.games VALUES (172, 2014, 'Quarter-Final', 289, 273, 1, 0);
INSERT INTO public.games VALUES (173, 2014, 'Eighth-Final', 279, 292, 2, 1);
INSERT INTO public.games VALUES (174, 2014, 'Eighth-Final', 281, 280, 2, 0);
INSERT INTO public.games VALUES (175, 2014, 'Eighth-Final', 273, 293, 2, 0);
INSERT INTO public.games VALUES (176, 2014, 'Eighth-Final', 289, 294, 2, 1);
INSERT INTO public.games VALUES (177, 2014, 'Eighth-Final', 290, 284, 2, 1);
INSERT INTO public.games VALUES (178, 2014, 'Eighth-Final', 291, 295, 2, 1);
INSERT INTO public.games VALUES (179, 2014, 'Eighth-Final', 288, 282, 1, 0);
INSERT INTO public.games VALUES (180, 2014, 'Eighth-Final', 275, 296, 2, 1);


--
-- Data for Name: teams; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.teams VALUES (273, 'France');
INSERT INTO public.teams VALUES (274, 'Croatia');
INSERT INTO public.teams VALUES (275, 'Belgium');
INSERT INTO public.teams VALUES (276, 'England');
INSERT INTO public.teams VALUES (277, 'Russia');
INSERT INTO public.teams VALUES (278, 'Sweden');
INSERT INTO public.teams VALUES (279, 'Brazil');
INSERT INTO public.teams VALUES (280, 'Uruguay');
INSERT INTO public.teams VALUES (281, 'Colombia');
INSERT INTO public.teams VALUES (282, 'Switzerland');
INSERT INTO public.teams VALUES (283, 'Japan');
INSERT INTO public.teams VALUES (284, 'Mexico');
INSERT INTO public.teams VALUES (285, 'Denmark');
INSERT INTO public.teams VALUES (286, 'Spain');
INSERT INTO public.teams VALUES (287, 'Portugal');
INSERT INTO public.teams VALUES (288, 'Argentina');
INSERT INTO public.teams VALUES (289, 'Germany');
INSERT INTO public.teams VALUES (290, 'Netherlands');
INSERT INTO public.teams VALUES (291, 'Costa Rica');
INSERT INTO public.teams VALUES (292, 'Chile');
INSERT INTO public.teams VALUES (293, 'Nigeria');
INSERT INTO public.teams VALUES (294, 'Algeria');
INSERT INTO public.teams VALUES (295, 'Greece');
INSERT INTO public.teams VALUES (296, 'United States');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 180, true);


--
-- Name: teams_team_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.teams_team_id_seq', 296, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: teams teams_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_name_key UNIQUE (name);


--
-- Name: teams teams_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_pkey PRIMARY KEY (team_id);


--
-- Name: games fk_opponent; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT fk_opponent FOREIGN KEY (opponent_id) REFERENCES public.teams(team_id);


--
-- Name: games fk_winner; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT fk_winner FOREIGN KEY (winner_id) REFERENCES public.teams(team_id);


--
-- PostgreSQL database dump complete
--

