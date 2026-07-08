--
-- PostgreSQL database cluster dump
--

-- Started on 2026-07-08 13:50:53

\restrict sItxiw6WktQ5o8RIulwjbkNlLbWmZBWx99a3DYd9Q8dQ0gIa4cLFX0oqO7NfYLS

SET default_transaction_read_only = off;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

--
-- Roles
--

CREATE ROLE postgres;
ALTER ROLE postgres WITH SUPERUSER INHERIT CREATEROLE CREATEDB LOGIN REPLICATION BYPASSRLS;

--
-- User Configurations
--








\unrestrict sItxiw6WktQ5o8RIulwjbkNlLbWmZBWx99a3DYd9Q8dQ0gIa4cLFX0oqO7NfYLS

--
-- Databases
--

--
-- Database "template1" dump
--

\connect template1

--
-- PostgreSQL database dump
--

\restrict 3j6ILDBDH5HcM4AVP8hiufZ7Te0sX2CrEiqS6CSxxfnq8ZMpVPFjM1ztYVQvWvO

-- Dumped from database version 15.16
-- Dumped by pg_dump version 15.16

-- Started on 2026-07-08 13:50:54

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

-- Completed on 2026-07-08 13:50:55

--
-- PostgreSQL database dump complete
--

\unrestrict 3j6ILDBDH5HcM4AVP8hiufZ7Te0sX2CrEiqS6CSxxfnq8ZMpVPFjM1ztYVQvWvO

--
-- Database "visa86" dump
--

--
-- PostgreSQL database dump
--

\restrict HXJdsEsNL42nfGkafzMm6a2Lz2tN5xy3OjY1hTU5RQcG2n8ppIcuDmEZrpWofup

-- Dumped from database version 15.16
-- Dumped by pg_dump version 15.16

-- Started on 2026-07-08 13:50:56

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
-- TOC entry 3466 (class 1262 OID 16821)
-- Name: visa86; Type: DATABASE; Schema: -; Owner: postgres
--

CREATE DATABASE visa86 WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'English_Indonesia.1252';


ALTER DATABASE visa86 OWNER TO postgres;

\unrestrict HXJdsEsNL42nfGkafzMm6a2Lz2tN5xy3OjY1hTU5RQcG2n8ppIcuDmEZrpWofup
\connect visa86
\restrict HXJdsEsNL42nfGkafzMm6a2Lz2tN5xy3OjY1hTU5RQcG2n8ppIcuDmEZrpWofup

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
-- TOC entry 3 (class 3079 OID 16921)
-- Name: pgcrypto; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA public;


--
-- TOC entry 3467 (class 0 OID 0)
-- Dependencies: 3
-- Name: EXTENSION pgcrypto; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pgcrypto IS 'cryptographic functions';


--
-- TOC entry 2 (class 3079 OID 16846)
-- Name: uuid-ossp; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS "uuid-ossp" WITH SCHEMA public;


--
-- TOC entry 3468 (class 0 OID 0)
-- Dependencies: 2
-- Name: EXTENSION "uuid-ossp"; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION "uuid-ossp" IS 'generate universally unique identifiers (UUIDs)';


