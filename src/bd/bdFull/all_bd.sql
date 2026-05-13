--
-- PostgreSQL database dump
--

-- Dumped from database version 16.3
-- Dumped by pg_dump version 16.3

-- Started on 2026-05-13 15:38:47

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

--
-- TOC entry 5 (class 2615 OID 2200)
-- Name: public; Type: SCHEMA; Schema: -; Owner: ivan
--

-- *not* creating schema, since initdb creates it


ALTER SCHEMA public OWNER TO ivan;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 220 (class 1259 OID 16585)
-- Name: emprunts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.emprunts (
    id integer NOT NULL,
    id_utilisateur integer,
    id_livre integer,
    date_emprunt date DEFAULT CURRENT_DATE,
    date_retour date,
    statut_emprunt character varying(20) DEFAULT 'en cours'::character varying
);


ALTER TABLE public.emprunts OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16584)
-- Name: emprunts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.emprunts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.emprunts_id_seq OWNER TO postgres;

--
-- TOC entry 4920 (class 0 OID 0)
-- Dependencies: 219
-- Name: emprunts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.emprunts_id_seq OWNED BY public.emprunts.id;


--
-- TOC entry 216 (class 1259 OID 16560)
-- Name: livres; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.livres (
    id integer NOT NULL,
    id_inter character varying(50),
    titre character varying(255) NOT NULL,
    auteur character varying(255),
    type character varying(50),
    image character varying(255),
    statut character varying(20) DEFAULT 'disponible'::character varying
);


ALTER TABLE public.livres OWNER TO postgres;

--
-- TOC entry 215 (class 1259 OID 16559)
-- Name: livres_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.livres_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.livres_id_seq OWNER TO postgres;

--
-- TOC entry 4923 (class 0 OID 0)
-- Dependencies: 215
-- Name: livres_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.livres_id_seq OWNED BY public.livres.id;


--
-- TOC entry 218 (class 1259 OID 16570)
-- Name: utilisateurs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.utilisateurs (
    id integer NOT NULL,
    matricule character varying(50) NOT NULL,
    nom_complet character varying(100),
    email character varying(100) NOT NULL,
    mot_de_passe character varying(255) NOT NULL,
    est_actif boolean DEFAULT true,
    statut character varying(20) DEFAULT 'etudiant'::character varying
);


ALTER TABLE public.utilisateurs OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 16569)
-- Name: utilisateurs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.utilisateurs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.utilisateurs_id_seq OWNER TO postgres;

--
-- TOC entry 4926 (class 0 OID 0)
-- Dependencies: 217
-- Name: utilisateurs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.utilisateurs_id_seq OWNED BY public.utilisateurs.id;


--
-- TOC entry 4750 (class 2604 OID 16588)
-- Name: emprunts id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emprunts ALTER COLUMN id SET DEFAULT nextval('public.emprunts_id_seq'::regclass);


--
-- TOC entry 4745 (class 2604 OID 16563)
-- Name: livres id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.livres ALTER COLUMN id SET DEFAULT nextval('public.livres_id_seq'::regclass);


--
-- TOC entry 4747 (class 2604 OID 16573)
-- Name: utilisateurs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.utilisateurs ALTER COLUMN id SET DEFAULT nextval('public.utilisateurs_id_seq'::regclass);


--
-- TOC entry 4913 (class 0 OID 16585)
-- Dependencies: 220
-- Data for Name: emprunts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.emprunts (id, id_utilisateur, id_livre, date_emprunt, date_retour, statut_emprunt) FROM stdin;
1	1	3	2026-05-13	2026-05-13	rendu
\.


--
-- TOC entry 4909 (class 0 OID 16560)
-- Dependencies: 216
-- Data for Name: livres; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.livres (id, id_inter, titre, auteur, type, image, statut) FROM stdin;
1	LIB-001	Python pour la Data Science	Eric Matthes	Informatique	https://images.unsplash.com/photo-1515879218367-8466d910aaa4	disponible
2	LIB-002	Astérix le Gaulois	René Goscinny	BD	https://images.unsplash.com/photo-1612036782180-6f0b6cd846fe	disponible
3	LIB-003	L'Étranger	Albert Camus	Roman	https://images.unsplash.com/photo-1544947950-fa07a98d237f	disponible
4	LIB-004	Les Fleurs du Mal	Charles Baudelaire	Poésie	https://images.unsplash.com/photo-1512820790803-83ca734da794	pas disponible
5	LIB-005	Le Code Civil Gabonais	Éditions Juridiques	Droit	https://images.unsplash.com/photo-1589829545856-d10d557cf95f	disponible
6	LIB-006	Intelligence Artificielle Moderne	Stuart Russell	Informatique	https://images.unsplash.com/photo-1677442136019-21780ecad995	disponible
7	LIB-007	Tintin au Congo	Hergé	BD	https://images.unsplash.com/photo-1629752187687-3d3c7ea3a21b	disponible
8	LIB-008	Demain l'Aube	Victor Hugo	Poésie	https://images.unsplash.com/photo-1474932430478-3a7fb01147cc	disponible
9	LIB-009	L'Enfant Noir	Camara Laye	Roman	https://images.unsplash.com/photo-1532012197267-da84d127e765	disponible
10	LIB-010	Sécurité des Réseaux	Andrew Tanenbaum	Informatique	https://images.unsplash.com/photo-1550751827-4bd374c3f58b	pas disponible
11	LIB-011	Le Petit Prince	Antoine de Saint-Exupéry	Roman	https://images.unsplash.com/photo-1541963463532-d68292c34b19	disponible
12	LIB-012	Naruto Tome 1	Masashi Kishimoto	BD	https://images.unsplash.com/photo-1578632292335-df3abbb0d586	disponible
13	LIB-013	Introduction au Droit Public	Jean-Paul Valette	Droit	https://images.unsplash.com/photo-1450101499163-c8848c66ca85	disponible
14	LIB-014	Nuxt.js pour les Pros	Alex Chopin	Informatique	https://images.unsplash.com/photo-1517694712202-14dd9538aa97	disponible
15	LIB-015	Cahier d'un retour au pays natal	Aimé Césaire	Poésie	https://images.unsplash.com/photo-1491841573634-28140fc7ced7	disponible
16	LIB-016	L'Article sur la Cybersécurité	Revue Tech	Article	https://images.unsplash.com/photo-1563986768609-322da13575f3	disponible
17	LIB-017	Lucky Luke : O.K. Corral	Morris	BD	https://images.unsplash.com/photo-1585675100414-add2e465a136	disponible
18	LIB-018	Madame Bovary	Gustave Flaubert	Roman	https://images.unsplash.com/photo-1543004218-ee141104638a	pas disponible
19	LIB-019	Guide de PostgreSQL 16	Postgres Team	Informatique	https://images.unsplash.com/photo-1544383835-bda2bc66a55d	disponible
20	LIB-020	Éthique et Numérique	Revue Scientifique	Article	https://images.unsplash.com/photo-1509228468518-180dd48637a1	disponible
\.


