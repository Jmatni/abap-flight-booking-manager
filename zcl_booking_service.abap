CLASS zcl_booking_service DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    TYPES: tt_bookings TYPE STANDARD TABLE OF ztb_bookings WITH DEFAULT KEY.

    CONSTANTS: gc_status_created   TYPE ztb_bookings-booking_status VALUE 'CREATED',
               gc_status_paid      TYPE ztb_bookings-booking_status VALUE 'PAID',
               gc_status_cancelled TYPE ztb_bookings-booking_status VALUE 'CANCELLED'.

    METHODS: validate_booking
      IMPORTING is_booking      TYPE ztb_bookings
      EXPORTING ev_message      TYPE string
      RETURNING VALUE(rv_valid) TYPE abap_bool,

      create_booking
        IMPORTING is_booking        TYPE ztb_bookings
        EXPORTING ev_message        TYPE string
        RETURNING VALUE(rv_created) TYPE abap_bool,

      get_bookings
        RETURNING VALUE(rt_bookings) TYPE tt_bookings,

      update_booking_status
        IMPORTING
                  iv_booking_id     TYPE ztb_bookings-booking_id
                  iv_status         TYPE ztb_bookings-booking_status
        EXPORTING
                  ev_message        TYPE string

        RETURNING VALUE(rv_updated) TYPE abap_bool.


  PROTECTED SECTION.

  PRIVATE SECTION.

    METHODS: booking_exists
      IMPORTING iv_booking_id    TYPE ztb_bookings-booking_id
      RETURNING VALUE(rv_exists) TYPE abap_bool.
ENDCLASS.



CLASS zcl_booking_service IMPLEMENTATION.

  METHOD validate_booking.
    rv_valid = abap_true.

    IF is_booking-ticket_price <= 0.
      rv_valid = abap_false.
      ev_message = TEXT-e01.
      RETURN.
    ENDIF.

    IF is_booking-booking_status <> gc_status_created AND
       is_booking-booking_status <> gc_status_paid AND
       is_booking-booking_status <> gc_status_cancelled.

      rv_valid = abap_false.
      ev_message = TEXT-e02.
      RETURN.
    ENDIF.

  ENDMETHOD.

  METHOD create_booking.

    DATA ls_booking TYPE ztb_bookings.

    rv_created = abap_false.

    IF validate_booking( EXPORTING is_booking = is_booking
                         IMPORTING ev_message = ev_message ) = abap_false.
      RETURN.
    ENDIF.

    IF booking_exists( is_booking-booking_id ) = abap_true.
      ev_message = TEXT-e03.
      RETURN.
    ENDIF.

    ls_booking = is_booking.
    GET TIME STAMP FIELD ls_booking-created_at.

    INSERT ztb_bookings FROM @ls_booking.

    IF sy-subrc = 0.
      rv_created = abap_true.
    ELSE.
      ev_message = TEXT-e05.
    ENDIF.
  ENDMETHOD.

  METHOD get_bookings.
    SELECT * FROM ztb_bookings INTO TABLE @rt_bookings.
  ENDMETHOD.

  METHOD booking_exists.

    rv_exists = abap_false.

    SELECT SINGLE booking_id FROM ztb_bookings WHERE booking_id = @iv_booking_id INTO @DATA(lv_booking_id).

    IF sy-subrc = 0.
      rv_exists = abap_true.
    ENDIF.

  ENDMETHOD.

  METHOD update_booking_status.
    rv_updated = abap_false.

    IF iv_status <> gc_status_created AND
       iv_status <> gc_status_paid AND
       iv_status <> gc_status_cancelled.
      ev_message = TEXT-e02.
      RETURN.
    ENDIF.

    IF booking_exists( iv_booking_id ) = abap_false.
      ev_message = TEXT-e06.
      RETURN.
    ENDIF.

    UPDATE ztb_bookings
        SET booking_status = @iv_status WHERE booking_id = @iv_booking_id.

    IF sy-subrc = 0.
      rv_updated = abap_true.
    ELSE.
      ev_message = TEXT-e07.
    ENDIF.
  ENDMETHOD.

ENDCLASS.