--
-- TOC entry 294 (class 1255 OID 25489)
-- Name: fn_login(character varying, character varying); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_login(v_username character varying, v_password character varying) RETURNS TABLE(is_ok character varying, karyawan_id character varying, username character varying, nama character varying, menus character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        (COUNT(k.karyawan_id) > 0)::varchar as is_ok, 
        MAX(k.karyawan_id)::varchar as karyawan_id, 
        MAX(k.username)::varchar as username,      -- CASTED: text -> varchar
        MAX(k.nama)::varchar as nama,
		sp_get_menu3(MAX(k.karyawan_id))::varchar as menus
    FROM karyawan k
    WHERE k.username = v_username 
      AND pgp_sym_decrypt(decode(k.pwd, 'base64'), k.karyawan_idx::varchar) = v_password;
END;
$$;


ALTER FUNCTION public.fn_login(v_username character varying, v_password character varying) OWNER TO postgres;

--
-- TOC entry 280 (class 1255 OID 16919)
-- Name: get_menus(integer); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.get_menus(v_karyawan_id integer) RETURNS text
    LANGUAGE plpgsql
    AS $$
   
 declare 
	menus text default '';
	rec_menu1 record;
	rec_menu2 record;
	 
	cur_menu1 cursor(v_karyawan_id integer) 
	for select * from v_menus where karyawan_id=2 and parent='0' order by urutan;
     begin
     	open cur_menu1(v_karyawan_id);
     	loop
     		fetch cur_menu1 into rec_menu1;
     		exit when not found;
     	
     		
     		if rec_menu1.num_child='0' then
     			menus := menus || '<li class="nav-item">';
     			menus := menus || '<a href="#" class="nav-link">'|| rec_menu1.menuname || '</a>';
     			menus := menus || '</li>';
     		else
     			menus := menus || '<li class="nav-item dropdown">';
					menus := menus || '<a id="menu_' || rec_menu1.menu_id || '" href="#" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false" class="nav-link dropdown-toggle">'|| rec_menu1.menuname || '</a>';
					menus := menus || '<ul aria-labelledby="menu_' || rec_menu1.menu_id || '" class="dropdown-menu border-0 shadow">';
	/*				
					cur_menu2 cursor(v_karyawan_id integer) 
						 for select * from v_menus where karyawan_id=2 and parent='0' order by urutan;
					     begin
					     	open cur_menu2(v_karyawan_id);
					     	loop
					     		fetch cur_menu2 into rec_menu2;
					     		exit when not found;
					     	
					     	end loop;
     						close cur_menu2;*/
						--menus := menus || '<li class="dropdown-submenu dropdown-hover">';
						--menus := menus || '</li>';
					menus := menus || '</ul>';
				menus := menus || '</li>';
     		end if;
            
          	
     	end loop;
     	close cur_menu1;
     	
     	return menus;
     end;
     $$;


ALTER FUNCTION public.get_menus(v_karyawan_id integer) OWNER TO postgres;

--
-- TOC entry 295 (class 1255 OID 25490)
-- Name: sp_get_access_menu(integer, integer, character varying, character varying, character varying, character varying, character varying); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.sp_get_access_menu(IN v_karyawan_id integer, IN v_menu_id integer, INOUT r_menufile character varying DEFAULT NULL::character varying, INOUT r_xselect character varying DEFAULT NULL::character varying, INOUT r_xupdate character varying DEFAULT NULL::character varying, INOUT r_xdelete character varying DEFAULT NULL::character varying, INOUT r_menu_path character varying DEFAULT NULL::character varying)
    LANGUAGE plpgsql
    AS $$
--declare cek_status_id int;
--declare cek_departement_id_tujuan int;
begin
	select --a.karyawan_id, 
		coalesce(max(c.menufile),'') menufile,
		case when coalesce(max(xselect),0)=1 then '0' else '1' end xselect, 
		case when coalesce(max(xupdate ),0)=1 then '0' else '1' end xupdate , 
		case when coalesce(max(xdelete),0)=1 then '0' else '1' end xdelete,
		--b.xselect, b.xupdate, b.xdelete,
		--c.menu_id, c3.menuname menuname_3, c2.menuname menuname_2, c.menuname menuname_1,
		case
			when coalesce(c.menuname,'')='' then ''
			when coalesce(c2.menuname,'')='' then coalesce(c.menuname,'')
			when coalesce(c3.menuname,'')='' then 
			concat(coalesce(c2.menuname,''), ' > ', coalesce(c.menuname,''))
		else
			concat(coalesce(c3.menuname,'') , ' > ' , coalesce(c2.menuname,''), ' > ', coalesce(c.menuname,''))
		end menu_path 
	into r_menufile, r_xselect, r_xupdate, r_xdelete, r_menu_path
	from rls_karyawan_groups a
	inner join rls_roles b on (a.group_id=b.group_id)
	inner join rls_menus c on (b.menu_id=c.menu_id)
	left join rls_menus c2 on (c.parent=c2.menu_id)
	left join rls_menus c3 on (c2.parent=c3.menu_id)
	where a.karyawan_id = v_karyawan_id
	and c.menu_id = v_menu_id
	group by c.menu_id, c3.menuname, c2.menuname;
	/*
	select 
		count(karyawan_id) is_ok, 
		coalesce (max(karyawan_id),0) karyawan_id, 
		coalesce (max(username),'') username, 
		coalesce(max(nama),'') nama, 
		coalesce (max(cast(karyawan_idx as varchar(100))),'') karyawan_idx
		into r_is_ok, r_karyawan_id, r_username, r_nama, r_karyawan_idx
	from karyawan
	where username = v_username and PGP_SYM_DECRYPT(pwd::bytea, md5(cast(karyawan_idx as varchar(100))))= v_password;

	select sp_get_menu2(2)
*/
end;
$$;


ALTER PROCEDURE public.sp_get_access_menu(IN v_karyawan_id integer, IN v_menu_id integer, INOUT r_menufile character varying, INOUT r_xselect character varying, INOUT r_xupdate character varying, INOUT r_xdelete character varying, INOUT r_menu_path character varying) OWNER TO postgres;

--
-- TOC entry 268 (class 1255 OID 25472)
-- Name: sp_get_menu3(integer); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.sp_get_menu3(v_karyawan_id integer) RETURNS jsonb
    LANGUAGE plpgsql
    AS $$
DECLARE
    result JSONB;
BEGIN
    SELECT jsonb_agg(lv1) INTO result
    FROM (
        SELECT 
            jsonb_build_object(
                'menu_id', a.menu_id,
                'title', a.menuname,
                'url', COALESCE(a.menu_code, '#'),
                'dropdown', a.num_child > 0,
                'children', (
                    SELECT jsonb_agg(
                        jsonb_build_object(
                            'menu_id', b.menu_id,
                            'title', b.menuname,
                            'url', COALESCE(b.menu_code, '#'),
                            'dropdown', b.num_child > 0,
                            'children', (
                                SELECT jsonb_agg(
                                    jsonb_build_object(
                                        'menu_id', c.menu_id,
                                        'title', c.menuname,
                                        'url', COALESCE(c.menu_code, '#'),
                                        'dropdown', FALSE
                                    ) ORDER BY c.urutan -- ORDER BY untuk Level 3 (c)
                                )
                                FROM v_menus c
                                WHERE c.parent = b.menu_id AND c.karyawan_id = v_karyawan_id AND menu_show = '1'
                            )
                        ) ORDER BY b.urutan -- ORDER BY untuk Level 2 (b)
                    )
                    FROM v_menus b
                    WHERE b.parent = a.menu_id AND b.karyawan_id = v_karyawan_id AND menu_show = '1'
                )
            ) AS lv1
        FROM v_menus a
        WHERE a.parent = 0 AND a.karyawan_id = v_karyawan_id AND menu_show = '1'
        ORDER BY a.urutan -- ORDER BY untuk Level 1 (a)
    ) AS menus;

    RETURN result;
END;
$$;


ALTER FUNCTION public.sp_get_menu3(v_karyawan_id integer) OWNER TO postgres;

--
-- TOC entry 293 (class 1255 OID 25474)
-- Name: sp_login(character varying, character varying, character varying, character varying, character varying, character varying, character varying, character varying); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.sp_login(IN v_username character varying, IN v_password character varying, INOUT r_is_ok character varying DEFAULT NULL::character varying, INOUT r_karyawan_id character varying DEFAULT NULL::character varying, INOUT r_username character varying DEFAULT NULL::character varying, INOUT r_nama character varying DEFAULT NULL::character varying, INOUT r_karyawan_idx character varying DEFAULT NULL::character varying, INOUT r_menus character varying DEFAULT NULL::character varying)
    LANGUAGE plpgsql
    AS $$
--declare cek_status_id int;
--declare cek_departement_id_tujuan int;
begin
	select 
		count(karyawan_id) is_ok, 
		coalesce (max(karyawan_id),0) karyawan_id, 
		coalesce (max(username),'') username, 
		coalesce(max(nama),'') nama, 
		coalesce (max(cast(karyawan_idx as varchar(100))),'') karyawan_idx,
    	sp_get_menu3(max(karyawan_id)) menus
		into r_is_ok, r_karyawan_id, r_username, r_nama, r_karyawan_idx, r_menus
	from karyawan
	where username = v_username 
	--and PGP_SYM_DECRYPT(pwd::bytea, md5(cast(karyawan_idx as varchar(100))))= v_password
	--and pgp_sym_decrypt(decode(pwd2, 'base64'), md5(username)) = v_password;
	--and pgp_sym_decrypt(decode(pwd2, 'base64'), md5(cast(karyawan_idx as varchar(100)))) = v_password;
	and pgp_sym_decrypt(decode(pwd, 'base64'), cast(karyawan_idx as varchar(100))) = v_password;
end;
$$;


ALTER PROCEDURE public.sp_login(IN v_username character varying, IN v_password character varying, INOUT r_is_ok character varying, INOUT r_karyawan_id character varying, INOUT r_username character varying, INOUT r_nama character varying, INOUT r_karyawan_idx character varying, INOUT r_menus character varying) OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 227 (class 1259 OID 16959)
-- Name: karyawan; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.karyawan (
    karyawan_id integer NOT NULL,
    karyawan_idx uuid DEFAULT public.uuid_generate_v1(),
    nama character varying(150) NOT NULL,
    email character varying(100),
    alamat character varying(200),
    phone character varying(30),
    gender character varying(10),
    username character varying(20),
    pwd character varying(250),
    isactive character(1),
    input_date date NOT NULL,
    update_date date,
    update_user character varying(50),
    input_user character varying
);


ALTER TABLE public.karyawan OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 16958)
-- Name: karyawan_karyawan_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.karyawan ALTER COLUMN karyawan_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.karyawan_karyawan_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 231 (class 1259 OID 16995)
-- Name: pendaftar; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pendaftar (
    pendaftar_id integer NOT NULL,
    event_id integer NOT NULL,
    template_id integer NOT NULL,
    wa_number character varying(15),
    nama character varying(100),
    email character varying(200),
    input_user character varying(50),
    isactive character(1) DEFAULT 'T'::bpchar,
    input_date timestamp without time zone NOT NULL,
    update_date timestamp without time zone,
    update_user character varying(30)
);


