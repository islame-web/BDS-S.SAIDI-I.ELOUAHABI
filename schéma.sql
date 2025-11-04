--
-- PostgreSQL database dump
--

-- Dumped from database version 9.3.5
-- Dumped by pg_dump version 9.3.5
-- Started on 2025-11-02 00:50:25

SET statement_timeout = 0;
SET lock_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SET check_function_bodies = false;
SET client_min_messages = warning;

--
-- TOC entry 193 (class 3079 OID 11750)
-- Name: plpgsql; Type: EXTENSION; Schema: -; Owner: 
--

CREATE EXTENSION IF NOT EXISTS plpgsql WITH SCHEMA pg_catalog;


--
-- TOC entry 3241 (class 0 OID 0)
-- Dependencies: 193
-- Name: EXTENSION plpgsql; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION plpgsql IS 'PL/pgSQL procedural language';


--
-- TOC entry 194 (class 3079 OID 24577)
-- Name: postgis; Type: EXTENSION; Schema: -; Owner: 
--

CREATE EXTENSION IF NOT EXISTS postgis WITH SCHEMA public;


--
-- TOC entry 3242 (class 0 OID 0)
-- Dependencies: 194
-- Name: EXTENSION postgis; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION postgis IS 'PostGIS geometry, geography, and raster spatial types and functions';


SET search_path = public, pg_catalog;

SET default_tablespace = '';

SET default_with_oids = false;

--
-- TOC entry 184 (class 1259 OID 25875)
-- Name: autoroutes; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE autoroutes (
    gid integer NOT NULL,
    osm_id character varying(12),
    code smallint,
    fclass character varying(28),
    name character varying(100),
    ref character varying(20),
    oneway character varying(1),
    maxspeed smallint,
    layer double precision,
    bridge character varying(1),
    tunnel character varying(1),
    geom geometry(MultiLineString,4326)
);


ALTER TABLE public.autoroutes OWNER TO postgres;

--
-- TOC entry 183 (class 1259 OID 25873)
-- Name: autoroutes_gid_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE autoroutes_gid_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.autoroutes_gid_seq OWNER TO postgres;

--
-- TOC entry 3243 (class 0 OID 0)
-- Dependencies: 183
-- Name: autoroutes_gid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE autoroutes_gid_seq OWNED BY autoroutes.gid;


--
-- TOC entry 192 (class 1259 OID 34819)
-- Name: etablissement; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE etablissement (
    gid integer NOT NULL,
    id numeric(10,0),
    etablissem character varying(254),
    region character varying(254),
    latitude numeric,
    longitude numeric,
    geom geometry(Point,4326)
);


ALTER TABLE public.etablissement OWNER TO postgres;

--
-- TOC entry 191 (class 1259 OID 34817)
-- Name: etablissement_gid_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE etablissement_gid_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.etablissement_gid_seq OWNER TO postgres;

--
-- TOC entry 3244 (class 0 OID 0)
-- Dependencies: 191
-- Name: etablissement_gid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE etablissement_gid_seq OWNED BY etablissement.gid;


--
-- TOC entry 190 (class 1259 OID 34713)
-- Name: regions; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE regions (
    gid integer NOT NULL,
    fid numeric,
    code_regio character varying(254),
    nom_region character varying(254),
    marocains numeric,
    etrangers numeric,
    populatio numeric,
    menages numeric,
    nom_arabe character varying(254),
    region character varying(254),
    sau character varying(254),
    surface_ir character varying(254),
    surface_go character varying(254),
    bovin character varying(254),
    ovin character varying(254),
    caprin character varying(254),
    geom geometry(MultiPolygon,4326)
);


ALTER TABLE public.regions OWNER TO postgres;

--
-- TOC entry 189 (class 1259 OID 34711)
-- Name: regions_gid_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE regions_gid_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.regions_gid_seq OWNER TO postgres;

--
-- TOC entry 3245 (class 0 OID 0)
-- Dependencies: 189
-- Name: regions_gid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE regions_gid_seq OWNED BY regions.gid;


--
-- TOC entry 188 (class 1259 OID 26250)
-- Name: rivers; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE rivers (
    gid integer NOT NULL,
    osm_id character varying(12),
    code smallint,
    fclass character varying(28),
    width integer,
    name character varying(100),
    geom geometry(MultiLineString,4326)
);


ALTER TABLE public.rivers OWNER TO postgres;

--
-- TOC entry 187 (class 1259 OID 26248)
-- Name: rivers_gid_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE rivers_gid_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rivers_gid_seq OWNER TO postgres;

--
-- TOC entry 3246 (class 0 OID 0)
-- Dependencies: 187
-- Name: rivers_gid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE rivers_gid_seq OWNED BY rivers.gid;


--
-- TOC entry 186 (class 1259 OID 26024)
-- Name: routes_maroc; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE routes_maroc (
    gid integer NOT NULL,
    osm_id character varying(12),
    code smallint,
    fclass character varying(28),
    name character varying(100),
    ref character varying(20),
    oneway character varying(1),
    maxspeed smallint,
    layer double precision,
    bridge character varying(1),
    tunnel character varying(1),
    geom geometry(MultiLineString,4326)
);


ALTER TABLE public.routes_maroc OWNER TO postgres;

--
-- TOC entry 185 (class 1259 OID 26022)
-- Name: routes_maroc_gid_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE routes_maroc_gid_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.routes_maroc_gid_seq OWNER TO postgres;

