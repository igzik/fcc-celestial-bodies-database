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

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(255) NOT NULL,
    description text,
    has_life boolean,
    age_in_millions_of_years integer
);

ALTER TABLE public.galaxy OWNER TO freecodecamp;

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(255) NOT NULL,
    description text,
    distance_from_earth numeric,
    planet_id integer
);

ALTER TABLE public.moon OWNER TO freecodecamp;

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(255) NOT NULL,
    description text,
    has_life boolean,
    orbital_period_in_days integer,
    star_id integer
);

ALTER TABLE public.planet OWNER TO freecodecamp;

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;

CREATE TABLE public.planet_types (
    planet_types_id integer NOT NULL,
    name character varying(255) NOT NULL,
    description text,
    characteristics text
);

ALTER TABLE public.planet_types OWNER TO freecodecamp;

CREATE SEQUENCE public.planet_types_planet_types_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER TABLE public.planet_types_planet_types_id_seq OWNER TO freecodecamp;

ALTER SEQUENCE public.planet_types_planet_types_id_seq OWNED BY public.planet_types.planet_types_id;

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(255) NOT NULL,
    description text,
    is_spherical boolean,
    galaxy_id integer
);

ALTER TABLE public.star OWNER TO freecodecamp;

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);

ALTER TABLE ONLY public.planet_types ALTER COLUMN planet_types_id SET DEFAULT nextval('public.planet_types_planet_types_id_seq'::regclass);

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Nasza rodzima galaktyka', true, 13600);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Najbliższa duża galaktyka', false, 10000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Mała galaktyka spiralna', false, 12000);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Galaktyka o nietypowym kształcie', false, 11000);
INSERT INTO public.galaxy VALUES (5, 'Pinwheel', 'Galaktyka spiralna widoczna od góry', false, 13000);
INSERT INTO public.galaxy VALUES (6, 'Cartwheel', 'Galaktyka pierścieniowa', false, 10000);

INSERT INTO public.moon VALUES (1, 'Luna', 'Księżyc Ziemi', 384400, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Księżyc Marsa 1', 78000000, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Księżyc Marsa 2', 78000000, 4);
INSERT INTO public.moon VALUES (4, 'Io', 'Księżyc Jowisza', 628000000, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 'Księżyc Jowisza', 628000000, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'Księżyc Jowisza', 628000000, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Księżyc Jowisza', 628000000, 5);
INSERT INTO public.moon VALUES (8, 'Titan', 'Księżyc Saturna', 1200000000, 6);
INSERT INTO public.moon VALUES (9, 'Enceladus', 'Księżyc Saturna', 1200000000, 6);
INSERT INTO public.moon VALUES (10, 'Mimas', 'Księżyc Saturna', 1200000000, 6);
INSERT INTO public.moon VALUES (11, 'Dione', 'Księżyc Saturna', 1200000000, 6);
INSERT INTO public.moon VALUES (12, 'Rhea', 'Księżyc Saturna', 1200000000, 6);
INSERT INTO public.moon VALUES (13, 'Titania', 'Księżyc Urana', 2700000000, 7);
INSERT INTO public.moon VALUES (14, 'Oberon', 'Księżyc Urana', 2700000000, 7);
INSERT INTO public.moon VALUES (15, 'Umbriel', 'Księżyc Urana', 2700000000, 7);
INSERT INTO public.moon VALUES (16, 'Ariel', 'Księżyc Urana', 2700000000, 7);
INSERT INTO public.moon VALUES (17, 'Miranda', 'Księżyc Urana', 2700000000, 7);
INSERT INTO public.moon VALUES (18, 'Triton', 'Księżyc Neptuna', 4300000000, 8);
INSERT INTO public.moon VALUES (19, 'Proteus', 'Księżyc Neptuna', 4300000000, 8);
INSERT INTO public.moon VALUES (20, 'Nereid', 'Księżyc Neptuna', 4300000000, 8);

INSERT INTO public.planet VALUES (1, 'Mercury', 'Najmniejsza planeta', false, 88, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'Najgorętsza planeta', false, 225, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 'Nasz dom', true, 365, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 'Czerwona planeta', false, 687, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Największa planeta', false, 4333, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Planeta z pierścieniami', false, 10759, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Lodowy olbrzym', false, 30688, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Najdalsza planeta układu', false, 60182, 1);
INSERT INTO public.planet VALUES (9, 'Kepler-22b', 'Egzoplaneta w ekosferze', false, 290, 2);
INSERT INTO public.planet VALUES (10, 'Proxima Centauri b', 'Egzoplaneta najbliżej nas', false, 11, 2);
INSERT INTO public.planet VALUES (11, 'Gliese 581g', 'Egzoplaneta potencjalnie skalista', false, 37, 3);
INSERT INTO public.planet VALUES (12, 'TRAPPIST-1d', 'Egzoplaneta w układzie TRAPPIST', false, 4, 4);

INSERT INTO public.planet_types VALUES (1, 'Terrestrial', 'Planety skaliste', 'Posiadają stałą powierzchnię');
INSERT INTO public.planet_types VALUES (2, 'Gas Giant', 'Gazowe olbrzymy', 'Składają się głównie z gazu, brak stałej powierzchni');
INSERT INTO public.planet_types VALUES (3, 'Ice Giant', 'Lodowe olbrzymy', 'Zawierają więcej ciężkich pierwiastków niż gazowe olbrzymy');

INSERT INTO public.star VALUES (1, 'Sun', 'Centrum naszego układu słonecznego', true, 1);
INSERT INTO public.star VALUES (2, 'Sirius', 'Najjaśniejsza gwiazda na nocnym niebie', true, 1);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 'Czerwony nadolbrzym', true, 1);
INSERT INTO public.star VALUES (4, 'Rigel', 'Błękitny nadolbrzym', true, 1);
INSERT INTO public.star VALUES (5, 'Vega', 'Jasna gwiazda w gwiazdozbiorze Lutni', true, 1);
INSERT INTO public.star VALUES (6, 'Altair', 'Gwiazda w gwiazdozbiorze Orła', true, 1);

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);

SELECT pg_catalog.setval('public.planet_types_planet_types_id_seq', 3, true);

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);

ALTER TABLE ONLY public.planet_types
    ADD CONSTRAINT planet_types_name_key UNIQUE (name);

ALTER TABLE ONLY public.planet_types
    ADD CONSTRAINT planet_types_pkey PRIMARY KEY (planet_types_id);

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);