ALTER TABLE public.pendaftar OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 16994)
-- Name: pendaftar_pendaftar_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.pendaftar ALTER COLUMN pendaftar_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.pendaftar_pendaftar_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 217 (class 1259 OID 16867)
-- Name: rls_groups; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.rls_groups (
    group_id integer NOT NULL,
    groupname character varying(150) NOT NULL,
    input_user character varying(50),
    isactive character(1) DEFAULT 'T'::bpchar,
    input_date timestamp without time zone NOT NULL,
    update_date timestamp without time zone,
    update_user character varying(30)
);


ALTER TABLE public.rls_groups OWNER TO postgres;

--
-- TOC entry 216 (class 1259 OID 16866)
-- Name: rls_groups_group_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.rls_groups ALTER COLUMN group_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.rls_groups_group_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 219 (class 1259 OID 16876)
-- Name: rls_karyawan_groups; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.rls_karyawan_groups (
    karyawan_group_id integer NOT NULL,
    karyawan_id integer,
    group_id integer NOT NULL,
    isactive character(1) DEFAULT 'T'::bpchar,
    idate date NOT NULL
);


ALTER TABLE public.rls_karyawan_groups OWNER TO postgres;

--
-- TOC entry 218 (class 1259 OID 16875)
-- Name: rls_karyawan_groups_karyawan_group_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.rls_karyawan_groups ALTER COLUMN karyawan_group_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.rls_karyawan_groups_karyawan_group_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 221 (class 1259 OID 16883)
-- Name: rls_menus; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.rls_menus (
    menu_id integer NOT NULL,
    menuname character varying(150) NOT NULL,
    parent integer,
    urutan integer,
    icon character varying(200),
    target character varying(50),
    isactive character(1) DEFAULT 'T'::bpchar,
    input_date date NOT NULL,
    menufile character varying(100),
    menuname_eng character varying(150),
    modul character varying(100),
    menu_code character varying(20),
    menu_show integer,
    update_date timestamp without time zone,
    input_user character varying,
    update_user timestamp without time zone
);


