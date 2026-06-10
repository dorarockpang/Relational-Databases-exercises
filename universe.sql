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
    name character varying(50),
    description text,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    age_in_millions_of_years integer,
    distance_from_earth integer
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
-- Name: junction; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.junction (
    moon_id integer NOT NULL,
    planet_id integer NOT NULL,
    junction_id integer NOT NULL,
    name character varying(50)
);


ALTER TABLE public.junction OWNER TO freecodecamp;

--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(50),
    description text,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    age_in_millions_of_years integer,
    distance_from_earth integer,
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
    name character varying(50),
    description text,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    age_in_millions_of_years integer,
    distance_from_earth integer,
    diameter numeric(10,2),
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
    name character varying(50),
    description text,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    age_in_millions_of_years integer,
    distance_from_earth integer,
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

INSERT INTO public.galaxy VALUES (2, 'Milky Way', 'Spiral galaxy containing our solar system and billions of stars.', false, false, 13600, 0);
INSERT INTO public.galaxy VALUES (3, 'Andromeda', 'Large spiral galaxy closest to Milky Way, visible to naked eye.', false, false, 4500, 2600000);
INSERT INTO public.galaxy VALUES (4, 'Triangulum', 'Third largest galaxy in Local Group, notable for spiral structure.', false, false, 1150, 3000000);
INSERT INTO public.galaxy VALUES (5, 'Centaurus A', 'Radio galaxy with prominent dust lane and active central black hole.', false, true, 4000, 13000000);
INSERT INTO public.galaxy VALUES (6, 'Sombrero', 'Bright nucleus and large dust lane create distinctive hat appearance.', false, true, 8000, 29000000);
INSERT INTO public.galaxy VALUES (7, 'Whirlpool', 'Famous interacting spiral galaxy with a smaller companion galaxy nearby.', false, false, 1000, 23000000);


