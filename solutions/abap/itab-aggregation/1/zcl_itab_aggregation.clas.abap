CLASS zcl_itab_aggregation DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES group TYPE c LENGTH 1.
    TYPES: BEGIN OF initial_numbers_type,
             group  TYPE group,
             number TYPE i,
           END OF initial_numbers_type,
           initial_numbers TYPE STANDARD TABLE OF initial_numbers_type WITH EMPTY KEY.

    TYPES: BEGIN OF aggregated_data_type,
             group   TYPE group,
             count   TYPE i,
             sum     TYPE i,
             min     TYPE i,
             max     TYPE i,
             average TYPE f,
           END OF aggregated_data_type,
           aggregated_data TYPE STANDARD TABLE OF aggregated_data_type WITH EMPTY KEY.

    METHODS perform_aggregation
      IMPORTING
        initial_numbers        TYPE initial_numbers
      RETURNING
        VALUE(aggregated_data) TYPE aggregated_data.
  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.



CLASS zcl_itab_aggregation IMPLEMENTATION.
  METHOD perform_aggregation.
    LOOP AT initial_numbers INTO DATA(ls_numbers) GROUP BY ( group = ls_numbers-group count = GROUP SIZE ) INTO DATA(ls_group).

    DATA(lv_sum) = 0.
    DATA(lv_min) = 0.
    DATA(lv_max) = 0.
    DATA(lv_first) = abap_true.

    LOOP AT GROUP ls_group INTO DATA(ls_member).
      lv_sum += ls_member-number.

      IF lv_first = abap_true.
        lv_min = ls_member-number.
        lv_max = ls_member-number.
        lv_first = abap_false.
      ELSE.
        lv_min = nmin( val1 = lv_min val2 = ls_member-number ).
        lv_max = nmax( val1 = lv_max val2 = ls_member-number ).
      ENDIF.
    ENDLOOP.

    APPEND VALUE #( group = ls_group-group 
                    count = ls_group-count
                    sum = lv_sum
                    min = lv_min
                    max = lv_max
                   average = CONV f( lv_sum )  / ls_group-count ) TO aggregated_data.
    ENDLOOP.
  ENDMETHOD.

ENDCLASS.
