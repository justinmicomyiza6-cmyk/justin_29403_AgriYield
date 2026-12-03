-- Student: Justin Micomyiza
-- Student ID: 29403
-- Group: B
-- Project: AgriYield - Crop Yield Analysis and Agricultural Decision Support System
-- Course: INSY 8311
-- Phase V: Package - AgriYield Operations

CREATE OR REPLACE PACKAGE pkg_agriyields AS

    PROCEDURE add_observation (
        p_area_code IN crop_statistics.area_code_m49%TYPE,
        p_item_code IN crop_statistics.item_code_cpc%TYPE,
        p_element_code IN crop_statistics.element_code%TYPE,
        p_year_code IN crop_statistics.year_code%TYPE,
        p_flag_code IN crop_statistics.flag_code%TYPE,
        p_numeric_value IN crop_statistics.numeric_value%TYPE,
        p_note IN crop_statistics.note%TYPE,
        p_message OUT VARCHAR2
    );

    PROCEDURE update_observation (
        p_area_code IN crop_statistics.area_code_m49%TYPE,
        p_item_code IN crop_statistics.item_code_cpc%TYPE,
        p_element_code IN crop_statistics.element_code%TYPE,
        p_year_code IN crop_statistics.year_code%TYPE,
        p_numeric_value IN crop_statistics.numeric_value%TYPE,
        p_flag_code IN crop_statistics.flag_code%TYPE,
        p_note IN crop_statistics.note%TYPE,
        p_message OUT VARCHAR2
    );

    PROCEDURE delete_observations (
        p_area_code IN crop_statistics.area_code_m49%TYPE,
        p_item_code IN crop_statistics.item_code_cpc%TYPE,
        p_deleted_count OUT NUMBER,
        p_message OUT VARCHAR2
    );

    FUNCTION get_country_name (
        p_area_code IN countries.area_code_m49%TYPE
    ) RETURN countries.country_name%TYPE;

    FUNCTION get_crop_year_average (
        p_item_code IN crops.item_code_cpc%TYPE,
        p_year_code IN agricultural_years.year_code%TYPE
    ) RETURN NUMBER;

    FUNCTION validate_observation (
        p_area_code IN crop_statistics.area_code_m49%TYPE,
        p_item_code IN crop_statistics.item_code_cpc%TYPE,
        p_element_code IN crop_statistics.element_code%TYPE,
        p_year_code IN crop_statistics.year_code%TYPE
    ) RETURN VARCHAR2;

END pkg_agriyields;
/

CREATE OR REPLACE PACKAGE BODY pkg_agriyields AS

    -- Private helper: validates required observation codes.
    PROCEDURE check_required_codes (
        p_area_code IN crop_statistics.area_code_m49%TYPE,
        p_item_code IN crop_statistics.item_code_cpc%TYPE,
        p_element_code IN crop_statistics.element_code%TYPE,
        p_year_code IN crop_statistics.year_code%TYPE
    )
    AS
    BEGIN
        IF p_area_code IS NULL OR p_item_code IS NULL
           OR p_element_code IS NULL OR p_year_code IS NULL THEN
            RAISE_APPLICATION_ERROR(-20061, 'All observation reference codes are required.');
        END IF;
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE BETWEEN -20999 AND -20000 THEN
                RAISE;
            END IF;
            RAISE_APPLICATION_ERROR(-20062, 'Unable to validate required codes: ' || SQLERRM);
    END check_required_codes;

    PROCEDURE add_observation (
        p_area_code IN crop_statistics.area_code_m49%TYPE,
        p_item_code IN crop_statistics.item_code_cpc%TYPE,
        p_element_code IN crop_statistics.element_code%TYPE,
        p_year_code IN crop_statistics.year_code%TYPE,
        p_flag_code IN crop_statistics.flag_code%TYPE,
        p_numeric_value IN crop_statistics.numeric_value%TYPE,
        p_note IN crop_statistics.note%TYPE,
        p_message OUT VARCHAR2
    )
    AS
    BEGIN
        check_required_codes(p_area_code, p_item_code, p_element_code, p_year_code);

        prc_add_crop_observation(
            p_area_code, p_item_code, p_element_code, p_year_code,
            p_flag_code, p_numeric_value, p_note, p_message
        );
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE BETWEEN -20999 AND -20000 THEN
                RAISE;
            END IF;
            p_message := 'Package add failed: ' || SQLERRM;
            RAISE_APPLICATION_ERROR(-20063, p_message);
    END add_observation;

    PROCEDURE update_observation (
        p_area_code IN crop_statistics.area_code_m49%TYPE,
        p_item_code IN crop_statistics.item_code_cpc%TYPE,
        p_element_code IN crop_statistics.element_code%TYPE,
        p_year_code IN crop_statistics.year_code%TYPE,
        p_numeric_value IN crop_statistics.numeric_value%TYPE,
        p_flag_code IN crop_statistics.flag_code%TYPE,
        p_note IN crop_statistics.note%TYPE,
        p_message OUT VARCHAR2
    )
    AS
    BEGIN
        check_required_codes(p_area_code, p_item_code, p_element_code, p_year_code);

        prc_update_crop_observation(
            p_area_code, p_item_code, p_element_code, p_year_code,
            p_numeric_value, p_flag_code, p_note, p_message
        );
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE BETWEEN -20999 AND -20000 THEN
                RAISE;
            END IF;
            p_message := 'Package update failed: ' || SQLERRM;
            RAISE_APPLICATION_ERROR(-20064, p_message);
    END update_observation;

    PROCEDURE delete_observations (
        p_area_code IN crop_statistics.area_code_m49%TYPE,
        p_item_code IN crop_statistics.item_code_cpc%TYPE,
        p_deleted_count OUT NUMBER,
        p_message OUT VARCHAR2
    )
    AS
    BEGIN
        check_required_codes(p_area_code, p_item_code, '1', 1);

        prc_delete_crop_observations(
            p_area_code, p_item_code, p_deleted_count, p_message
        );
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE BETWEEN -20999 AND -20000 THEN
                RAISE;
            END IF;
            p_message := 'Package delete failed: ' || SQLERRM;
            RAISE_APPLICATION_ERROR(-20065, p_message);
    END delete_observations;

    FUNCTION get_country_name (
        p_area_code IN countries.area_code_m49%TYPE
    ) RETURN countries.country_name%TYPE
    AS
    BEGIN
        RETURN fn_get_country_name(p_area_code);
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20066, 'Package country lookup failed: ' || SQLERRM);
    END get_country_name;

    FUNCTION get_crop_year_average (
        p_item_code IN crops.item_code_cpc%TYPE,
        p_year_code IN agricultural_years.year_code%TYPE
    ) RETURN NUMBER
    AS
    BEGIN
        RETURN fn_get_crop_year_average(p_item_code, p_year_code);
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20067, 'Package average calculation failed: ' || SQLERRM);
    END get_crop_year_average;

    FUNCTION validate_observation (
        p_area_code IN crop_statistics.area_code_m49%TYPE,
        p_item_code IN crop_statistics.item_code_cpc%TYPE,
        p_element_code IN crop_statistics.element_code%TYPE,
        p_year_code IN crop_statistics.year_code%TYPE
    ) RETURN VARCHAR2
    AS
    BEGIN
        RETURN fn_validate_observation(
            p_area_code, p_item_code, p_element_code, p_year_code
        );
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20068, 'Package validation failed: ' || SQLERRM);
    END validate_observation;

END pkg_agriyields;
/