ALTER TABLE public.rls_menus OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 16882)
-- Name: rls_menus_menu_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.rls_menus ALTER COLUMN menu_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.rls_menus_menu_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 223 (class 1259 OID 16892)
-- Name: rls_roles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.rls_roles (
    role_id integer NOT NULL,
    group_id integer NOT NULL,
    menu_id integer NOT NULL,
    xselect integer DEFAULT 0,
    xdelete integer DEFAULT 0,
    xupdate integer DEFAULT 0,
    input_user character varying(50),
    isactive character(1) DEFAULT 'T'::bpchar,
    input_date date NOT NULL,
    update_user character varying,
    update_date timestamp without time zone
);


ALTER TABLE public.rls_roles OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 16891)
-- Name: rls_roles_role_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.rls_roles ALTER COLUMN role_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.rls_roles_role_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 225 (class 1259 OID 16902)
-- Name: settings; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.settings (
    setting_id integer NOT NULL,
    setting_idx uuid DEFAULT public.uuid_generate_v1(),
    setting_1 character varying(100),
    setting_2 character varying(100),
    setting_3 character varying(100),
    tipe character varying(100),
    input_user character varying(50),
    isactive character(1) DEFAULT 'T'::bpchar,
    input_date timestamp without time zone NOT NULL,
    update_date timestamp without time zone,
    update_user character varying(30)
);