--
-- Data for Name: junction; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.junction VALUES (1, 1, 1, 'Moon and Earth');
INSERT INTO public.junction VALUES (2, 2, 2, 'Phobos and Mars');
INSERT INTO public.junction VALUES (6, 6, 3, 'Feta-a and Trappist-1a');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Earth s only natural satellite, causing tides and blocking sun.', false, true, 4500, 0, 1);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Mars inner moon, irregular shape, slowly spiraling towards the planet.', false, false, 4500, 0, 2);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Mars outer moon, small and irregular, captured asteroid likely.', false, false, 4500, 0, 2);
INSERT INTO public.moon VALUES (4, 'Epsilon-a', 'Rocky moon orbiting habitable zone planet in red dwarf system.', false, true, 8000, 40, 3);
INSERT INTO public.moon VALUES (5, 'Epsilon-b', 'Volcanic moon orbiting TRAPPIST-1e with potential subsurface ocean water.', false, true, 8000, 40, 3);
INSERT INTO public.moon VALUES (6, 'Feta-a', 'Ice-covered moon orbiting TRAPPIST-1f in cold outer system region.', false, true, 8000, 40, 4);
INSERT INTO public.moon VALUES (7, 'Feta-b', 'Rocky moon orbiting TRAPPIST-1f with potential geothermal activity below.', false, true, 8000, 40, 4);
INSERT INTO public.moon VALUES (8, 'Pismis-M1', 'Gas giant moon with thick atmosphere orbiting massive blue star.', false, true, 1000, 2600000, 5);
INSERT INTO public.moon VALUES (9, 'Pismis-M2', 'Rocky moon orbiting gas giant in Andromeda galaxy star system.', false, true, 1000, 2600000, 5);
INSERT INTO public.moon VALUES (10, 'Pismis-c1', 'Small rocky moon orbiting rocky planet in Andromeda galaxy.', false, false, 1000, 2600000, 6);
INSERT INTO public.moon VALUES (11, 'Pismis-c2', 'Irregular moon orbiting rocky planet in distant Andromeda galaxy system.', false, false, 1000, 2600000, 6);
INSERT INTO public.moon VALUES (12, 'Triangulum-M1', 'Ice moon orbiting gas giant in Triangulum galaxy star system.', false, true, 15, 3000000, 7);
INSERT INTO public.moon VALUES (13, 'Triangulum-M2', 'Rocky moon orbiting gas giant in Triangulum galaxy star system.', false, true, 15, 3000000, 7);
INSERT INTO public.moon VALUES (14, 'Triangulum-b1', 'Small rocky moon orbiting rocky planet in Triangulum galaxy.', false, false, 15, 3000000, 8);
INSERT INTO public.moon VALUES (15, 'Triangulum-b2', 'Irregular moon orbiting rocky planet in Triangulum galaxy system.', false, false, 15, 3000000, 8);
INSERT INTO public.moon VALUES (16, 'Centaurus-M1', 'Hot moon orbiting gas giant in radio galaxy Centaurus A.', false, true, 5, 13000000, 9);
INSERT INTO public.moon VALUES (17, 'Centaurus-M2', 'Rocky moon orbiting gas giant in radio galaxy Centaurus A.', false, true, 5, 13000000, 9);
INSERT INTO public.moon VALUES (18, 'Centaurus-b1', 'Small rocky moon orbiting rocky planet in Centaurus A.', false, false, 5, 13000000, 10);
INSERT INTO public.moon VALUES (19, 'Centaurus-b2', 'Irregular moon orbiting rocky planet in Centaurus A galaxy.', false, false, 5, 13000000, 10);
INSERT INTO public.moon VALUES (20, 'Sombrero-M1', 'Ice moon orbiting gas giant in Sombrero galaxy star system.', false, true, 20, 29000000, 11);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 'Blue planet with abundant water and known life forms.', true, true, 4500, 0, 12742.00, 1);
INSERT INTO public.planet VALUES (2, 'Mars', 'Red dusty planet with thin atmosphere and polar ice caps.', false, true, 4500, 0, 6779.00, 1);
INSERT INTO public.planet VALUES (3, 'TRAPPIST-1e', 'Rocky super-Earth in habitable zone of red dwarf star.', true, true, 8000, 40, 11000.00, 2);
INSERT INTO public.planet VALUES (4, 'TRAPPIST-1f', 'Rocky planet with potential water ice in red dwarf system.', false, true, 8000, 40, 11500.00, 2);
INSERT INTO public.planet VALUES (5, 'Pismis-b', 'Gas giant orbiting massive blue star in Andromeda galaxy.', false, true, 1000, 2600000, 140000.00, 3);
INSERT INTO public.planet VALUES (6, 'Pismis-c', 'Rocky exoplanet orbiting massive blue star in Andromeda galaxy.', false, true, 1000, 2600000, 15000.00, 3);
INSERT INTO public.planet VALUES (7, 'NGC-604-a', 'Gas giant orbiting blue supergiant in Triangulum spiral galaxy.', false, true, 15, 3000000, 135000.00, 4);
INSERT INTO public.planet VALUES (8, 'NGC-604-b', 'Rocky planet orbiting blue supergiant in Triangulum spiral galaxy.', false, true, 15, 3000000, 12000.00, 4);
INSERT INTO public.planet VALUES (9, 'AVCC-1a', 'Hot Jupiter orbiting massive blue star in radio galaxy.', false, true, 5, 13000000, 150000.00, 5);
INSERT INTO public.planet VALUES (10, 'AVCC-1b', 'Rocky planet orbiting massive blue star in radio galaxy.', false, true, 5, 13000000, 14000.00, 5);
INSERT INTO public.planet VALUES (11, 'M104-1a', 'Gas giant orbiting blue supergiant in Sombrero galaxy.', false, true, 20, 29000000, 145000.00, 6);
INSERT INTO public.planet VALUES (12, 'M104-1b', 'Rocky planet orbiting blue supergiant in Sombrero galaxy.', false, true, 20, 29000000, 13000.00, 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Yellow dwarf star at center of our solar system here.', false, true, 4600, 0, 2);
INSERT INTO public.star VALUES (2, 'TRAPPIST-1', 'Ultra-cool red dwarf hosting seven Earth-sized planets nearby.', false, true, 8000, 40, 2);
INSERT INTO public.star VALUES (3, 'Pismis 24-1', 'One of the most massive stars known in universe.', false, true, 1000, 5000, 3);
INSERT INTO public.star VALUES (4, 'NGC 604-1', 'Bright blue supergiant located in massive star forming region.', false, true, 15, 3000000, 4);
INSERT INTO public.star VALUES (5, 'AVCC 1', 'Massive blue star found within dust lanes of galaxy.', false, true, 5, 13000000, 5);
INSERT INTO public.star VALUES (6, 'M104-1', 'Bright blue supergiant located in bright nucleus of galaxy.', false, true, 20, 29000000, 6);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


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
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: galaxy id_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT id_unique UNIQUE (galaxy_id);


--
-- Name: junction junction_junction_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.junction
    ADD CONSTRAINT junction_junction_id_key UNIQUE (junction_id);


--
-- Name: junction junction_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.junction
    ADD CONSTRAINT junction_pkey PRIMARY KEY (junction_id);


--
-- Name: moon moon_id_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_id_unique UNIQUE (moon_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_id_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_id_unique UNIQUE (planet_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_id_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_id_unique UNIQUE (star_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: junction junction_moon_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.junction
    ADD CONSTRAINT junction_moon_id_fkey FOREIGN KEY (moon_id) REFERENCES public.moon(moon_id);


--
-- Name: junction junction_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.junction
    ADD CONSTRAINT junction_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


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

