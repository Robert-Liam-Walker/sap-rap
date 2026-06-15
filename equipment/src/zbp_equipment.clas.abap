CLASS ZBP_EQUIPMENT DEFINITION
  PUBLIC
  ABSTRACT
  FINAL
  FOR BEHAVIOR OF ZI_EQUIPMENT.
ENDCLASS.

CLASS ZBP_EQUIPMENT IMPLEMENTATION.
ENDCLASS.

CLASS lhc_Equipment DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS:
      setInitialStatus FOR DETERMINE ON MODIFY
        IMPORTING keys FOR Equipment~setInitialStatus,
      validateAmount FOR VALIDATE ON SAVE
        IMPORTING keys FOR Equipment~validateAmount,
      submit FOR MODIFY
        IMPORTING keys FOR ACTION Equipment~submit RESULT result.
ENDCLASS.

CLASS lhc_Equipment IMPLEMENTATION.

  METHOD setInitialStatus.
    READ ENTITIES OF ZI_EQUIPMENT IN LOCAL MODE
      ENTITY Equipment
        FIELDS ( Status )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_equipment).

    DELETE lt_equipment WHERE Status IS NOT INITIAL.
    CHECK lt_equipment IS NOT INITIAL.

    MODIFY ENTITIES OF ZI_EQUIPMENT IN LOCAL MODE
      ENTITY Equipment
        UPDATE FIELDS ( Status )
        WITH VALUE #( FOR ls IN lt_equipment
                      ( %tky   = ls-%tky
                        Status = 'Open' ) ).
  ENDMETHOD.

  METHOD validateAmount.
    READ ENTITIES OF ZI_EQUIPMENT IN LOCAL MODE
      ENTITY Equipment
        FIELDS ( Amount )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_equipment).

    LOOP AT lt_equipment INTO DATA(ls_equipment).
      IF ls_equipment-Amount < 0.
        APPEND VALUE #( %tky = ls_equipment-%tky ) TO failed-equipment.
        APPEND VALUE #( %tky = ls_equipment-%tky
                        %msg = new_message_with_text(
                          severity = if_abap_behv_message=>severity-error
                          text     = 'Amount must not be negative' )
                        %element-Amount = if_abap_behv=>mk-on ) TO reported-equipment.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD submit.
    MODIFY ENTITIES OF ZI_EQUIPMENT IN LOCAL MODE
      ENTITY Equipment
        UPDATE FIELDS ( Status )
        WITH VALUE #( FOR key IN keys
                      ( %tky   = key-%tky
                        Status = 'Submitted' ) ).

    READ ENTITIES OF ZI_EQUIPMENT IN LOCAL MODE
      ENTITY Equipment
        ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_equipment).

    result = VALUE #( FOR ls IN lt_equipment
                      ( %tky   = ls-%tky
                        %param = ls ) ).
  ENDMETHOD.

ENDCLASS.