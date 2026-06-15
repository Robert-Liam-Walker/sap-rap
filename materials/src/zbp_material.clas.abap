CLASS ZBP_MATERIAL DEFINITION
  PUBLIC
  ABSTRACT
  FINAL
  FOR BEHAVIOR OF ZI_MATERIAL.
ENDCLASS.

CLASS ZBP_MATERIAL IMPLEMENTATION.
ENDCLASS.

CLASS lhc_Material DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS:
      setInitialStatus FOR DETERMINE ON MODIFY
        IMPORTING keys FOR Material~setInitialStatus,
      validateAmount FOR VALIDATE ON SAVE
        IMPORTING keys FOR Material~validateAmount,
      submit FOR MODIFY
        IMPORTING keys FOR ACTION Material~submit RESULT result.
ENDCLASS.

CLASS lhc_Material IMPLEMENTATION.

  METHOD setInitialStatus.
    READ ENTITIES OF ZI_MATERIAL IN LOCAL MODE
      ENTITY Material
        FIELDS ( Status )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_material).

    DELETE lt_material WHERE Status IS NOT INITIAL.
    CHECK lt_material IS NOT INITIAL.

    MODIFY ENTITIES OF ZI_MATERIAL IN LOCAL MODE
      ENTITY Material
        UPDATE FIELDS ( Status )
        WITH VALUE #( FOR ls IN lt_material
                      ( %tky   = ls-%tky
                        Status = 'Open' ) ).
  ENDMETHOD.

  METHOD validateAmount.
    READ ENTITIES OF ZI_MATERIAL IN LOCAL MODE
      ENTITY Material
        FIELDS ( Amount )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_material).

    LOOP AT lt_material INTO DATA(ls_material).
      IF ls_material-Amount < 0.
        APPEND VALUE #( %tky = ls_material-%tky ) TO failed-material.
        APPEND VALUE #( %tky = ls_material-%tky
                        %msg = new_message_with_text(
                          severity = if_abap_behv_message=>severity-error
                          text     = 'Amount must not be negative' )
                        %element-Amount = if_abap_behv=>mk-on ) TO reported-material.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD submit.
    MODIFY ENTITIES OF ZI_MATERIAL IN LOCAL MODE
      ENTITY Material
        UPDATE FIELDS ( Status )
        WITH VALUE #( FOR key IN keys
                      ( %tky   = key-%tky
                        Status = 'Submitted' ) ).

    READ ENTITIES OF ZI_MATERIAL IN LOCAL MODE
      ENTITY Material
        ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_material).

    result = VALUE #( FOR ls IN lt_material
                      ( %tky   = ls-%tky
                        %param = ls ) ).
  ENDMETHOD.

ENDCLASS.