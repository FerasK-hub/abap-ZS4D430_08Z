CLASS zcl_tab_fill DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_tab_fill IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
    DATA timestamp TYPE abp_locinst_lastchange_tstmpl.
    GET TIME STAMP FIELD timestamp.
    DATA customers TYPE STANDARD TABLE OF z08z_customer WITH EMPTY KEY.

    " Feste Demo-UUIDs vermeiden Duplikate bei erneutem Ausfuehren.
    customers = VALUE #(
      ( client = sy-mandt
        customer_uuid = '11111111111141118111111111111101'
        customer_name = 'Anna Beispiel'
        email = 'anna.beispiel@example.com'
        local_last_changed_at = timestamp )
      ( client = sy-mandt
        customer_uuid = '11111111111141118111111111111102'
        customer_name = 'Ben Muster'
        email = 'ben.muster@example.com'
        local_last_changed_at = timestamp )
      ( client = sy-mandt
        customer_uuid = '11111111111141118111111111111103'
        customer_name = 'Clara Demo'
        email = 'clara.demo@example.com'
        local_last_changed_at = timestamp )
      ( client = sy-mandt
        customer_uuid = '11111111111141118111111111111104'
        customer_name = 'David Test'
        email = 'david.test@example.com'
        local_last_changed_at = timestamp )
      ( client = sy-mandt
        customer_uuid = '11111111111141118111111111111105'
        customer_name = 'Emma Beispiel'
        email = 'emma.beispiel@example.com'
        local_last_changed_at = timestamp ) ).

    LOOP AT customers ASSIGNING FIELD-SYMBOL(<customer>).
      <customer>-created_by = sy-uname.
      <customer>-created_at = timestamp.
      <customer>-last_changed_by = sy-uname.
      <customer>-last_changed_at = timestamp.
    ENDLOOP.

    TRY.
        MODIFY z08z_customer FROM TABLE @customers.
        COMMIT WORK.
      CATCH cx_sy_open_sql_db INTO DATA(error).
        ROLLBACK WORK.
        out->write( error->get_text( ) ).
        RETURN.
    ENDTRY.

    DATA customer_keys TYPE RANGE OF sysuuid_x16.
    customer_keys = VALUE #( FOR customer IN customers
      ( sign = 'I' option = 'EQ' low = customer-customer_uuid ) ).
    SELECT FROM z08z_customer
      FIELDS customer_uuid, customer_name, email, local_last_changed_at
      WHERE customer_uuid IN @customer_keys
      ORDER BY customer_name
      INTO TABLE @DATA(saved_customers).

    out->write( |{ lines( saved_customers ) } Beispielkunden gespeichert.| ).
    out->write( saved_customers ).
  ENDMETHOD.
ENDCLASS.

