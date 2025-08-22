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
-- Name: user_guess; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.user_guess (
    user_id integer NOT NULL,
    number_of_guesses integer NOT NULL
);


ALTER TABLE public.user_guess OWNER TO freecodecamp;

--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    username character varying(22) NOT NULL,
    user_id integer NOT NULL,
    games integer DEFAULT 0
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
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: user_guess; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.user_guess VALUES (1, 4);
INSERT INTO public.user_guess VALUES (1, 5);
INSERT INTO public.user_guess VALUES (1, 2);
INSERT INTO public.user_guess VALUES (1, 6);
INSERT INTO public.user_guess VALUES (20, 93);
INSERT INTO public.user_guess VALUES (20, 400);
INSERT INTO public.user_guess VALUES (21, 638);
INSERT INTO public.user_guess VALUES (21, 285);
INSERT INTO public.user_guess VALUES (20, 375);
INSERT INTO public.user_guess VALUES (20, 413);
INSERT INTO public.user_guess VALUES (20, 563);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES ('y', 2, 0);
INSERT INTO public.users VALUES ('user_1755729336415', 3, 0);
INSERT INTO public.users VALUES ('user_1755729336414', 4, 0);
INSERT INTO public.users VALUES ('user_1755729889130', 5, 0);
INSERT INTO public.users VALUES ('user_1755729889129', 6, 0);
INSERT INTO public.users VALUES ('user_1755730896313', 7, 0);
INSERT INTO public.users VALUES ('user_1755730896312', 8, 0);
INSERT INTO public.users VALUES ('user_1755731462186', 9, 0);
INSERT INTO public.users VALUES ('user_1755731462185', 10, 0);
INSERT INTO public.users VALUES ('user_1755731636879', 11, 0);
INSERT INTO public.users VALUES ('user_1755731636878', 12, 0);
INSERT INTO public.users VALUES ('yyy', 13, 1);
INSERT INTO public.users VALUES ('lll', 14, 1);
INSERT INTO public.users VALUES ('user_1755817290086', 16, 2);
INSERT INTO public.users VALUES ('user_1755817290087', 15, 5);
INSERT INTO public.users VALUES ('eee', 17, 1);
INSERT INTO public.users VALUES ('rrr', 18, 1);
INSERT INTO public.users VALUES ('', 19, 1);
INSERT INTO public.users VALUES ('ttt', 1, 7);
INSERT INTO public.users VALUES ('user_1755822454784', 21, 2);
INSERT INTO public.users VALUES ('user_1755822454785', 20, 5);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 21, true);


--
-- Name: users users_user_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_user_id_key UNIQUE (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- PostgreSQL database dump complete
--

