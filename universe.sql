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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: blackholes; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.blackholes (
    blackholes_id integer NOT NULL,
    name character varying(30) NOT NULL,
    code integer NOT NULL,
    supername text
);


ALTER TABLE public.blackholes OWNER TO freecodecamp;

--
-- Name: blackholes_blackhole_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.blackholes_blackhole_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.blackholes_blackhole_id_seq OWNER TO freecodecamp;

--
-- Name: blackholes_blackhole_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.blackholes_blackhole_id_seq OWNED BY public.blackholes.blackholes_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    code numeric,
    numbersuns integer,
    numberofgases integer
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    code integer,
    numberofcreaters integer,
    name character varying(30) NOT NULL,
    thereis boolean,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    code integer,
    numberofpeople integer,
    name character varying(30) NOT NULL,
    thereis boolean,
    star_id integer NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    code integer,
    numberof integer,
    name character varying(30) NOT NULL,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_id_seq OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_id_seq OWNED BY public.star.star_id;


--
-- Name: blackholes blackholes_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.blackholes ALTER COLUMN blackholes_id SET DEFAULT nextval('public.blackholes_blackhole_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_id_seq'::regclass);


--
-- Data for Name: blackholes; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.blackholes VALUES (1, 'alfa', 232, NULL);
INSERT INTO public.blackholes VALUES (2, 'juan', 9, NULL);
INSERT INTO public.blackholes VALUES (3, '22323', 9, NULL);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Vía Láctea', 232, 2, NULL);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 323, 4, NULL);
INSERT INTO public.galaxy VALUES (3, 'Galaxia del sombrero', 434, 6, NULL);
INSERT INTO public.galaxy VALUES (4, 'Via Lactea', 1, 1000, NULL);
INSERT INTO public.galaxy VALUES (5, 'Andromeda', 2, 200, NULL);
INSERT INTO public.galaxy VALUES (6, 'Sombrero', 3, 15, NULL);
INSERT INTO public.galaxy VALUES (7, 'Triangulum', 4, 400, NULL);
INSERT INTO public.galaxy VALUES (8, 'Centaurus', 5, 900, NULL);
INSERT INTO public.galaxy VALUES (9, 'Milky Way II', 6, 1200, NULL);
INSERT INTO public.galaxy VALUES (10, 'Vía Láctea', NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (11, 'Andrómeda', NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (12, 'Galaxia del Sombrero', NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (13, 'Via Lactea', 1, 100000000, NULL);
INSERT INTO public.galaxy VALUES (14, 'Andromeda', 2, 200000000, NULL);
INSERT INTO public.galaxy VALUES (15, 'Sombrero', 3, 150000000, NULL);
INSERT INTO public.galaxy VALUES (16, 'Triangulum', 4, 40000000, NULL);
INSERT INTO public.galaxy VALUES (17, 'Centaurus', 5, 90000000, NULL);
INSERT INTO public.galaxy VALUES (18, 'Milky Way II', 6, 120000000, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 223, 1223, 'moon', false, 1);
INSERT INTO public.moon VALUES (2, 545, 44, 'moon of jupiter', false, 1);
INSERT INTO public.moon VALUES (3, 13, 50, 'moon of marth', false, 1);
INSERT INTO public.moon VALUES (4, 1, 10, 'Luna Alfa', false, 1);
INSERT INTO public.moon VALUES (5, 2, 45, 'Luna Beta', false, 1);
INSERT INTO public.moon VALUES (6, 3, 120, 'Luna Gamma', false, 1);
INSERT INTO public.moon VALUES (7, 4, 5, 'Luna Delta', false, 1);
INSERT INTO public.moon VALUES (8, 5, 0, 'Luna Epsilon', false, 1);
INSERT INTO public.moon VALUES (9, 6, 88, 'Luna Zeta', false, 1);
INSERT INTO public.moon VALUES (10, 7, 230, 'Luna Eta', false, 1);
INSERT INTO public.moon VALUES (11, 8, 14, 'Luna Theta', false, 1);
INSERT INTO public.moon VALUES (12, 9, 2, 'Luna Iota', false, 1);
INSERT INTO public.moon VALUES (13, 10, 400, 'Luna Kappa', false, 1);
INSERT INTO public.moon VALUES (14, 11, 19, 'Luna Lambda', false, 1);
INSERT INTO public.moon VALUES (15, 12, 0, 'Luna Mu', false, 1);
INSERT INTO public.moon VALUES (16, 13, 75, 'Luna Nu', false, 1);
INSERT INTO public.moon VALUES (17, 14, 32, 'Luna Xi', false, 1);
INSERT INTO public.moon VALUES (18, 15, 150, 'Luna Omicron', false, 1);
INSERT INTO public.moon VALUES (19, 16, 8, 'Luna Pi', false, 1);
INSERT INTO public.moon VALUES (20, 17, 99, 'Luna Rho', false, 1);
INSERT INTO public.moon VALUES (21, 18, 54, 'Luna Sigma', false, 1);
INSERT INTO public.moon VALUES (22, 19, 12, 'Luna Tau', false, 1);
INSERT INTO public.moon VALUES (23, 20, 300, 'Luna Upsilon', false, 1);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 3343, 21212, 'tierra', true, 1);
INSERT INTO public.planet VALUES (2, 1, 0, 'Mercurio', false, 1);
INSERT INTO public.planet VALUES (3, 2, 0, 'Venus', false, 1);
INSERT INTO public.planet VALUES (4, 3, 790, 'Tierra', true, 1);
INSERT INTO public.planet VALUES (5, 4, 0, 'Marte', false, 1);
INSERT INTO public.planet VALUES (6, 5, 0, 'Júpiter', false, 1);
INSERT INTO public.planet VALUES (7, 6, 0, 'Saturno', false, 1);
INSERT INTO public.planet VALUES (8, 7, 0, 'Urano', false, 1);
INSERT INTO public.planet VALUES (9, 8, 0, 'Neptuno', false, 1);
INSERT INTO public.planet VALUES (10, 9, 0, 'Plutón', false, 1);
INSERT INTO public.planet VALUES (11, 10, 0, 'Ceres', false, 1);
INSERT INTO public.planet VALUES (12, 11, 0, 'Eris', false, 1);
INSERT INTO public.planet VALUES (13, 12, 0, 'Makemake', false, 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 4242, 22, 'estrellita', 1);
INSERT INTO public.star VALUES (2, 1, 1, 'Sol', 1);
INSERT INTO public.star VALUES (3, 2, 2, 'Sirio', 1);
INSERT INTO public.star VALUES (4, 3, 1, 'Vega', 1);
INSERT INTO public.star VALUES (5, 4, 4, 'Rigel', 1);
INSERT INTO public.star VALUES (6, 5, 2, 'Betelgeuse', 1);
INSERT INTO public.star VALUES (7, 6, 1, 'Altair', 1);
INSERT INTO public.star VALUES (8, NULL, NULL, 'Sol', 1);
INSERT INTO public.star VALUES (9, NULL, NULL, 'Sirio', 1);
INSERT INTO public.star VALUES (10, NULL, NULL, 'Alpheratz', 2);
INSERT INTO public.star VALUES (11, NULL, NULL, 'Estrella X', 3);
INSERT INTO public.star VALUES (12, 1, 1, 'Sol', 1);
INSERT INTO public.star VALUES (13, 2, 2, 'Sirio', 1);
INSERT INTO public.star VALUES (14, 3, 1, 'Vega', 1);
INSERT INTO public.star VALUES (15, 4, 4, 'Rigel', 1);
INSERT INTO public.star VALUES (16, 5, 2, 'Betelgeuse', 1);
INSERT INTO public.star VALUES (17, 6, 1, 'Altair', 1);


--
-- Name: blackholes_blackhole_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.blackholes_blackhole_id_seq', 3, true);


--
-- Name: galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_id_seq', 18, true);


--
-- Name: moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_id_seq', 23, true);


--
-- Name: planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_id_seq', 13, true);


--
-- Name: star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_id_seq', 17, true);


--
-- Name: blackholes blackholes_blackhole_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.blackholes
    ADD CONSTRAINT blackholes_blackhole_id_key UNIQUE (blackholes_id);


--
-- Name: blackholes blackholes_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.blackholes
    ADD CONSTRAINT blackholes_pkey PRIMARY KEY (blackholes_id);


--
-- Name: galaxy galaxy_galaxy_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_id_key UNIQUE (galaxy_id);


--
-- Name: galaxy galaxy_numberofgases_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_numberofgases_key UNIQUE (numberofgases);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_moon_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_moon_id_key UNIQUE (moon_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet planet_planet_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_id_key UNIQUE (planet_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_star_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_star_id_key UNIQUE (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

