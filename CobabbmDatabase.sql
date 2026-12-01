--
-- PostgreSQL database dump
--

\restrict Kre7rlIri7U5sbJQ3WZGDjispnwcueFbpgXK7Fxbq79TAdzI4JLUmpTzbdq5Dbv

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

-- Started on 2026-12-01 12:03:31

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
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
-- TOC entry 224 (class 1259 OID 24810)
-- Name: bahan_bakar; Type: TABLE; Schema: public; Owner: Matthew2
--

CREATE TABLE public.bahan_bakar (
    id integer NOT NULL,
    jenis_bahan_bakar character varying(20) NOT NULL,
    nama_bahan_bakar character varying(80) NOT NULL,
    harga_per_liter double precision NOT NULL
);


ALTER TABLE public.bahan_bakar OWNER TO "Matthew2";

--
-- TOC entry 223 (class 1259 OID 24809)
-- Name: bahan_bakar_id_seq; Type: SEQUENCE; Schema: public; Owner: Matthew2
--

CREATE SEQUENCE public.bahan_bakar_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.bahan_bakar_id_seq OWNER TO "Matthew2";

--
-- TOC entry 5072 (class 0 OID 0)
-- Dependencies: 223
-- Name: bahan_bakar_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: Matthew2
--

ALTER SEQUENCE public.bahan_bakar_id_seq OWNED BY public.bahan_bakar.id;


--
-- TOC entry 225 (class 1259 OID 24822)
-- Name: bensin; Type: TABLE; Schema: public; Owner: Matthew2
--

CREATE TABLE public.bensin (
    bbm_id integer NOT NULL,
    ron integer NOT NULL
);


ALTER TABLE public.bensin OWNER TO "Matthew2";

--
-- TOC entry 222 (class 1259 OID 24799)
-- Name: buyer; Type: TABLE; Schema: public; Owner: Matthew2
--

CREATE TABLE public.buyer (
    id integer NOT NULL,
    no_polisi character varying(30) NOT NULL,
    no_hp character varying(30)
);


ALTER TABLE public.buyer OWNER TO "Matthew2";

--
-- TOC entry 221 (class 1259 OID 24798)
-- Name: buyer_id_seq; Type: SEQUENCE; Schema: public; Owner: Matthew2
--

CREATE SEQUENCE public.buyer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.buyer_id_seq OWNER TO "Matthew2";

--
-- TOC entry 5073 (class 0 OID 0)
-- Dependencies: 221
-- Name: buyer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: Matthew2
--

ALTER SEQUENCE public.buyer_id_seq OWNED BY public.buyer.id;


--
-- TOC entry 226 (class 1259 OID 24834)
-- Name: diesel; Type: TABLE; Schema: public; Owner: Matthew2
--

CREATE TABLE public.diesel (
    bbm_id integer NOT NULL,
    cetane integer NOT NULL
);


ALTER TABLE public.diesel OWNER TO "Matthew2";

--
-- TOC entry 228 (class 1259 OID 24847)
-- Name: penjualan; Type: TABLE; Schema: public; Owner: Matthew2
--

CREATE TABLE public.penjualan (
    id integer NOT NULL,
    no_struk character varying(50) NOT NULL,
    tanggal_waktu character varying(40) NOT NULL,
    metode_pembayaran character varying(40) NOT NULL,
    kasir_id integer NOT NULL,
    pelanggan_id integer NOT NULL,
    bbm_id integer NOT NULL,
    volume double precision NOT NULL
);


ALTER TABLE public.penjualan OWNER TO "Matthew2";

--
-- TOC entry 227 (class 1259 OID 24846)
-- Name: penjualan_id_seq; Type: SEQUENCE; Schema: public; Owner: Matthew2
--

CREATE SEQUENCE public.penjualan_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.penjualan_id_seq OWNER TO "Matthew2";

--
-- TOC entry 5074 (class 0 OID 0)
-- Dependencies: 227
-- Name: penjualan_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: Matthew2
--

