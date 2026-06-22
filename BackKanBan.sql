--
-- PostgreSQL database dump
--

\restrict glgsFMTX1fV4IKBbKsj6PQYZRGr7J8CTS4yqvYsOX8KIpCRmIflleTe2c4aEgBy

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

-- Started on 2026-06-22 20:44:00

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

--
-- TOC entry 229 (class 1255 OID 24680)
-- Name: update_updated_at_column(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.update_updated_at_column() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW."UpdatedAt" = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$;


ALTER FUNCTION public.update_updated_at_column() OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 223 (class 1259 OID 24613)
-- Name: BoardTeamMembers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."BoardTeamMembers" (
    "BoardId" integer NOT NULL,
    "UserId" integer NOT NULL
);


ALTER TABLE public."BoardTeamMembers" OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 24595)
-- Name: Boards; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Boards" (
    "Id" integer NOT NULL,
    "Name" character varying(100) NOT NULL,
    "Description" character varying(500),
    "OwnerId" integer NOT NULL,
    "CreatedAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "UpdatedAt" timestamp without time zone
);


ALTER TABLE public."Boards" OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 24594)
-- Name: Boards_Id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."Boards_Id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Boards_Id_seq" OWNER TO postgres;

--
-- TOC entry 4979 (class 0 OID 0)
-- Dependencies: 221
-- Name: Boards_Id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."Boards_Id_seq" OWNED BY public."Boards"."Id";


--
-- TOC entry 225 (class 1259 OID 24631)
-- Name: Columns; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Columns" (
    "Id" integer NOT NULL,
    "Name" character varying(50) NOT NULL,
    "Position" integer DEFAULT 0 NOT NULL,
    "Color" character varying(20),
    "BoardId" integer NOT NULL
);


ALTER TABLE public."Columns" OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 24630)
-- Name: Columns_Id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."Columns_Id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Columns_Id_seq" OWNER TO postgres;

--
-- TOC entry 4980 (class 0 OID 0)
-- Dependencies: 224
-- Name: Columns_Id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."Columns_Id_seq" OWNED BY public."Columns"."Id";


--
-- TOC entry 227 (class 1259 OID 24648)
-- Name: TaskItems; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."TaskItems" (
    "Id" integer NOT NULL,
    "Title" character varying(200) NOT NULL,
    "Description" text,
    "Position" integer DEFAULT 0 NOT NULL,
    "Priority" integer,
    "DueDate" timestamp without time zone,
    "CreatedAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "UpdatedAt" timestamp without time zone,
    "ColumnId" integer NOT NULL,
    "AssigneeId" integer,
    CONSTRAINT "TaskItems_Priority_check" CHECK (("Priority" = ANY (ARRAY[1, 2, 3])))
);


ALTER TABLE public."TaskItems" OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 24647)
-- Name: TaskItems_Id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."TaskItems_Id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."TaskItems_Id_seq" OWNER TO postgres;

--
-- TOC entry 4981 (class 0 OID 0)
-- Dependencies: 226
-- Name: TaskItems_Id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."TaskItems_Id_seq" OWNED BY public."TaskItems"."Id";


--
-- TOC entry 220 (class 1259 OID 24578)
-- Name: Users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Users" (
    "Id" integer NOT NULL,
    "Name" character varying(100) NOT NULL,
    "Email" character varying(200) NOT NULL,
    "PasswordHash" text NOT NULL,
    "CreatedAt" timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."Users" OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 24577)
-- Name: Users_Id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."Users_Id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Users_Id_seq" OWNER TO postgres;

--
-- TOC entry 4982 (class 0 OID 0)
-- Dependencies: 219
-- Name: Users_Id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."Users_Id_seq" OWNED BY public."Users"."Id";


--
-- TOC entry 228 (class 1259 OID 24683)
-- Name: __EFMigrationsHistory; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."__EFMigrationsHistory" (
    "MigrationId" character varying(150) NOT NULL,
    "ProductVersion" character varying(32) NOT NULL
);


ALTER TABLE public."__EFMigrationsHistory" OWNER TO postgres;

--
-- TOC entry 4781 (class 2604 OID 24598)
-- Name: Boards Id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Boards" ALTER COLUMN "Id" SET DEFAULT nextval('public."Boards_Id_seq"'::regclass);


--
-- TOC entry 4783 (class 2604 OID 24634)
-- Name: Columns Id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Columns" ALTER COLUMN "Id" SET DEFAULT nextval('public."Columns_Id_seq"'::regclass);


--
-- TOC entry 4785 (class 2604 OID 24651)
-- Name: TaskItems Id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."TaskItems" ALTER COLUMN "Id" SET DEFAULT nextval('public."TaskItems_Id_seq"'::regclass);


--
-- TOC entry 4779 (class 2604 OID 24581)
-- Name: Users Id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Users" ALTER COLUMN "Id" SET DEFAULT nextval('public."Users_Id_seq"'::regclass);


--
-- TOC entry 4968 (class 0 OID 24613)
-- Dependencies: 223
-- Data for Name: BoardTeamMembers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."BoardTeamMembers" ("BoardId", "UserId") FROM stdin;
1	1
1	2
\.


