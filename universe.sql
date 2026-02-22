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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(15) NOT NULL,
    description text,
    galaxy_types character varying(15) NOT NULL,
    age_in_millions_of_years numeric(10,2) NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: galaxy_planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy_planet (
    galaxy_id integer NOT NULL,
    planet_id integer NOT NULL,
    name character varying(20) NOT NULL,
    galaxy_planet_id integer NOT NULL
);


ALTER TABLE public.galaxy_planet OWNER TO freecodecamp;

--
-- Name: galaxy_planet_galaxy_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_planet_galaxy_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_planet_galaxy_planet_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_planet_galaxy_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_planet_galaxy_planet_id_seq OWNED BY public.galaxy_planet.galaxy_planet_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(15) NOT NULL,
    description text,
    is_spherical boolean NOT NULL,
    has_life boolean NOT NULL,
    age_in_millions_of_years numeric(10,2) NOT NULL,
    distance_from_earth integer NOT NULL,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(15) NOT NULL,
    description text,
    is_spherical boolean NOT NULL,
    has_life boolean NOT NULL,
    age_in_millions_of_years numeric(10,2) NOT NULL,
    distance_from_earth integer NOT NULL,
    planet_types character varying(15) NOT NULL,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(15) NOT NULL,
    description text,
    is_spherical boolean NOT NULL,
    distance_from_earth integer NOT NULL,
    age_in_millions_of_years numeric(10,2) NOT NULL,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: galaxy_planet galaxy_planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_planet ALTER COLUMN galaxy_planet_id SET DEFAULT nextval('public.galaxy_planet_galaxy_planet_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home galaxy', 'Spiral', 13600.00);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest large galaxy', 'Spiral', 10000.50);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Small spiral galaxy', 'Spiral', 8000.25);
INSERT INTO public.galaxy VALUES (4, 'Messier87', 'Supergiant elliptical galaxy', 'Elliptical', 13000.75);
INSERT INTO public.galaxy VALUES (5, 'LargeMagell', 'Satellite galaxy of Milky Way', 'Irregular', 11000.10);
INSERT INTO public.galaxy VALUES (6, 'Sombrero', 'Bright galaxy with large bulge', 'Spiral', 13250.40);


--
-- Data for Name: galaxy_planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy_planet VALUES (1, 3, 'Ea Way', 1);
INSERT INTO public.galaxy_planet VALUES (1, 4, 'Mary', 2);
INSERT INTO public.galaxy_planet VALUES (2, 5, 'Vega ', 3);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Earth natural satellite', true, false, 4500.00, 384, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Moon of Mars', true, false, 4500.00, 78, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Second moon of Mars', true, false, 4500.00, 78, 4);
INSERT INTO public.moon VALUES (4, 'Io', 'Volcanically active moon', true, false, 4500.00, 628, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 'Ice covered moon', true, false, 4500.00, 628, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'Largest moon in Solar System', true, false, 4500.00, 628, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Heavily cratered moon', true, false, 4500.00, 628, 5);
INSERT INTO public.moon VALUES (8, 'Titan', 'Moon with thick atmosphere', true, false, 4500.00, 1275, 6);
INSERT INTO public.moon VALUES (9, 'Enceladus', 'Icy moon with geysers', true, false, 4500.00, 1275, 6);
INSERT INTO public.moon VALUES (10, 'Mimas', 'Small moon of Saturn', true, false, 4500.00, 1275, 6);
INSERT INTO public.moon VALUES (15, 'Rhea', 'Moon of Saturn', true, false, 4500.00, 1275, 6);
INSERT INTO public.moon VALUES (16, 'Iapetus', 'Two tone colored moon', true, false, 4500.00, 1275, 6);
INSERT INTO public.moon VALUES (17, 'Dione', 'Ice moon of Saturn', true, false, 4500.00, 1275, 6);
INSERT INTO public.moon VALUES (18, 'Tethys', 'Cratered Saturn moon', true, false, 4500.00, 1275, 6);
INSERT INTO public.moon VALUES (11, 'Triton', 'Largest moon of Neptune', true, false, 4500.00, 4351, 8);
INSERT INTO public.moon VALUES (20, 'Nereid', 'Irregular moon of Neptune', true, false, 4500.00, 4351, 8);
INSERT INTO public.moon VALUES (12, 'Charon', 'Moon of Pluto', true, false, 4500.00, 5900, 9);
INSERT INTO public.moon VALUES (13, 'Oberon', 'Moon of Uranus', true, false, 4500.00, 2724, 7);
INSERT INTO public.moon VALUES (14, 'Titania', 'Largest moon of Uranus', true, false, 4500.00, 2724, 7);
INSERT INTO public.moon VALUES (19, 'Miranda', 'Moon with extreme cliffs', true, false, 4500.00, 2724, 7);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Closest planet to the Sun', true, false, 4500.00, 77, 'Terrestrial', 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'Hot planet with thick atmosphere', true, false, 4500.00, 38, 'Terrestrial', 1);
INSERT INTO public.planet VALUES (3, 'Earth', 'Our home planet', true, true, 4540.00, 0, 'Terrestrial', 1);
INSERT INTO public.planet VALUES (4, 'Mars', 'The red planet', true, false, 4500.00, 56, 'Terrestrial', 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Largest planet in Solar System', true, false, 4500.00, 628, 'GasGiant', 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Planet with prominent rings', true, false, 4500.00, 1275, 'GasGiant', 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Ice giant with tilted axis', true, false, 4500.00, 2724, 'IceGiant', 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Farthest known giant planet', true, false, 4500.00, 4351, 'IceGiant', 1);
INSERT INTO public.planet VALUES (9, 'Pluto', 'Dwarf planet in Kuiper belt', true, false, 4500.00, 5900, 'Dwarf', 1);
INSERT INTO public.planet VALUES (10, 'Kepler22b', 'Exoplanet in habitable zone', true, false, 4000.50, 600, 'Exoplanet', 4);
INSERT INTO public.planet VALUES (11, 'ProximaB', 'Exoplanet orbiting Proxima', true, false, 4800.75, 4, 'Exoplanet', 4);
INSERT INTO public.planet VALUES (12, 'Gliese581g', 'Potentially habitable world', true, false, 7000.20, 20, 'Exoplanet', 5);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Star at center of Solar System', true, 0, 4600.00, 1);
INSERT INTO public.star VALUES (2, 'Sirius', 'Brightest star in night sky', true, 9, 242.00, 2);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 'Red supergiant star', true, 642, 10000.50, 3);
INSERT INTO public.star VALUES (5, 'Vega', 'Bright star in Lyra', true, 25, 455.20, 5);
INSERT INTO public.star VALUES (6, 'Rigel', 'Blue supergiant in Orion', true, 860, 8000.30, 4);
INSERT INTO public.star VALUES (4, 'ProximaCen', 'Closest star to Sun', true, 4, 4500.75, 6);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: galaxy_planet_galaxy_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_planet_galaxy_planet_id_seq', 3, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: galaxy_planet galaxy_planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_planet
    ADD CONSTRAINT galaxy_planet_name_key UNIQUE (name);


--
-- Name: galaxy_planet galaxy_planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_planet
    ADD CONSTRAINT galaxy_planet_pkey PRIMARY KEY (galaxy_planet_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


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