ALTER SEQUENCE public.penjualan_id_seq OWNED BY public.penjualan.id;


--
-- TOC entry 220 (class 1259 OID 24784)
-- Name: seller; Type: TABLE; Schema: public; Owner: Matthew2
--

CREATE TABLE public.seller (
    id integer NOT NULL,
    kode_kasir character varying(30) NOT NULL,
    username character varying(60) NOT NULL,
    password character varying(100) NOT NULL
);


ALTER TABLE public.seller OWNER TO "Matthew2";

--
-- TOC entry 219 (class 1259 OID 24783)
-- Name: seller_id_seq; Type: SEQUENCE; Schema: public; Owner: Matthew2
--

CREATE SEQUENCE public.seller_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.seller_id_seq OWNER TO "Matthew2";

--
-- TOC entry 5075 (class 0 OID 0)
-- Dependencies: 219
-- Name: seller_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: Matthew2
--

ALTER SEQUENCE public.seller_id_seq OWNED BY public.seller.id;


--
-- TOC entry 4881 (class 2604 OID 24813)
-- Name: bahan_bakar id; Type: DEFAULT; Schema: public; Owner: Matthew2
--

ALTER TABLE ONLY public.bahan_bakar ALTER COLUMN id SET DEFAULT nextval('public.bahan_bakar_id_seq'::regclass);


--
-- TOC entry 4880 (class 2604 OID 24802)
-- Name: buyer id; Type: DEFAULT; Schema: public; Owner: Matthew2
--

ALTER TABLE ONLY public.buyer ALTER COLUMN id SET DEFAULT nextval('public.buyer_id_seq'::regclass);


--
-- TOC entry 4882 (class 2604 OID 24850)
-- Name: penjualan id; Type: DEFAULT; Schema: public; Owner: Matthew2
--

ALTER TABLE ONLY public.penjualan ALTER COLUMN id SET DEFAULT nextval('public.penjualan_id_seq'::regclass);


--
-- TOC entry 4879 (class 2604 OID 24787)
-- Name: seller id; Type: DEFAULT; Schema: public; Owner: Matthew2
--

ALTER TABLE ONLY public.seller ALTER COLUMN id SET DEFAULT nextval('public.seller_id_seq'::regclass);


--
-- TOC entry 5062 (class 0 OID 24810)
-- Dependencies: 224
-- Data for Name: bahan_bakar; Type: TABLE DATA; Schema: public; Owner: Matthew2
--

COPY public.bahan_bakar (id, jenis_bahan_bakar, nama_bahan_bakar, harga_per_liter) FROM stdin;
1	Bensin	Pertalite	10000
2	Bensin	Pertamax	19000
3	Bensin	Pertamax Turbo	25000
4	Diesel	Solar	10000
\.


--
-- TOC entry 5063 (class 0 OID 24822)
-- Dependencies: 225
-- Data for Name: bensin; Type: TABLE DATA; Schema: public; Owner: Matthew2
--

COPY public.bensin (bbm_id, ron) FROM stdin;
1	90
2	92
3	100
\.


--
-- TOC entry 5060 (class 0 OID 24799)
-- Dependencies: 222
-- Data for Name: buyer; Type: TABLE DATA; Schema: public; Owner: Matthew2
--

COPY public.buyer (id, no_polisi, no_hp) FROM stdin;
1	B 1234 XYZ	08123456789
3	B 2342 BCB	08212323312
4	B 1234 AHS	08212638917
2	B 2342 BBC	08212323313
\.


--
-- TOC entry 5064 (class 0 OID 24834)
-- Dependencies: 226
-- Data for Name: diesel; Type: TABLE DATA; Schema: public; Owner: Matthew2
--

COPY public.diesel (bbm_id, cetane) FROM stdin;
4	48
\.


