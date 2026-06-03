*&---------------------------------------------------------------------*
*& Report zprj3_booking_manager
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zprj3_booking_manager.

PARAMETERS:
  p_bookid TYPE ztb_bookings-booking_id,
  p_carrid TYPE ztb_bookings-carrid,
  p_connid TYPE ztb_bookings-connid,
  p_fldate TYPE ztb_bookings-flight_date,
  p_cust   TYPE ztb_bookings-customer_name,
  p_status TYPE ztb_bookings-booking_status,
  p_price  TYPE ztb_bookings-ticket_price.

SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE TEXT-t01.
PARAMETERS: p_create RADIOBUTTON GROUP act DEFAULT 'X',
            p_update RADIOBUTTON GROUP act,
            p_list   RADIOBUTTON GROUP act.


SELECTION-SCREEN END OF BLOCK b1.


DATA: ls_booking  TYPE ztb_bookings,
      lt_bookings TYPE TABLE OF ztb_bookings,
      lv_message  TYPE string.

ls_booking-booking_id     = p_bookid.
ls_booking-carrid         = p_carrid.
ls_booking-connid         = p_connid.
ls_booking-flight_date    = p_fldate.
ls_booking-customer_name  = p_cust.
ls_booking-booking_status = p_status.
ls_booking-ticket_price   = p_price.

DATA(lo_service) = NEW zcl_booking_service( ).

IF  p_create = abap_true.

  IF lo_service->create_booking( EXPORTING is_booking = ls_booking
                              IMPORTING ev_message = lv_message ) = abap_true.
    WRITE: / TEXT-s02.
  ELSE.
    WRITE: / lv_message.
    RETURN.
  ENDIF.

ELSEIF p_update = abap_true.
  IF lo_service->update_booking_status( EXPORTING iv_booking_id = p_bookid
                                                  iv_status = p_status
                                        IMPORTING ev_message = lv_message ) = abap_true.
    WRITE / TEXT-s01.



  ELSE.
    WRITE / lv_message.
    RETURN.
  ENDIF.

ELSEIF p_list = abap_true.
  " Display all bookings only
ENDIF.

SKIP.
ULINE.

WRITE TEXT-t02.
ULINE.

lt_bookings = lo_service->get_bookings(  ).

IF lt_bookings IS NOT INITIAL.

  LOOP AT lt_bookings INTO DATA(ls_current_booking).
    WRITE: / ls_current_booking-booking_id,
             ls_current_booking-carrid,
             ls_current_booking-connid,
             ls_current_booking-customer_name,
             ls_current_booking-ticket_price,
             ls_current_booking-booking_status.
  ENDLOOP.

ELSE.
  WRITE: / TEXT-i01.
ENDIF.