ALTER TABLE public.settings OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 16901)
-- Name: settings_setting_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.settings ALTER COLUMN setting_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.settings_setting_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 233 (class 1259 OID 25462)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id bigint NOT NULL,
    name character varying(255),
    email character varying(255),
    password character varying(255),
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 232 (class 1259 OID 25461)
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_id_seq OWNER TO postgres;

--
-- TOC entry 3469 (class 0 OID 0)
-- Dependencies: 232
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 228 (class 1259 OID 16967)
-- Name: v_cek_akses; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.v_cek_akses AS
 SELECT b.role_id,
    d.karyawan_id,
    c.menu_id,
    c.menufile,
    c.menuname,
    b.xselect,
    b.xdelete,
    b.xupdate,
    ( SELECT count(rm.menu_id) AS count
           FROM public.rls_menus rm
          WHERE (rm.parent = c.menu_id)) AS num_child
   FROM (((public.rls_karyawan_groups a
     JOIN public.rls_roles b ON ((a.group_id = b.group_id)))
     JOIN public.rls_menus c ON ((b.menu_id = c.menu_id)))
     JOIN public.karyawan d ON ((a.karyawan_id = d.karyawan_id)))
  WHERE ((c.isactive = 'T'::bpchar) AND (d.isactive = 'T'::bpchar));


