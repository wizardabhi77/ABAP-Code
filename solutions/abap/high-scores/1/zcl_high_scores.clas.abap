CLASS zcl_high_scores DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES integertab TYPE STANDARD TABLE OF i WITH EMPTY KEY.
    METHODS constructor
      IMPORTING
        scores TYPE integertab.

    METHODS list_scores
      RETURNING
        VALUE(result) TYPE integertab.

    METHODS latest
      RETURNING
        VALUE(result) TYPE i.

    METHODS personalbest
      RETURNING
        VALUE(result) TYPE i.

    METHODS personaltopthree
      RETURNING
        VALUE(result) TYPE integertab.
  PROTECTED SECTION.
  PRIVATE SECTION.
    DATA scores_list TYPE integertab.

ENDCLASS.


CLASS zcl_high_scores IMPLEMENTATION.

  METHOD constructor.
    me->scores_list = scores.
  ENDMETHOD.

  METHOD list_scores.
    result = scores_list.
  ENDMETHOD.

  METHOD latest.
    result = scores_list[ lines( scores_list ) ].
  ENDMETHOD.

  METHOD personalbest.
    DATA(score_copy) = scores_list.
    SORT score_copy DESCENDING.
    result = score_copy[ 1 ].
  ENDMETHOD.

  METHOD personaltopthree.
    DATA(score_copy) = scores_list.
    SORT score_copy DESCENDING.

    DATA score_top3 TYPE integertab.
    LOOP AT score_copy INTO DATA(item) TO 3.
      APPEND item TO score_top3.
    ENDLOOP.

    result = score_top3.
  ENDMETHOD.


ENDCLASS.
