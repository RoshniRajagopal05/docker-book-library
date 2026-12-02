--
-- PostgreSQL database dump
--

\restrict cRtXT0e1mxzBabyjNVXkoKdx6zSRDLbIgMQOR9Lu0jhNiWdmKBJMlMF7TjyGU8w

-- Dumped from database version 16.16 (Debian 16.16-1.pgdg13+1)
-- Dumped by pg_dump version 16.16 (Debian 16.16-1.pgdg13+1)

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
-- Name: docker_test_books; Type: TABLE; Schema: public; Owner: library_user
--

CREATE TABLE public.docker_test_books (
    id integer NOT NULL,
    title character varying(150) NOT NULL,
    author character varying(100) NOT NULL
);


ALTER TABLE public.docker_test_books OWNER TO library_user;

--
-- Name: docker_test_books_id_seq; Type: SEQUENCE; Schema: public; Owner: library_user
--

CREATE SEQUENCE public.docker_test_books_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.docker_test_books_id_seq OWNER TO library_user;

--
-- Name: docker_test_books_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: library_user
--

ALTER SEQUENCE public.docker_test_books_id_seq OWNED BY public.docker_test_books.id;


--
-- Name: docker_test_books id; Type: DEFAULT; Schema: public; Owner: library_user
--

ALTER TABLE ONLY public.docker_test_books ALTER COLUMN id SET DEFAULT nextval('public.docker_test_books_id_seq'::regclass);


--
-- Data for Name: docker_test_books; Type: TABLE DATA; Schema: public; Owner: library_user
--

COPY public.docker_test_books (id, title, author) FROM stdin;
1	Atomic Habits	James Clear
2	The Alchemist	Paulo Coelho
\.


--
-- Name: docker_test_books_id_seq; Type: SEQUENCE SET; Schema: public; Owner: library_user
--

SELECT pg_catalog.setval('public.docker_test_books_id_seq', 2, true);


--
-- Name: docker_test_books docker_test_books_pkey; Type: CONSTRAINT; Schema: public; Owner: library_user
--

ALTER TABLE ONLY public.docker_test_books
    ADD CONSTRAINT docker_test_books_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

\unrestrict cRtXT0e1mxzBabyjNVXkoKdx6zSRDLbIgMQOR9Lu0jhNiWdmKBJMlMF7TjyGU8w