ALTER TABLE public.v_cek_akses OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 16972)
-- Name: v_menus; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.v_menus AS
 SELECT DISTINCT b.role_id,
    d.karyawan_id,
    c.menu_id,
    COALESCE(c.menufile, '#'::character varying) AS menufile,
    COALESCE(replace((c.menufile)::text, '/app/'::text, ''::text), ('#'::character varying)::text) AS menufile2,
    c.menuname,
    b.xselect,
    b.xdelete,
    b.xupdate,
    c.parent,
    ( SELECT count(rm.menu_id) AS count
           FROM public.rls_menus rm
          WHERE (rm.parent = c.menu_id)) AS num_child,
    c.urutan,
    c.icon,
    c.modul,
    c.menu_show,
    c.menu_code
   FROM (((public.rls_karyawan_groups a
     JOIN public.rls_roles b ON ((a.group_id = b.group_id)))
     JOIN public.rls_menus c ON ((b.menu_id = c.menu_id)))
     JOIN public.karyawan d ON ((a.karyawan_id = d.karyawan_id)))
  WHERE ((c.isactive = 'T'::bpchar) AND (d.isactive = 'T'::bpchar) AND (b.xselect > 0));


ALTER TABLE public.v_menus OWNER TO postgres;

--
-- TOC entry 3280 (class 2604 OID 25465)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 3456 (class 0 OID 16959)
-- Dependencies: 227
-- Data for Name: karyawan; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.karyawan (karyawan_id, karyawan_idx, nama, email, alamat, phone, gender, username, pwd, isactive, input_date, update_date, update_user, input_user) FROM stdin;
3	c809804e-1dfa-11f0-8c5a-00090ffe0001	s	a	-	-	Laki-laki	\N	\N	F	2025-04-20	2025-04-20	andy	andy
2	b6f28184-1dfa-11f0-9edf-00090ffe0001	karto	-	--	---	Laki-laki	karto	ww0EBwMCQgg3bzlxCdJ60joBvce8LzOv8zcDiIinR3EczV41wjNFPrSwmdd7j6bUmscuNeXP60R4\n5C5NM8Dx9bnlKiFl8Vhm/UoH	T	2025-04-20	\N	\N	andy
1	c4ebf00c-04bc-4b97-98ec-1eaf040c1f60	andy	and	tes	tes	Laki-laki	andy	ww0EBwMCJ7qsXaBI9Rh70joByvwxjSSv40XpoJYpvPGNY4v9xEMnyZrVRKmj1DLNTm0YwV3avZa0\nev0DH/7C9aK3gMo5Hb7moV9w	T	2025-04-20	2025-04-20	andy	\N
\.


--
-- TOC entry 3458 (class 0 OID 16995)
-- Dependencies: 231
-- Data for Name: pendaftar; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pendaftar (pendaftar_id, event_id, template_id, wa_number, nama, email, input_user, isactive, input_date, update_date, update_user) FROM stdin;
2	1	3	82122386131	andy reza	andyreza486@gmail.com	\N	T	2025-04-21 11:09:12.16903	\N	\N
3	1	3	82122386131	andy reza 1	andyreza486@gmail.com	\N	T	2025-04-21 17:00:16.884108	\N	\N
4	1	3	82122386132	andy reza 2	Xandyreza486@gmail.com	\N	T	2025-04-21 17:00:16.899616	\N	\N
\.


--
-- TOC entry 3446 (class 0 OID 16867)
-- Dependencies: 217
-- Data for Name: rls_groups; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.rls_groups (group_id, groupname, input_user, isactive, input_date, update_date, update_user) FROM stdin;
2	User	andy	T	2025-04-20 17:29:30.923251	\N	\N
1	Dev	andy	T	2025-04-20 17:29:21.379926	2025-04-20 21:23:21.53408	andy
\.


--
-- TOC entry 3448 (class 0 OID 16876)
-- Dependencies: 219
-- Data for Name: rls_karyawan_groups; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.rls_karyawan_groups (karyawan_group_id, karyawan_id, group_id, isactive, idate) FROM stdin;
1	1	1	T	2025-04-20
\.


