CLASS zcl_phone_number DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    METHODS clean
      IMPORTING
        !number       TYPE string
      RETURNING
        VALUE(result) TYPE string
      RAISING
        cx_parameter_invalid.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.


CLASS zcl_phone_number IMPLEMENTATION.

  METHOD clean.

  result = number.

   FIND REGEX '[a-zA-Z]' IN result.
   IF sy-subrc = 0.
    RAISE EXCEPTION TYPE cx_parameter_invalid.
  ENDIF.

  REPLACE ALL OCCURENCES OF REGEX '[^0-9]' IN result WITH ''.

  IF strlen( result ) = 11 AND result+0(1) = '1'.
    SHIFT result BY 1 PLACES.
  ENDIF.

  IF strlen( result ) <> 10 OR result+0(1) CA '01' OR result+3(1) CA '01'.
    RAISE EXCEPTION TYPE cx_parameter_invalid.
  ENDIF.

  
  ENDMETHOD.
ENDCLASS.