--
-- TOC entry 3247 (class 0 OID 0)
-- Dependencies: 185
-- Name: routes_maroc_gid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE routes_maroc_gid_seq OWNED BY routes_maroc.gid;


--
-- TOC entry 3095 (class 2604 OID 25878)
-- Name: gid; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY autoroutes ALTER COLUMN gid SET DEFAULT nextval('autoroutes_gid_seq'::regclass);


--
-- TOC entry 3099 (class 2604 OID 34822)
-- Name: gid; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY etablissement ALTER COLUMN gid SET DEFAULT nextval('etablissement_gid_seq'::regclass);


--
-- TOC entry 3098 (class 2604 OID 34716)
-- Name: gid; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY regions ALTER COLUMN gid SET DEFAULT nextval('regions_gid_seq'::regclass);


--
-- TOC entry 3097 (class 2604 OID 26253)
-- Name: gid; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY rivers ALTER COLUMN gid SET DEFAULT nextval('rivers_gid_seq'::regclass);


--
-- TOC entry 3096 (class 2604 OID 26027)
-- Name: gid; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY routes_maroc ALTER COLUMN gid SET DEFAULT nextval('routes_maroc_gid_seq'::regclass);


--
-- TOC entry 3102 (class 2606 OID 25880)
-- Name: autoroutes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace: 
--

ALTER TABLE ONLY autoroutes
    ADD CONSTRAINT autoroutes_pkey PRIMARY KEY (gid);


--
-- TOC entry 3118 (class 2606 OID 34827)
-- Name: etablissement_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace: 
--

ALTER TABLE ONLY etablissement
    ADD CONSTRAINT etablissement_pkey PRIMARY KEY (gid);


--
-- TOC entry 3115 (class 2606 OID 34721)
-- Name: regions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace: 
--

ALTER TABLE ONLY regions
    ADD CONSTRAINT regions_pkey PRIMARY KEY (gid);


--
-- TOC entry 3111 (class 2606 OID 26255)
-- Name: rivers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace: 
--

ALTER TABLE ONLY rivers
    ADD CONSTRAINT rivers_pkey PRIMARY KEY (gid);


--
-- TOC entry 3107 (class 2606 OID 26029)
-- Name: routes_maroc_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace: 
--

ALTER TABLE ONLY routes_maroc
    ADD CONSTRAINT routes_maroc_pkey PRIMARY KEY (gid);


--
-- TOC entry 3100 (class 1259 OID 34576)
-- Name: autoroutes_geom_idx; Type: INDEX; Schema: public; Owner: postgres; Tablespace: 
--

CREATE INDEX autoroutes_geom_idx ON autoroutes USING gist (geom);


--
-- TOC entry 3116 (class 1259 OID 40977)
-- Name: etablissement_geom_idx; Type: INDEX; Schema: public; Owner: postgres; Tablespace: 
--

CREATE INDEX etablissement_geom_idx ON etablissement USING gist (geom);


--
-- TOC entry 3103 (class 1259 OID 34833)
-- Name: idx_autoroutes_geom; Type: INDEX; Schema: public; Owner: postgres; Tablespace: 
--

CREATE INDEX idx_autoroutes_geom ON autoroutes USING gist (geom);


--
-- TOC entry 3119 (class 1259 OID 40976)
-- Name: idx_etablissement_geom; Type: INDEX; Schema: public; Owner: postgres; Tablespace: 
--

CREATE INDEX idx_etablissement_geom ON etablissement USING gist (geom);


--
-- TOC entry 3112 (class 1259 OID 34837)
-- Name: idx_regions_geom; Type: INDEX; Schema: public; Owner: postgres; Tablespace: 
--

CREATE INDEX idx_regions_geom ON regions USING gist (geom);


--
-- TOC entry 3108 (class 1259 OID 34834)
-- Name: idx_rivers_geom; Type: INDEX; Schema: public; Owner: postgres; Tablespace: 
--

CREATE INDEX idx_rivers_geom ON rivers USING gist (geom);


--
-- TOC entry 3104 (class 1259 OID 34835)
-- Name: idx_routes_maroc_geom; Type: INDEX; Schema: public; Owner: postgres; Tablespace: 
--

CREATE INDEX idx_routes_maroc_geom ON routes_maroc USING gist (geom);


--
-- TOC entry 3113 (class 1259 OID 34768)
-- Name: regions_geom_idx; Type: INDEX; Schema: public; Owner: postgres; Tablespace: 
--

CREATE INDEX regions_geom_idx ON regions USING gist (geom);


--
-- TOC entry 3109 (class 1259 OID 34182)
-- Name: rivers_geom_idx; Type: INDEX; Schema: public; Owner: postgres; Tablespace: 
--

CREATE INDEX rivers_geom_idx ON rivers USING gist (geom);


--
-- TOC entry 3105 (class 1259 OID 34075)
-- Name: routes_maroc_geom_idx; Type: INDEX; Schema: public; Owner: postgres; Tablespace: 
--

CREATE INDEX routes_maroc_geom_idx ON routes_maroc USING gist (geom);


--
-- TOC entry 3240 (class 0 OID 0)
-- Dependencies: 5
-- Name: public; Type: ACL; Schema: -; Owner: postgres
--

REVOKE ALL ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON SCHEMA public FROM postgres;
GRANT ALL ON SCHEMA public TO postgres;
GRANT ALL ON SCHEMA public TO PUBLIC;


-- Completed on 2025-11-02 00:50:26

--
-- PostgreSQL database dump complete
--