--
-- TOC entry 3450 (class 0 OID 16883)
-- Dependencies: 221
-- Data for Name: rls_menus; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.rls_menus (menu_id, menuname, parent, urutan, icon, target, isactive, input_date, menufile, menuname_eng, modul, menu_code, menu_show, update_date, input_user, update_user) FROM stdin;
6	Karyawan	3	30	\N	\N	T	2025-04-20	/app/hr/karyawan	Employee	master		1	\N	\N	\N
1	SETUP	0	1	\N	\N	T	2025-04-20	\N	\N	\N	\N	1	\N	\N	\N
3	Customer Service	0	1	\N	\N	T	2025-04-20	\N	\N	\N	\N	1	\N	\N	\N
4	LIST MEMBER	3	1	\N	\N	T	2025-04-20	/app/master/sistem/groups	\N	\N	\N	1	\N	\N	\N
5	UPLOAD MEMBER	3	1	\N	\N	T	2025-04-20	/app/master/sistem/menus	\N	\N	\N	1	\N	\N	\N
9	Report	0	3	\N	\N	T	2026-07-08	\N	\N	\N	\N	1	\N	\N	\N
10	Customer Service	9	3	\N	\N	T	2026-07-08	\N	\N	\N	\N	1	\N	\N	\N
11	List Member	10	3	\N	\N	T	2026-07-08	\N	\N	\N	\N	1	\N	\N	\N
2	Karyawan	1	1	\N	\N	T	2025-04-20	/app/wa_blast/event	Event		karyawan	1	\N	\N	\N
8	Menu	1	30	\N	\N	T	2025-04-21	/app/wa_blast/upload_pendaftar	Upload Member		menu	1	\N	\N	\N
7	Group	1	20	\N	\N	T	2025-04-20	/app/wa_blast/template	Template	master	groups	1	\N	\N	\N
\.


--
-- TOC entry 3452 (class 0 OID 16892)
-- Dependencies: 223
-- Data for Name: rls_roles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.rls_roles (role_id, group_id, menu_id, xselect, xdelete, xupdate, input_user, isactive, input_date, update_user, update_date) FROM stdin;
1	1	1	1	1	1	andy	1	2025-04-20	\N	\N
2	1	2	1	1	1	andy	1	2025-04-20	\N	\N
3	1	3	1	1	1	andy	1	2025-04-20	\N	\N
4	1	4	1	1	1	andy	1	2025-04-20	\N	\N
5	1	5	1	1	1	andy	1	2025-04-20	\N	\N
7	1	6	1	1	1	\N	T	2025-04-20	\N	\N
8	1	7	1	1	1	\N	T	2025-04-20	\N	\N
9	1	8	1	1	1	\N	T	2025-04-20	\N	\N
10	1	9	1	0	0	gatotkoco	1	2026-07-08	\N	\N
11	1	10	1	0	0	gatotkoco	1	2026-07-08	\N	\N
12	1	11	1	0	0	gatotkoco	1	2026-07-08	\N	\N
\.


--
-- TOC entry 3454 (class 0 OID 16902)
-- Dependencies: 225
-- Data for Name: settings; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.settings (setting_id, setting_idx, setting_1, setting_2, setting_3, tipe, input_user, isactive, input_date, update_date, update_user) FROM stdin;
1	2de446be-1dfc-11f0-8d67-00090ffe0001	Pembukaan Gelombang 1	\N	\N	event	andy	T	2025-04-20 22:28:58.724659	2025-04-20 22:29:08.823193	andy
2	39ffb06e-1dfc-11f0-b7f2-00090ffe0001	x	\N	\N	event	andy	F	2025-04-20 22:29:19.040798	2025-04-20 22:29:22.862469	andy
3	6a0a74b8-1dfe-11f0-a2bf-00090ffe0001	Template 1	Silahkan datang pada hari kamis 19 juli 2020	\N	template	andy	T	2025-04-20 22:44:58.640019	\N	\N
\.