--
-- TOC entry 5066 (class 0 OID 24847)
-- Dependencies: 228
-- Data for Name: penjualan; Type: TABLE DATA; Schema: public; Owner: Matthew2
--

COPY public.penjualan (id, no_struk, tanggal_waktu, metode_pembayaran, kasir_id, pelanggan_id, bbm_id, volume) FROM stdin;
10	STH2026120111344803	01-12-2026 11:34:51	E-Wallet	2	1	2	10
\.


--
-- TOC entry 5058 (class 0 OID 24784)
-- Dependencies: 220
-- Data for Name: seller; Type: TABLE DATA; Schema: public; Owner: Matthew2
--

COPY public.seller (id, kode_kasir, username, password) FROM stdin;
2	K02	matt	$2a$12$iwN3boIx4grfJOwxbPpDlOR9QLRYZod1FG/X/W3V5wIn8KPLYeMpC
1	K01	Slop	$2a$12$CrE9kax2X901M0ieWrUQLuhG.HtzuEIO9hOti2SqD8Guk.TloUl16
3	K03	Matthew	$2a$12$xq5O.mwxMMz9fKNW8B/hcuUgd8Q/duLpaQLK5jIVmk33wwGa.zwEO
\.


--
-- TOC entry 5076 (class 0 OID 0)
-- Dependencies: 223
-- Name: bahan_bakar_id_seq; Type: SEQUENCE SET; Schema: public; Owner: Matthew2
--

SELECT pg_catalog.setval('public.bahan_bakar_id_seq', 5, true);


--
-- TOC entry 5077 (class 0 OID 0)
-- Dependencies: 221
-- Name: buyer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: Matthew2
--

SELECT pg_catalog.setval('public.buyer_id_seq', 4, true);


--
-- TOC entry 5078 (class 0 OID 0)
-- Dependencies: 227
-- Name: penjualan_id_seq; Type: SEQUENCE SET; Schema: public; Owner: Matthew2
--

SELECT pg_catalog.setval('public.penjualan_id_seq', 10, true);


--
-- TOC entry 5079 (class 0 OID 0)
-- Dependencies: 219
-- Name: seller_id_seq; Type: SEQUENCE SET; Schema: public; Owner: Matthew2
--

SELECT pg_catalog.setval('public.seller_id_seq', 4, true);


--
-- TOC entry 4894 (class 2606 OID 24821)
-- Name: bahan_bakar bahan_bakar_nama_bahan_bakar_key; Type: CONSTRAINT; Schema: public; Owner: Matthew2
--

ALTER TABLE ONLY public.bahan_bakar
    ADD CONSTRAINT bahan_bakar_nama_bahan_bakar_key UNIQUE (nama_bahan_bakar);


--
-- TOC entry 4896 (class 2606 OID 24819)
-- Name: bahan_bakar bahan_bakar_pkey; Type: CONSTRAINT; Schema: public; Owner: Matthew2
--

ALTER TABLE ONLY public.bahan_bakar
    ADD CONSTRAINT bahan_bakar_pkey PRIMARY KEY (id);


--
-- TOC entry 4898 (class 2606 OID 24828)
-- Name: bensin bensin_pkey; Type: CONSTRAINT; Schema: public; Owner: Matthew2
--

ALTER TABLE ONLY public.bensin
    ADD CONSTRAINT bensin_pkey PRIMARY KEY (bbm_id);


--
-- TOC entry 4890 (class 2606 OID 24808)
-- Name: buyer buyer_no_polisi_key; Type: CONSTRAINT; Schema: public; Owner: Matthew2
--

ALTER TABLE ONLY public.buyer
    ADD CONSTRAINT buyer_no_polisi_key UNIQUE (no_polisi);


--
-- TOC entry 4892 (class 2606 OID 24806)
-- Name: buyer buyer_pkey; Type: CONSTRAINT; Schema: public; Owner: Matthew2
--

ALTER TABLE ONLY public.buyer
    ADD CONSTRAINT buyer_pkey PRIMARY KEY (id);


