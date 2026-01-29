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
-- Name: game; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.game (
    game_id integer NOT NULL,
    user_id integer NOT NULL,
    guesses integer NOT NULL
);


ALTER TABLE public.game OWNER TO freecodecamp;

--
-- Name: game_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.game_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.game_game_id_seq OWNER TO freecodecamp;

--
-- Name: game_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.game_game_id_seq OWNED BY public.game.game_id;


--
-- Name: test; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.test (
    test_id integer NOT NULL,
    name character varying(20) NOT NULL
);


ALTER TABLE public.test OWNER TO freecodecamp;

--
-- Name: test_game; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.test_game (
    game_id integer NOT NULL,
    test_id integer,
    guesses integer NOT NULL
);


ALTER TABLE public.test_game OWNER TO freecodecamp;

--
-- Name: test_game_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.test_game_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.test_game_game_id_seq OWNER TO freecodecamp;

--
-- Name: test_game_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.test_game_game_id_seq OWNED BY public.test_game.game_id;


--
-- Name: test_test_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.test_test_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.test_test_id_seq OWNER TO freecodecamp;

--
-- Name: test_test_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.test_test_id_seq OWNED BY public.test.test_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    name character varying(22) NOT NULL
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
-- Name: game game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.game ALTER COLUMN game_id SET DEFAULT nextval('public.game_game_id_seq'::regclass);


--
-- Name: test test_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.test ALTER COLUMN test_id SET DEFAULT nextval('public.test_test_id_seq'::regclass);