--
-- TOC entry 3460 (class 0 OID 25462)
-- Dependencies: 233
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, name, email, password, created_at, updated_at) FROM stdin;
1	Admin	admin@gmail.com	$2y$12$2v6rXKXfD0sk5YJ5RrP9QePqU0T2kI7A3gM6SgY9KQ5i2qM1u3j6W	\N	\N
\.


--
-- TOC entry 3470 (class 0 OID 0)
-- Dependencies: 226
-- Name: karyawan_karyawan_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.karyawan_karyawan_id_seq', 3, true);


--
-- TOC entry 3471 (class 0 OID 0)
-- Dependencies: 230
-- Name: pendaftar_pendaftar_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.pendaftar_pendaftar_id_seq', 4, true);


--
-- TOC entry 3472 (class 0 OID 0)
-- Dependencies: 216
-- Name: rls_groups_group_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.rls_groups_group_id_seq', 2, true);


--
-- TOC entry 3473 (class 0 OID 0)
-- Dependencies: 218
-- Name: rls_karyawan_groups_karyawan_group_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.rls_karyawan_groups_karyawan_group_id_seq', 1, true);


--
-- TOC entry 3474 (class 0 OID 0)
-- Dependencies: 220
-- Name: rls_menus_menu_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.rls_menus_menu_id_seq', 11, true);


--
-- TOC entry 3475 (class 0 OID 0)
-- Dependencies: 222
-- Name: rls_roles_role_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.rls_roles_role_id_seq', 12, true);


--
-- TOC entry 3476 (class 0 OID 0)
-- Dependencies: 224
-- Name: settings_setting_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.settings_setting_id_seq', 3, true);


--
-- TOC entry 3477 (class 0 OID 0)
-- Dependencies: 232
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 1, true);


--
-- TOC entry 3294 (class 2606 OID 16966)
-- Name: karyawan karyawan_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.karyawan
    ADD CONSTRAINT karyawan_pkey PRIMARY KEY (karyawan_id);


--
-- TOC entry 3296 (class 2606 OID 17000)
-- Name: pendaftar pendaftar_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pendaftar
    ADD CONSTRAINT pendaftar_pkey PRIMARY KEY (pendaftar_id);


--
-- TOC entry 3282 (class 2606 OID 16874)
-- Name: rls_groups rls_groups_groupname_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rls_groups
    ADD CONSTRAINT rls_groups_groupname_key UNIQUE (groupname);


--
-- TOC entry 3284 (class 2606 OID 16872)
-- Name: rls_groups rls_groups_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rls_groups
    ADD CONSTRAINT rls_groups_pkey PRIMARY KEY (group_id);


--
-- TOC entry 3286 (class 2606 OID 16881)
-- Name: rls_karyawan_groups rls_karyawan_groups_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rls_karyawan_groups
    ADD CONSTRAINT rls_karyawan_groups_pkey PRIMARY KEY (karyawan_group_id);


--
-- TOC entry 3288 (class 2606 OID 16890)
-- Name: rls_menus rls_menus_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rls_menus
    ADD CONSTRAINT rls_menus_pkey PRIMARY KEY (menu_id);


--
-- TOC entry 3290 (class 2606 OID 16900)
-- Name: rls_roles rls_roles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rls_roles
    ADD CONSTRAINT rls_roles_pkey PRIMARY KEY (role_id);


--
-- TOC entry 3292 (class 2606 OID 16908)
-- Name: settings settings_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.settings
    ADD CONSTRAINT settings_pkey PRIMARY KEY (setting_id);


--
-- TOC entry 3298 (class 2606 OID 25471)
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- TOC entry 3300 (class 2606 OID 25469)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


-- Completed on 2026-07-08 13:50:57

--
-- PostgreSQL database dump complete
--

\unrestrict HXJdsEsNL42nfGkafzMm6a2Lz2tN5xy3OjY1hTU5RQcG2n8ppIcuDmEZrpWofup

-- Completed on 2026-07-08 13:50:57

--
-- PostgreSQL database cluster dump complete
--

