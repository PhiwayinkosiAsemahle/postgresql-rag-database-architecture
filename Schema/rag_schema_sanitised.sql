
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

CREATE SCHEMA curatedschema;

CREATE SCHEMA sourceschema;

SET default_tablespace = '';

SET default_table_access_method = heap;

CREATE TABLE curatedschema.document_metadata (
    document_id bigint NOT NULL,
    title text,
    file_name text,
    file_extension text,
    source_repository text NOT NULL,
    source_item_id text,
    source_path text,
    source_url text,
    owner text,
    department text,
    classification text,
    version text,
    document_status text,
    publication_date date,
    effective_date date,
    expiry_date date,
    access_permissions jsonb,
    format_status text,
    metadata_status text,
    validation_status text,
    created_date timestamp without time zone,
    modified_date timestamp without time zone,
    modified_by text,
    standardised_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    document_category text,
    language text,
    revision text,
    review_status text
);

CREATE TABLE sourceschema.document_inventory (
    document_id bigint NOT NULL,
    source_item_id text,
    file_name text NOT NULL,
    file_path text,
    file_extension text,
    file_size_bytes bigint,
    source_url text,
    created_date timestamp without time zone,
    modified_date timestamp without time zone,
    modified_by text,
    content_hash text,
    inventory_date timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);

CREATE SEQUENCE sourceschema.document_inventory_document_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER SEQUENCE sourceschema.document_inventory_document_id_seq
OWNED BY sourceschema.document_inventory.document_id;


ALTER TABLE ONLY sourceschema.document_inventory ALTER COLUMN document_id SET DEFAULT nextval('sourceschema.document_inventory_document_id_seq'::regclass);


ALTER TABLE ONLY curatedschema.document_metadata
    ADD CONSTRAINT document_metadata_pkey PRIMARY KEY (document_id);


ALTER TABLE ONLY sourceschema.document_inventory
    ADD CONSTRAINT document_inventory_pkey PRIMARY KEY (document_id);


ALTER TABLE ONLY curatedschema.document_metadata
    ADD CONSTRAINT fk_document_metadata FOREIGN KEY (document_id) REFERENCES sourceschema.document_inventory(document_id);


