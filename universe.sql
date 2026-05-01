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
-- Name: dummy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.dummy (
    dummy_id integer NOT NULL,
    code character varying(50) NOT NULL,
    description text,
    name character varying
);


ALTER TABLE public.dummy OWNER TO freecodecamp;

--
-- Name: dummy_dummy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.dummy_dummy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.dummy_dummy_id_seq OWNER TO freecodecamp;

--
-- Name: dummy_dummy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.dummy_dummy_id_seq OWNED BY public.dummy.dummy_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    name character varying(255),
    description text,
    age_in_millions_of_years integer,
    distance_from_earth numeric,
    planet_types integer,
    is_spherical boolean,
    has_life boolean,
    id integer NOT NULL,
    galaxy_id integer NOT NULL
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
-- Name: galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.galaxy ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.galaxy_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    name character varying(255),
    description text,
    age_in_millions_of_years integer,
    distance_from_earth numeric,
    planet_types integer,
    is_spherical boolean,
    has_life boolean,
    id integer NOT NULL,
    moon_id integer NOT NULL,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.moon ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.moon_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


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
    name character varying(255),
    description text,
    age_in_millions_of_years integer,
    distance_from_earth numeric,
    planet_types integer,
    is_spherical boolean,
    has_life boolean,
    id integer NOT NULL,
    planet_id integer NOT NULL,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.planet ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.planet_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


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
    name character varying(255),
    description text,
    age_in_millions_of_years integer,
    distance_from_earth numeric,
    planet_types integer,
    is_spherical boolean,
    has_life boolean,
    id integer NOT NULL,
    star_id integer NOT NULL,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.star ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.star_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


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
-- Name: dummy dummy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.dummy ALTER COLUMN dummy_id SET DEFAULT nextval('public.dummy_dummy_id_seq'::regclass);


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
-- Data for Name: dummy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.dummy VALUES (1, 'A001', 'First test row', NULL);
INSERT INTO public.dummy VALUES (2, 'A002', 'Second test row', NULL);
INSERT INTO public.dummy VALUES (3, 'A003', 'Third test row', NULL);
INSERT INTO public.dummy VALUES (4, 'A004', 'Fourth test row', NULL);
INSERT INTO public.dummy VALUES (5, 'A005', 'Fifth test row', NULL);
INSERT INTO public.dummy VALUES (6, 'A006', 'Sixth test row', NULL);
INSERT INTO public.dummy VALUES (7, 'A007', 'Seventh test row', NULL);
INSERT INTO public.dummy VALUES (8, 'A008', 'Eighth test row', NULL);
INSERT INTO public.dummy VALUES (9, 'A009', 'Ninth test row', NULL);
INSERT INTO public.dummy VALUES (10, 'A010', 'Tenth test row', NULL);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES ('Milky Way', 'Our home galaxy', 13600, 0, 1, true, true, 1, 1);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES ('Andromeda', 'Nearest spiral galaxy', 10000, 2537000, 1, true, false, 2, 2);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES ('Triangulum', 'Small spiral galaxy', 12000, 3000000, 1, true, false, 3, 3);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES ('Whirlpool', 'Interacting grand-design spiral', 400, 23000000, 1, true, false, 4, 4);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES ('Sombrero', 'Bright nucleus galaxy', 13000, 29000000, 2, true, false, 5, 5);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES ('Messier 87', 'Supergiant elliptical galaxy', 13000, 53000000, 2, true, false, 6, 6);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES ('NGC 1300', 'Barred spiral galaxy', 61000, 61000000, 1, true, false, 7, 7);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES ('NGC 6744', 'Spiral galaxy similar to Milky Way', 10000, 30000000, 1, true, false, 8, 8);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES ('Large Magellanic Cloud', 'Satellite galaxy', 11000, 163000, 3, true, false, 9, 9);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES ('Small Magellanic Cloud', 'Dwarf galaxy', 13000, 200000, 3, true, false, 10, 10);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES ('IC 1101', 'One of the largest galaxies', 13000, 1040000000, 2, true, false, 11, 11);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES ('NGC 4889', 'Elliptical galaxy', 13000, 308000000, 2, true, false, 12, 12);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES ('NGC 5128', 'Centaurus A galaxy', 12000, 13000000, 2, true, false, 13, 13);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES ('Messier 81', 'Spiral galaxy', 12000, 12000000, 1, true, false, 14, 14);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES ('Messier 82', 'Starburst galaxy', 12000, 12000000, 1, true, false, 15, 15);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES ('NGC 3370', 'Spiral galaxy', 10000, 98000000, 1, true, false, 16, 16);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES ('NGC 4622', 'Spiral galaxy', 10000, 111000000, 1, true, false, 17, 17);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES ('NGC 2841', 'Spiral galaxy', 12000, 46000000, 1, true, false, 18, 18);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES ('NGC 4414', 'Flocculent spiral galaxy', 10000, 62000000, 1, true, false, 19, 19);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES ('NGC 1512', 'Barred spiral galaxy', 11000, 38000000, 1, true, false, 20, 20);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('Moon', 'Earth natural satellite', 4500, 0, 1, true, false, 1, 1, 1);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('Phobos', 'Mars moon', 4500, 225, 1, false, false, 2, 2, 1);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('Deimos', 'Mars moon', 4500, 225, 1, false, false, 3, 3, 1);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('Europa', 'Jupiter moon with ocean', 4500, 778, 1, true, false, 4, 4, 1);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('Ganymede', 'Largest moon in solar system', 4500, 778, 1, true, false, 5, 5, 1);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('Callisto', 'Heavily cratered moon', 4500, 778, 1, true, false, 6, 6, 1);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('Io', 'Volcanically active moon', 4500, 778, 1, true, false, 7, 7, 1);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('Titan', 'Saturn moon with atmosphere', 4500, 1400, 1, true, false, 8, 8, 1);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('Enceladus', 'Ice geysers moon', 4500, 1400, 1, true, false, 9, 9, 1);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('Mimas', 'Small Saturn moon', 4500, 1400, 1, true, false, 10, 10, 1);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('Triton', 'Neptune largest moon', 4500, 4500, 1, true, false, 11, 11, 1);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('Charon', 'Pluto moon', 4500, 5900, 1, true, false, 12, 12, 1);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('Oberon', 'Uranus moon', 4500, 2870, 1, true, false, 13, 13, 1);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('Titania', 'Largest Uranus moon', 4500, 2870, 1, true, false, 14, 14, 1);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('Miranda', 'Uranus moon', 4500, 2870, 1, true, false, 15, 15, 1);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('Rhea', 'Saturn moon', 4500, 1400, 1, true, false, 16, 16, 1);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('Dione', 'Saturn moon', 4500, 1400, 1, true, false, 17, 17, 1);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('Tethys', 'Saturn moon', 4500, 1400, 1, true, false, 18, 18, 1);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('Hyperion', 'Irregular Saturn moon', 4500, 1400, 1, false, false, 19, 19, 1);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES ('Iapetus', 'Two-tone Saturn moon', 4500, 1400, 1, true, false, 20, 20, 1);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('Earth', 'Our home planet', 4500, 0, 1, true, true, 1, 1, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('Mars', 'Red planet', 4600, 225, 1, true, false, 2, 2, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('Venus', 'Hot planet with thick atmosphere', 4500, 108, 1, true, false, 3, 3, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('Mercury', 'Closest planet to Sun', 4500, 77, 1, true, false, 4, 4, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('Jupiter', 'Gas giant', 4500, 778, 2, true, false, 5, 5, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('Saturn', 'Ringed gas giant', 4500, 1400, 2, true, false, 6, 6, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('Uranus', 'Ice giant', 4500, 2870, 2, true, false, 7, 7, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('Neptune', 'Distant ice giant', 4500, 4500, 2, true, false, 8, 8, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('Kepler-22b', 'Exoplanet in habitable zone', 4000, 600000, 1, true, false, 9, 9, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('Proxima b', 'Closest exoplanet', 4500, 4.2, 1, true, false, 10, 10, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('Gliese 581g', 'Potentially habitable planet', 7000, 20, 1, true, false, 11, 11, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('HD 209458 b', 'Hot Jupiter', 4000, 159, 2, true, false, 12, 12, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('WASP-12b', 'Extremely hot gas giant', 2000, 870, 2, true, false, 13, 13, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('TrES-2b', 'Dark exoplanet', 3000, 750, 2, true, false, 14, 14, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('HD 189733 b', 'Well studied exoplanet', 6000, 64, 2, true, false, 15, 15, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('55 Cancri e', 'Super-Earth', 8000, 41, 1, true, false, 16, 16, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('GJ 1214 b', 'Water world candidate', 6000, 48, 1, true, false, 17, 17, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('Kepler-452b', 'Earth-like exoplanet', 6000, 1400, 1, true, false, 18, 18, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('TOI-700 d', 'Habitable zone planet', 5000, 100, 1, true, false, 19, 19, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES ('LHS 1140 b', 'Rocky exoplanet', 5000, 40, 1, true, false, 20, 20, 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES ('Sun', 'Our star', 4600, 0, 1, true, true, 1, 1, 1);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES ('Sirius', 'Brightest star in night sky', 242, 8.6, 1, true, false, 2, 2, 1);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES ('Betelgeuse', 'Red supergiant', 10000, 642.5, 2, true, false, 3, 3, 1);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES ('Rigel', 'Blue supergiant', 8000, 860, 2, true, false, 4, 4, 1);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES ('Proxima Centauri', 'Closest star to Sun', 4500, 4.24, 1, true, false, 5, 5, 1);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES ('Alpha Centauri A', 'Binary system star', 5000, 4.37, 1, true, false, 6, 6, 1);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES ('Alpha Centauri B', 'Binary system companion', 5000, 4.37, 1, true, false, 7, 7, 1);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES ('Vega', 'Bright star in Lyra', 455, 25, 1, true, false, 8, 8, 1);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES ('Polaris', 'North Star', 7000, 433, 2, true, false, 9, 9, 1);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES ('Arcturus', 'Red giant star', 7100, 36.7, 2, true, false, 10, 10, 1);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES ('Altair', 'Fast rotating star', 1000, 16.7, 1, true, false, 11, 11, 1);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES ('Aldebaran', 'Orange giant', 6500, 65, 2, true, false, 12, 12, 1);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES ('Spica', 'Binary star system', 12000, 250, 1, true, false, 13, 13, 1);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES ('Antares', 'Red supergiant', 12000, 550, 2, true, false, 14, 14, 1);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES ('Deneb', 'Blue-white supergiant', 10000, 2600, 2, true, false, 15, 15, 1);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES ('Capella', 'Multiple star system', 600, 42.9, 1, true, false, 16, 16, 1);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES ('Fomalhaut', 'Bright southern star', 440, 25, 1, true, false, 17, 17, 1);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES ('Regulus', 'Bright star in Leo', 1000, 79, 1, true, false, 18, 18, 1);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES ('Castor', 'Multiple star system', 200, 51.6, 1, true, false, 19, 19, 1);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES ('Pollux', 'Orange giant star', 724, 33.7, 2, true, false, 20, 20, 1);


--
-- Name: dummy_dummy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.dummy_dummy_id_seq', 11, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 20, true);


--
-- Name: galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_id_seq', 20, true);


--
-- Name: moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_id_seq', 20, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 20, true);


--
-- Name: star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_id_seq', 20, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 20, true);


--
-- Name: galaxy constraint_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT constraint_name UNIQUE (name);


--
-- Name: dummy dummy_code_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.dummy
    ADD CONSTRAINT dummy_code_key UNIQUE (code);


--
-- Name: dummy dummy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.dummy
    ADD CONSTRAINT dummy_pkey PRIMARY KEY (dummy_id);


--
-- Name: galaxy galaxy_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_unique UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_unique UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_unique UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_unique UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon fk_moon_planet; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT fk_moon_planet FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet fk_planet_star; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_planet_star FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star fk_star_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_star_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