--
-- Name: test_game game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.test_game ALTER COLUMN game_id SET DEFAULT nextval('public.test_game_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: game; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.game VALUES (77, 33, 2);
INSERT INTO public.game VALUES (78, 34, 1);
INSERT INTO public.game VALUES (79, 35, 1);
INSERT INTO public.game VALUES (80, 36, 714);
INSERT INTO public.game VALUES (81, 36, 114);
INSERT INTO public.game VALUES (82, 36, 704);
INSERT INTO public.game VALUES (83, 36, 409);
INSERT INTO public.game VALUES (84, 37, 372);
INSERT INTO public.game VALUES (85, 38, 77);
INSERT INTO public.game VALUES (86, 36, 959);
INSERT INTO public.game VALUES (87, 36, 667);
INSERT INTO public.game VALUES (88, 36, 194);
INSERT INTO public.game VALUES (89, 36, 158);
INSERT INTO public.game VALUES (90, 36, 105);
INSERT INTO public.game VALUES (91, 37, 323);
INSERT INTO public.game VALUES (92, 38, 799);
INSERT INTO public.game VALUES (93, 36, 62);
INSERT INTO public.game VALUES (94, 36, 707);
INSERT INTO public.game VALUES (95, 36, 153);
INSERT INTO public.game VALUES (96, 36, 320);
INSERT INTO public.game VALUES (97, 36, 141);
INSERT INTO public.game VALUES (98, 37, 281);
INSERT INTO public.game VALUES (99, 38, 730);
INSERT INTO public.game VALUES (100, 36, 485);
INSERT INTO public.game VALUES (101, 36, 161);
INSERT INTO public.game VALUES (102, 36, 27);
INSERT INTO public.game VALUES (103, 36, 342);
INSERT INTO public.game VALUES (104, 36, 491);
INSERT INTO public.game VALUES (105, 37, 52);
INSERT INTO public.game VALUES (106, 38, 413);
INSERT INTO public.game VALUES (107, 36, 304);
INSERT INTO public.game VALUES (108, 39, 1);
INSERT INTO public.game VALUES (109, 36, 620);
INSERT INTO public.game VALUES (110, 36, 499);
INSERT INTO public.game VALUES (111, 36, 756);
INSERT INTO public.game VALUES (112, 36, 535);
INSERT INTO public.game VALUES (113, 37, 28);
INSERT INTO public.game VALUES (114, 38, 800);
INSERT INTO public.game VALUES (115, 36, 880);
INSERT INTO public.game VALUES (116, 40, 1);
INSERT INTO public.game VALUES (117, 36, 561);
INSERT INTO public.game VALUES (118, 36, 334);
INSERT INTO public.game VALUES (119, 36, 426);
INSERT INTO public.game VALUES (120, 36, 6);
INSERT INTO public.game VALUES (121, 37, 853);
INSERT INTO public.game VALUES (122, 38, 524);
INSERT INTO public.game VALUES (123, 36, 471);
INSERT INTO public.game VALUES (124, 36, 799);
INSERT INTO public.game VALUES (125, 36, 328);
INSERT INTO public.game VALUES (126, 36, 421);
INSERT INTO public.game VALUES (127, 36, 112);
INSERT INTO public.game VALUES (128, 37, 413);
INSERT INTO public.game VALUES (129, 38, 562);
INSERT INTO public.game VALUES (130, 36, 422);
INSERT INTO public.game VALUES (131, 36, 444);
INSERT INTO public.game VALUES (132, 36, 606);
INSERT INTO public.game VALUES (133, 36, 965);
INSERT INTO public.game VALUES (134, 36, 890);
INSERT INTO public.game VALUES (135, 37, 480);
INSERT INTO public.game VALUES (136, 38, 960);
INSERT INTO public.game VALUES (137, 36, 736);
INSERT INTO public.game VALUES (138, 36, 554);
INSERT INTO public.game VALUES (139, 36, 961);
INSERT INTO public.game VALUES (140, 36, 990);
INSERT INTO public.game VALUES (141, 36, 200);
INSERT INTO public.game VALUES (142, 37, 645);
INSERT INTO public.game VALUES (143, 38, 579);
INSERT INTO public.game VALUES (144, 36, 83);
INSERT INTO public.game VALUES (145, 36, 959);
INSERT INTO public.game VALUES (146, 36, 406);
INSERT INTO public.game VALUES (147, 36, 938);
INSERT INTO public.game VALUES (148, 36, 917);
INSERT INTO public.game VALUES (149, 37, 80);
INSERT INTO public.game VALUES (150, 38, 159);
INSERT INTO public.game VALUES (151, 36, 883);
INSERT INTO public.game VALUES (76, 32, 8);
INSERT INTO public.game VALUES (152, 41, 2);
INSERT INTO public.game VALUES (153, 36, 933);
INSERT INTO public.game VALUES (154, 36, 306);
INSERT INTO public.game VALUES (155, 36, 668);
INSERT INTO public.game VALUES (156, 36, 540);
INSERT INTO public.game VALUES (157, 37, 197);
INSERT INTO public.game VALUES (158, 38, 429);
INSERT INTO public.game VALUES (159, 36, 686);
INSERT INTO public.game VALUES (160, 36, 722);
INSERT INTO public.game VALUES (161, 36, 602);
INSERT INTO public.game VALUES (162, 36, 925);
INSERT INTO public.game VALUES (163, 36, 464);
INSERT INTO public.game VALUES (164, 37, 672);
INSERT INTO public.game VALUES (165, 38, 364);
INSERT INTO public.game VALUES (166, 36, 989);
INSERT INTO public.game VALUES (167, 36, 353);
INSERT INTO public.game VALUES (168, 36, 945);
INSERT INTO public.game VALUES (169, 36, 707);
INSERT INTO public.game VALUES (170, 36, 35);
INSERT INTO public.game VALUES (171, 37, 363);
INSERT INTO public.game VALUES (172, 38, 967);
INSERT INTO public.game VALUES (173, 36, 833);
INSERT INTO public.game VALUES (174, 36, 893);
INSERT INTO public.game VALUES (175, 36, 179);
INSERT INTO public.game VALUES (176, 36, 220);
INSERT INTO public.game VALUES (177, 36, 923);
INSERT INTO public.game VALUES (178, 37, 95);
INSERT INTO public.game VALUES (179, 38, 44);
INSERT INTO public.game VALUES (180, 36, 412);
INSERT INTO public.game VALUES (181, 36, 587);
INSERT INTO public.game VALUES (182, 36, 99);
INSERT INTO public.game VALUES (183, 36, 130);
INSERT INTO public.game VALUES (184, 36, 738);
INSERT INTO public.game VALUES (185, 37, 1001);
INSERT INTO public.game VALUES (186, 38, 134);
INSERT INTO public.game VALUES (187, 36, 464);
INSERT INTO public.game VALUES (188, 36, 701);
INSERT INTO public.game VALUES (189, 36, 997);
INSERT INTO public.game VALUES (190, 36, 417);
INSERT INTO public.game VALUES (191, 36, 646);
INSERT INTO public.game VALUES (192, 37, 244);
INSERT INTO public.game VALUES (193, 38, 831);
INSERT INTO public.game VALUES (194, 36, 463);
INSERT INTO public.game VALUES (195, 36, 159);
INSERT INTO public.game VALUES (196, 36, 66);
INSERT INTO public.game VALUES (197, 36, 357);
INSERT INTO public.game VALUES (198, 36, 459);
INSERT INTO public.game VALUES (199, 37, 45);
INSERT INTO public.game VALUES (200, 38, 658);
INSERT INTO public.game VALUES (201, 36, 704);
INSERT INTO public.game VALUES (202, 36, 134);
INSERT INTO public.game VALUES (203, 36, 565);
INSERT INTO public.game VALUES (204, 36, 595);
INSERT INTO public.game VALUES (205, 36, 867);
INSERT INTO public.game VALUES (206, 37, 121);
INSERT INTO public.game VALUES (207, 38, 551);
INSERT INTO public.game VALUES (208, 36, 60);
INSERT INTO public.game VALUES (209, 42, 285);
INSERT INTO public.game VALUES (210, 42, 911);
INSERT INTO public.game VALUES (211, 43, 740);
INSERT INTO public.game VALUES (212, 43, 303);
INSERT INTO public.game VALUES (213, 42, 495);
INSERT INTO public.game VALUES (214, 42, 776);
INSERT INTO public.game VALUES (215, 42, 547);
INSERT INTO public.game VALUES (216, 44, 268);
INSERT INTO public.game VALUES (217, 44, 511);
INSERT INTO public.game VALUES (218, 45, 929);
INSERT INTO public.game VALUES (219, 45, 48);
INSERT INTO public.game VALUES (220, 44, 797);
INSERT INTO public.game VALUES (221, 44, 649);
INSERT INTO public.game VALUES (222, 44, 908);
INSERT INTO public.game VALUES (223, 46, 237);
INSERT INTO public.game VALUES (224, 46, 609);
INSERT INTO public.game VALUES (225, 47, 540);
INSERT INTO public.game VALUES (226, 47, 802);
INSERT INTO public.game VALUES (227, 46, 65);
INSERT INTO public.game VALUES (228, 46, 3);
INSERT INTO public.game VALUES (229, 46, 718);
INSERT INTO public.game VALUES (230, 49, 18);
INSERT INTO public.game VALUES (231, 50, 620);
INSERT INTO public.game VALUES (232, 50, 561);
INSERT INTO public.game VALUES (233, 51, 394);
INSERT INTO public.game VALUES (234, 51, 326);
INSERT INTO public.game VALUES (235, 50, 571);
INSERT INTO public.game VALUES (236, 50, 612);
INSERT INTO public.game VALUES (237, 50, 63);
INSERT INTO public.game VALUES (238, 52, 361);
INSERT INTO public.game VALUES (239, 52, 573);
INSERT INTO public.game VALUES (240, 53, 635);
INSERT INTO public.game VALUES (241, 53, 865);
INSERT INTO public.game VALUES (242, 52, 295);
INSERT INTO public.game VALUES (243, 52, 339);
INSERT INTO public.game VALUES (244, 52, 887);
INSERT INTO public.game VALUES (245, 54, 870);
INSERT INTO public.game VALUES (246, 54, 782);
INSERT INTO public.game VALUES (247, 55, 102);
INSERT INTO public.game VALUES (248, 55, 964);
INSERT INTO public.game VALUES (249, 54, 62);
INSERT INTO public.game VALUES (250, 54, 452);
INSERT INTO public.game VALUES (251, 54, 888);
INSERT INTO public.game VALUES (252, 56, 935);
INSERT INTO public.game VALUES (253, 56, 144);
INSERT INTO public.game VALUES (254, 57, 321);
INSERT INTO public.game VALUES (255, 57, 835);
INSERT INTO public.game VALUES (256, 56, 66);
INSERT INTO public.game VALUES (257, 56, 596);
INSERT INTO public.game VALUES (258, 56, 987);


--
-- Data for Name: test; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.test VALUES (34, 'BEN');
INSERT INTO public.test VALUES (35, 'IG');
INSERT INTO public.test VALUES (36, 'JOE');
INSERT INTO public.test VALUES (37, 'LIM');
INSERT INTO public.test VALUES (38, 'LIAM');
INSERT INTO public.test VALUES (39, 'LIAN');
INSERT INTO public.test VALUES (40, 'TUTU');
INSERT INTO public.test VALUES (41, 'user_1769645948251');
INSERT INTO public.test VALUES (42, 'user_1769645948250');
INSERT INTO public.test VALUES (43, 'user_1769645979898');
INSERT INTO public.test VALUES (44, 'user_1769645979897');
INSERT INTO public.test VALUES (45, 'TU');
INSERT INTO public.test VALUES (46, 'PT');
INSERT INTO public.test VALUES (47, 'LOVE');


--
-- Data for Name: test_game; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.test_game VALUES (13, 34, 1);
INSERT INTO public.test_game VALUES (14, 34, 1);
INSERT INTO public.test_game VALUES (15, 38, 1);
INSERT INTO public.test_game VALUES (16, 39, 1);
INSERT INTO public.test_game VALUES (17, 38, 1);
INSERT INTO public.test_game VALUES (18, 40, 3);
INSERT INTO public.test_game VALUES (19, 34, 4);
INSERT INTO public.test_game VALUES (20, 34, 3);
INSERT INTO public.test_game VALUES (21, 34, 2);
INSERT INTO public.test_game VALUES (22, 34, 2);
INSERT INTO public.test_game VALUES (23, 34, 12);
INSERT INTO public.test_game VALUES (24, 35, 1);
INSERT INTO public.test_game VALUES (25, 41, 590);
INSERT INTO public.test_game VALUES (26, 41, 324);
INSERT INTO public.test_game VALUES (27, 42, 123);
INSERT INTO public.test_game VALUES (28, 42, 502);
INSERT INTO public.test_game VALUES (29, 41, 851);
INSERT INTO public.test_game VALUES (30, 41, 525);
INSERT INTO public.test_game VALUES (31, 41, 183);
INSERT INTO public.test_game VALUES (32, 43, 142);
INSERT INTO public.test_game VALUES (33, 43, 397);
INSERT INTO public.test_game VALUES (34, 44, 955);
INSERT INTO public.test_game VALUES (35, 44, 356);
INSERT INTO public.test_game VALUES (36, 43, 505);
INSERT INTO public.test_game VALUES (37, 43, 820);
INSERT INTO public.test_game VALUES (38, 43, 308);
INSERT INTO public.test_game VALUES (39, 34, 1);
INSERT INTO public.test_game VALUES (40, 45, 1);
INSERT INTO public.test_game VALUES (41, 45, 5);
INSERT INTO public.test_game VALUES (42, 46, 1);
INSERT INTO public.test_game VALUES (43, 47, 23);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (32, 'TOLU');
INSERT INTO public.users VALUES (33, 'paul');
INSERT INTO public.users VALUES (34, 'nao');
INSERT INTO public.users VALUES (35, 'joe');
INSERT INTO public.users VALUES (36, '0');
INSERT INTO public.users VALUES (37, '1');
INSERT INTO public.users VALUES (38, 'a');
INSERT INTO public.users VALUES (39, 'io');
INSERT INTO public.users VALUES (40, 'ko');
INSERT INTO public.users VALUES (41, 'OPE');
INSERT INTO public.users VALUES (42, 'user_1769656596687');
INSERT INTO public.users VALUES (43, 'user_1769656596686');
INSERT INTO public.users VALUES (44, 'user_1769656866785');
INSERT INTO public.users VALUES (45, 'user_1769656866784');
INSERT INTO public.users VALUES (46, 'user_1769656917829');
INSERT INTO public.users VALUES (47, 'user_1769656917828');
INSERT INTO public.users VALUES (48, '-0-');
INSERT INTO public.users VALUES (49, 'jules');
INSERT INTO public.users VALUES (50, 'user_1769657196359');
INSERT INTO public.users VALUES (51, 'user_1769657196358');
INSERT INTO public.users VALUES (52, 'user_1769657347536');
INSERT INTO public.users VALUES (53, 'user_1769657347535');
INSERT INTO public.users VALUES (54, 'user_1769657416690');
INSERT INTO public.users VALUES (55, 'user_1769657416689');
INSERT INTO public.users VALUES (56, 'user_1769657578908');
INSERT INTO public.users VALUES (57, 'user_1769657578907');


--
-- Name: game_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.game_game_id_seq', 258, true);


--
-- Name: test_game_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.test_game_game_id_seq', 43, true);


--
-- Name: test_test_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.test_test_id_seq', 47, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 57, true);


--
-- Name: game game_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.game
    ADD CONSTRAINT game_pkey PRIMARY KEY (game_id);


--
-- Name: test_game test_game_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.test_game
    ADD CONSTRAINT test_game_pkey PRIMARY KEY (game_id);


--
-- Name: test test_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.test
    ADD CONSTRAINT test_pkey PRIMARY KEY (test_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: game game_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.game
    ADD CONSTRAINT game_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- Name: test_game test_game_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.test_game
    ADD CONSTRAINT test_game_user_id_fkey FOREIGN KEY (test_id) REFERENCES public.test(test_id);


--
-- PostgreSQL database dump complete
--

