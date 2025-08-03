CLASS zcl_inserttable_yd DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
    METHODS
      insert_table
        RETURNING
          VALUE(rt_return) TYPE abap_boolean.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_inserttable_yd IMPLEMENTATION.
  METHOD insert_table.
    DATA: lt_table TYPE TABLE OF ztableyd,
          ls_item  TYPE ztableyd.

    "  key id      : abap.char(10) not null;
    "descripcion : abap.string(0);
    "cantidad    : abap.dec(8,2);" Example data to insert into the table

delete from ztableyd.

  DO 200 TIMES.


      ls_item-client      = sy-mandt.
      ls_item-id          = |{ sy-index WIDTH = 3 ALIGN = RIGHT PAD = '0' }|.
      ls_item-descripcion = |Item { sy-index }|.
      ls_item-cantidad    = sy-index * 10.
      APPEND ls_item TO lt_table.
    ENDDO.
    TRY.
        INSERT ztableyd FROM TABLE @lt_table.
      CATCH cx_sy_open_sql_db INTO DATA(lx_sql).
        rt_return = abap_false.
        RETURN.
    ENDTRY.
  ENDMETHOD.

  METHOD if_oo_adt_classrun~main.
    IF insert_table( ) = abap_false.

      out->write( |Insertado!| ).
    ELSE.
      out->write( |Error al insertar los datos!| ).
    ENDIF.
  ENDMETHOD.

ENDCLASS.