--
-- TOC entry 4967 (class 0 OID 24595)
-- Dependencies: 222
-- Data for Name: Boards; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Boards" ("Id", "Name", "Description", "OwnerId", "CreatedAt", "UpdatedAt") FROM stdin;
1	Test Board	Тестовая канбан-доска	1	2026-06-06 15:04:29.255865	\N
6	test	\N	5	2026-06-07 16:53:16.118	\N
10	test	\N	6	2026-06-22 02:15:09.141965	\N
11	test2	\N	5	2026-06-22 02:15:22.681341	\N
\.


--
-- TOC entry 4970 (class 0 OID 24631)
-- Dependencies: 225
-- Data for Name: Columns; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Columns" ("Id", "Name", "Position", "Color", "BoardId") FROM stdin;
1	To Do	0	\N	1
2	In Progress	1	\N	1
3	Done	2	\N	1
16	To Do	0	\N	6
17	In Progress	1	\N	6
18	Done	2	\N	6
28	To Do	0	\N	10
29	In Progress	1	\N	10
30	Done	2	\N	10
31	To Do	0	\N	11
32	In Progress	1	\N	11
33	Done	2	\N	11
\.


--
-- TOC entry 4972 (class 0 OID 24648)
-- Dependencies: 227
-- Data for Name: TaskItems; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."TaskItems" ("Id", "Title", "Description", "Position", "Priority", "DueDate", "CreatedAt", "UpdatedAt", "ColumnId", "AssigneeId") FROM stdin;
1	Первая задача	Тестовое описание	0	3	2025-01-15 00:00:00	2026-06-06 15:04:29.255865	\N	1	1
2	Вторая задача	Еще тест	1	2	2025-01-20 00:00:00	2026-06-06 15:04:29.255865	\N	1	2
8	test	\N	0	3	\N	2026-06-07 16:53:38.708385	2026-06-22 02:13:40.284079	16	\N
9	test	test	0	2	\N	2026-06-10 04:48:23.385103	2026-06-22 02:13:40.887077	17	\N
10	test	test	1	3	2026-06-25 03:00:00	2026-06-10 04:48:59.161806	2026-06-22 02:13:44.001705	17	\N
\.


--
-- TOC entry 4965 (class 0 OID 24578)
-- Dependencies: 220
-- Data for Name: Users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Users" ("Id", "Name", "Email", "PasswordHash", "CreatedAt") FROM stdin;
1	Admin User	admin@example.com	$2a$11$8k9XsnN5ZqV9XsnN5ZqV9uYVqV9XsnN5ZqV9XsnN5ZqV9XsnN5ZqV9	2026-06-06 15:04:29.255865
2	Team Member	member@example.com	$2a$11$8k9XsnN5ZqV9XsnN5ZqV9uYVqV9XsnN5ZqV9XsnN5ZqV9XsnN5ZqV9	2026-06-06 15:04:29.255865
3	string	string	$2a$11$n4TFHWMRKs251QIoIVHhU.ZfX4WUKFRDPNCQcb48ixNd5yu7PdbQa	2026-06-06 16:38:49.068102
4	gg	gg	$2a$11$1q9TKxr/WbPs/EpOxcRLFOA.a.oYTiHX9nwV2iXGRALu5mJEWN8EG	2026-06-06 16:47:16.031789
5	gg	adad@gmail.com	$2a$11$LPgyZvV2ojoQR56uTuPqF.S2shh3Q/yQe8QUF7jHLhtf2H0VWt31y	2026-06-06 18:43:54.393945
6	test	test@test.com	$2a$11$NNcLJhjonqnufjfhGb9hs.T/VjaGCC26KDOADVaJ86F4ZCYvKc7.G	2026-06-22 02:14:59.23654
\.


--
-- TOC entry 4973 (class 0 OID 24683)
-- Dependencies: 228
-- Data for Name: __EFMigrationsHistory; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."__EFMigrationsHistory" ("MigrationId", "ProductVersion") FROM stdin;
\.


--
-- TOC entry 4983 (class 0 OID 0)
-- Dependencies: 221
-- Name: Boards_Id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Boards_Id_seq"', 11, true);


--
-- TOC entry 4984 (class 0 OID 0)
-- Dependencies: 224
-- Name: Columns_Id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Columns_Id_seq"', 33, true);


--
-- TOC entry 4985 (class 0 OID 0)
-- Dependencies: 226
-- Name: TaskItems_Id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."TaskItems_Id_seq"', 13, true);


--
-- TOC entry 4986 (class 0 OID 0)
-- Dependencies: 219
-- Name: Users_Id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Users_Id_seq"', 6, true);


--
-- TOC entry 4798 (class 2606 OID 24619)
-- Name: BoardTeamMembers BoardTeamMembers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."BoardTeamMembers"
    ADD CONSTRAINT "BoardTeamMembers_pkey" PRIMARY KEY ("BoardId", "UserId");