--
-- TOC entry 4900 (class 2606 OID 24840)
-- Name: diesel diesel_pkey; Type: CONSTRAINT; Schema: public; Owner: Matthew2
--

ALTER TABLE ONLY public.diesel
    ADD CONSTRAINT diesel_pkey PRIMARY KEY (bbm_id);


--
-- TOC entry 4902 (class 2606 OID 24862)
-- Name: penjualan penjualan_no_struk_key; Type: CONSTRAINT; Schema: public; Owner: Matthew2
--

ALTER TABLE ONLY public.penjualan
    ADD CONSTRAINT penjualan_no_struk_key UNIQUE (no_struk);


--
-- TOC entry 4904 (class 2606 OID 24860)
-- Name: penjualan penjualan_pkey; Type: CONSTRAINT; Schema: public; Owner: Matthew2
--

ALTER TABLE ONLY public.penjualan
    ADD CONSTRAINT penjualan_pkey PRIMARY KEY (id);


--
-- TOC entry 4884 (class 2606 OID 24795)
-- Name: seller seller_kode_kasir_key; Type: CONSTRAINT; Schema: public; Owner: Matthew2
--

ALTER TABLE ONLY public.seller
    ADD CONSTRAINT seller_kode_kasir_key UNIQUE (kode_kasir);


--
-- TOC entry 4886 (class 2606 OID 24793)
-- Name: seller seller_pkey; Type: CONSTRAINT; Schema: public; Owner: Matthew2
--

ALTER TABLE ONLY public.seller
    ADD CONSTRAINT seller_pkey PRIMARY KEY (id);


--
-- TOC entry 4888 (class 2606 OID 24797)
-- Name: seller seller_username_key; Type: CONSTRAINT; Schema: public; Owner: Matthew2
--

ALTER TABLE ONLY public.seller
    ADD CONSTRAINT seller_username_key UNIQUE (username);


--
-- TOC entry 4905 (class 2606 OID 24829)
-- Name: bensin bensin_bbm_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: Matthew2
--

ALTER TABLE ONLY public.bensin
    ADD CONSTRAINT bensin_bbm_id_fkey FOREIGN KEY (bbm_id) REFERENCES public.bahan_bakar(id) ON DELETE CASCADE;


--
-- TOC entry 4906 (class 2606 OID 24841)
-- Name: diesel diesel_bbm_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: Matthew2
--

ALTER TABLE ONLY public.diesel
    ADD CONSTRAINT diesel_bbm_id_fkey FOREIGN KEY (bbm_id) REFERENCES public.bahan_bakar(id) ON DELETE CASCADE;


--
-- TOC entry 4907 (class 2606 OID 24873)
-- Name: penjualan penjualan_bbm_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: Matthew2
--

ALTER TABLE ONLY public.penjualan
    ADD CONSTRAINT penjualan_bbm_id_fkey FOREIGN KEY (bbm_id) REFERENCES public.bahan_bakar(id);


--
-- TOC entry 4908 (class 2606 OID 24863)
-- Name: penjualan penjualan_kasir_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: Matthew2
--

ALTER TABLE ONLY public.penjualan
    ADD CONSTRAINT penjualan_kasir_id_fkey FOREIGN KEY (kasir_id) REFERENCES public.seller(id);


--
-- TOC entry 4909 (class 2606 OID 24868)
-- Name: penjualan penjualan_pelanggan_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: Matthew2
--

ALTER TABLE ONLY public.penjualan
    ADD CONSTRAINT penjualan_pelanggan_id_fkey FOREIGN KEY (pelanggan_id) REFERENCES public.buyer(id);


-- Completed on 2026-12-01 12:03:31

--
-- PostgreSQL database dump complete
--

\unrestrict Kre7rlIri7U5sbJQ3WZGDjispnwcueFbpgXK7Fxbq79TAdzI4JLUmpTzbdq5Dbv

