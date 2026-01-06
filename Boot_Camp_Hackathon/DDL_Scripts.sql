
-- ========================
-- CONF TABLES
-- ========================

CREATE TABLE glue_catalog.{{my_database}}.conf_user_access (
    mss_id       INT,
    user_id      STRING,
    user_email   STRING
)
USING iceberg
;

CREATE TABLE glue_catalog.{{my_database}}.conf_tat_segments (
    mss_id                   INT,
    tat_segment_name          STRING,
    tat_segment_start_event   STRING,
    tat_segment_stop_event    STRING
)
USING iceberg 
);

-- ========================
-- DIMENSION TABLES
-- ========================

CREATE TABLE glue_catalog.{{my_database}}.dim_device (
    mss_id        INT,
    device_id     STRING,
    device_code   STRING,
    device_name   STRING,
    device_type   STRING
)
USING iceberg 
;

CREATE TABLE glue_catalog.{{my_database}}.dim_test (
    mss_id       INT,
    test_id      STRING,
    test_code    STRING,
    test_name    STRING
)
USING iceberg 
);

CREATE TABLE glue_catalog.{{my_database}}.dim_sender (
    mss_id        INT,
    sender_id     STRING,
    sender_code   STRING,
    sender_name   STRING
)
USING iceberg 
);

CREATE TABLE glue_catalog.{{my_database}}.dim_priority (
    mss_id         INT,
    priority_id    STRING,
    priority_code  STRING,
    priority_name  STRING
)
USING iceberg 
);

CREATE TABLE glue_catalog.{{my_database}}.dim_performing_location (
    mss_id                     INT,
    performing_location_id     STRING,
    performing_location_code   STRING,
    performing_location_name   STRING
)
USING iceberg
PARTITIONED BY (mss_id)
);

CREATE TABLE glue_catalog.{{my_database}}.dim_sample_type (
    mss_id             INT,
    sample_type_id     STRING,
    sample_type_code   STRING,
    sample_type_name   STRING
)
USING iceberg 
);

CREATE TABLE glue_catalog.{{my_database}}.dim_date (
    date_key          STRING,   -- yyyymmdd
    date_year         INT,
    date_month        INT,
    date_day          INT,
    date_quarter      INT,
    day_of_week       INT,
    day_of_week_name  STRING,
    day_of_year       INT,
    week_number       INT
)
USING iceberg
PARTITIONED BY (date_year)
);

-- ========================
-- FACT TABLE
-- ========================

CREATE TABLE glue_catalog.{{my_database}}.fact_lab_events (
    mss_id                 INT,
    order_number           STRING,
    sample_id              STRING,
    device_id              STRING,
    test_id                STRING,
    sender_id              STRING,
    priority_id            STRING,
    performing_location_id STRING,
    sample_type_id         STRING,
    event_timestamp        TIMESTAMP,
    event_type             STRING,
    test_result_value      STRING,
    test_result_unit       STRING
)
USING iceberg
PARTITIONED BY (days(event_timestamp),event_type,order_number)
);