--
-- TOC entry 4795 (class 2606 OID 24607)
-- Name: Boards Boards_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Boards"
    ADD CONSTRAINT "Boards_pkey" PRIMARY KEY ("Id");


--
-- TOC entry 4800 (class 2606 OID 24641)
-- Name: Columns Columns_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Columns"
    ADD CONSTRAINT "Columns_pkey" PRIMARY KEY ("Id");


--
-- TOC entry 4808 (class 2606 OID 24689)
-- Name: __EFMigrationsHistory PK___EFMigrationsHistory; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."__EFMigrationsHistory"
    ADD CONSTRAINT "PK___EFMigrationsHistory" PRIMARY KEY ("MigrationId");


--
-- TOC entry 4806 (class 2606 OID 24663)
-- Name: TaskItems TaskItems_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."TaskItems"
    ADD CONSTRAINT "TaskItems_pkey" PRIMARY KEY ("Id");


--
-- TOC entry 4791 (class 2606 OID 24593)
-- Name: Users Users_Email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Users"
    ADD CONSTRAINT "Users_Email_key" UNIQUE ("Email");


--
-- TOC entry 4793 (class 2606 OID 24591)
-- Name: Users Users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Users"
    ADD CONSTRAINT "Users_pkey" PRIMARY KEY ("Id");


--
-- TOC entry 4796 (class 1259 OID 24675)
-- Name: IX_Boards_OwnerId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_Boards_OwnerId" ON public."Boards" USING btree ("OwnerId");


--
-- TOC entry 4801 (class 1259 OID 24676)
-- Name: IX_Columns_BoardId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_Columns_BoardId" ON public."Columns" USING btree ("BoardId");


--
-- TOC entry 4802 (class 1259 OID 24678)
-- Name: IX_TaskItems_AssigneeId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_TaskItems_AssigneeId" ON public."TaskItems" USING btree ("AssigneeId");


--
-- TOC entry 4803 (class 1259 OID 24677)
-- Name: IX_TaskItems_ColumnId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_TaskItems_ColumnId" ON public."TaskItems" USING btree ("ColumnId");


--
-- TOC entry 4804 (class 1259 OID 24679)
-- Name: IX_TaskItems_ColumnId_Position; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_TaskItems_ColumnId_Position" ON public."TaskItems" USING btree ("ColumnId", "Position");


--
-- TOC entry 4789 (class 1259 OID 24674)
-- Name: IX_Users_Email; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_Users_Email" ON public."Users" USING btree ("Email");


--
-- TOC entry 4815 (class 2620 OID 24681)
-- Name: Boards update_boards_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER update_boards_updated_at BEFORE UPDATE ON public."Boards" FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- TOC entry 4816 (class 2620 OID 24682)
-- Name: TaskItems update_taskitems_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER update_taskitems_updated_at BEFORE UPDATE ON public."TaskItems" FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- TOC entry 4810 (class 2606 OID 24620)
-- Name: BoardTeamMembers FK_BoardTeamMembers_Board; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."BoardTeamMembers"
    ADD CONSTRAINT "FK_BoardTeamMembers_Board" FOREIGN KEY ("BoardId") REFERENCES public."Boards"("Id") ON DELETE CASCADE;


--
-- TOC entry 4811 (class 2606 OID 24625)
-- Name: BoardTeamMembers FK_BoardTeamMembers_User; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."BoardTeamMembers"
    ADD CONSTRAINT "FK_BoardTeamMembers_User" FOREIGN KEY ("UserId") REFERENCES public."Users"("Id") ON DELETE CASCADE;


--
-- TOC entry 4809 (class 2606 OID 24608)
-- Name: Boards FK_Boards_Owner; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Boards"
    ADD CONSTRAINT "FK_Boards_Owner" FOREIGN KEY ("OwnerId") REFERENCES public."Users"("Id") ON DELETE CASCADE;


--
-- TOC entry 4812 (class 2606 OID 24642)
-- Name: Columns FK_Columns_Board; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Columns"
    ADD CONSTRAINT "FK_Columns_Board" FOREIGN KEY ("BoardId") REFERENCES public."Boards"("Id") ON DELETE CASCADE;


--
-- TOC entry 4813 (class 2606 OID 24669)
-- Name: TaskItems FK_TaskItems_Assignee; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."TaskItems"
    ADD CONSTRAINT "FK_TaskItems_Assignee" FOREIGN KEY ("AssigneeId") REFERENCES public."Users"("Id") ON DELETE SET NULL;


--
-- TOC entry 4814 (class 2606 OID 24664)
-- Name: TaskItems FK_TaskItems_Column; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."TaskItems"
    ADD CONSTRAINT "FK_TaskItems_Column" FOREIGN KEY ("ColumnId") REFERENCES public."Columns"("Id") ON DELETE CASCADE;


-- Completed on 2026-06-22 20:44:01

--
-- PostgreSQL database dump complete
--

\unrestrict glgsFMTX1fV4IKBbKsj6PQYZRGr7J8CTS4yqvYsOX8KIpCRmIflleTe2c4aEgBy