--
-- TOC entry 4911 (class 0 OID 16570)
-- Dependencies: 218
-- Data for Name: utilisateurs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.utilisateurs (id, matricule, nom_complet, email, mot_de_passe, est_actif, statut) FROM stdin;
1	ME1	MEBALE Jospin	jospin@gmail.com	mebjos1	t	etudiant
2	OB2	OBAME Jehiel	jehiel@gmail.com	obajeh2	t	etudiant
3	OB3	OBOUMA Ruth	ruth@gmail.com	oborut3	t	etudiant
4	AK4	AKIGUE Dylane	dylane@gmail.com	akidyl4	t	etudiant
5	EY5	EYANG Vanessa	vanessa@gmail.com	eyavan5	t	etudiant
6	NG6	NGUIMBI Carlain	carlain@gmail.com	ngucar6	t	etudiant
8	AB8	ABOUDOU Johnson	johnson@gmail.com	abojoh8	f	etudiant
7	LE7	LEBOUAMA Harland	harland@gmail.com	lebhar7	t	admin
\.


--
-- TOC entry 4928 (class 0 OID 0)
-- Dependencies: 219
-- Name: emprunts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.emprunts_id_seq', 1, true);


--
-- TOC entry 4929 (class 0 OID 0)
-- Dependencies: 215
-- Name: livres_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.livres_id_seq', 22, true);


--
-- TOC entry 4930 (class 0 OID 0)
-- Dependencies: 217
-- Name: utilisateurs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.utilisateurs_id_seq', 9, true);


--
-- TOC entry 4762 (class 2606 OID 16592)
-- Name: emprunts emprunts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emprunts
    ADD CONSTRAINT emprunts_pkey PRIMARY KEY (id);


--
-- TOC entry 4754 (class 2606 OID 16568)
-- Name: livres livres_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.livres
    ADD CONSTRAINT livres_pkey PRIMARY KEY (id);


--
-- TOC entry 4756 (class 2606 OID 16583)
-- Name: utilisateurs utilisateurs_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.utilisateurs
    ADD CONSTRAINT utilisateurs_email_key UNIQUE (email);


--
-- TOC entry 4758 (class 2606 OID 16581)
-- Name: utilisateurs utilisateurs_matricule_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.utilisateurs
    ADD CONSTRAINT utilisateurs_matricule_key UNIQUE (matricule);


--
-- TOC entry 4760 (class 2606 OID 16579)
-- Name: utilisateurs utilisateurs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.utilisateurs
    ADD CONSTRAINT utilisateurs_pkey PRIMARY KEY (id);


--
-- TOC entry 4763 (class 2606 OID 16598)
-- Name: emprunts emprunts_id_livre_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emprunts
    ADD CONSTRAINT emprunts_id_livre_fkey FOREIGN KEY (id_livre) REFERENCES public.livres(id);


--
-- TOC entry 4764 (class 2606 OID 16593)
-- Name: emprunts emprunts_id_utilisateur_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emprunts
    ADD CONSTRAINT emprunts_id_utilisateur_fkey FOREIGN KEY (id_utilisateur) REFERENCES public.utilisateurs(id);


--
-- TOC entry 4919 (class 0 OID 0)
-- Dependencies: 220
-- Name: TABLE emprunts; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.emprunts TO ivan;


--
-- TOC entry 4921 (class 0 OID 0)
-- Dependencies: 219
-- Name: SEQUENCE emprunts_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE public.emprunts_id_seq TO ivan;


--
-- TOC entry 4922 (class 0 OID 0)
-- Dependencies: 216
-- Name: TABLE livres; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.livres TO ivan;


--
-- TOC entry 4924 (class 0 OID 0)
-- Dependencies: 215
-- Name: SEQUENCE livres_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE public.livres_id_seq TO ivan;


--
-- TOC entry 4925 (class 0 OID 0)
-- Dependencies: 218
-- Name: TABLE utilisateurs; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.utilisateurs TO ivan;


--
-- TOC entry 4927 (class 0 OID 0)
-- Dependencies: 217
-- Name: SEQUENCE utilisateurs_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE public.utilisateurs_id_seq TO ivan;


-- Completed on 2026-05-13 15:38:47

--
-- PostgreSQL database dump complete
--

