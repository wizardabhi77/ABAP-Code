CLASS zcl_clock DEFINITION
  PUBLIC
  CREATE PUBLIC.

  PUBLIC SECTION.

    METHODS constructor
      IMPORTING
        !hours   TYPE i
        !minutes TYPE i DEFAULT 0.
    METHODS get
      RETURNING
        VALUE(result) TYPE string.
    METHODS add
      IMPORTING
        !minutes TYPE i.
    METHODS sub
      IMPORTING
        !minutes TYPE i.

  PRIVATE SECTION.

  DATA total_minutes TYPE i.

ENDCLASS.



CLASS zcl_clock IMPLEMENTATION.

  METHOD add.
 me->total_minutes = ( me->total_minutes + minutes ) MOD 1440.
  ENDMETHOD.


  METHOD constructor.
    me->total_minutes = ( hours * 60 + minutes ) MOD 1440.
  ENDMETHOD.


  METHOD get.
  DATA(lv_hours) = me->total_minutes DIV 60.
  DATA(lv_minutes) = me->total_minutes MOD 60.
    result = |{ lv_hours WIDTH = 2 ALIGN = RIGHT PAD = '0' }:{ lv_minutes WIDTH = 2 ALIGN = RIGHT PAD = '0' }|. 
  ENDMETHOD.


  METHOD sub.
  
 me->total_minutes = ( me->total_minutes - minutes ) MOD 1440.
  ENDMETHOD.
ENDCLASS.
