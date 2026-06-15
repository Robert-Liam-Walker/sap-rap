CLASS ZBP_COSTCENTER DEFINITION
  PUBLIC
  ABSTRACT
  FINAL
  FOR BEHAVIOR OF ZI_COSTCENTER.
ENDCLASS.

CLASS ZBP_COSTCENTER IMPLEMENTATION.
ENDCLASS.

CLASS lhc_CostCenter DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS:
      setInitialStatus FOR DETERMINE ON MODIFY
        IMPORTING keys FOR CostCenter~setInitialStatus,
      validateAmount FOR VALIDATE ON SAVE
        IMPORTING keys FOR CostCenter~validateAmount,
      submit FOR MODIFY
        IMPORTING keys FOR ACTION CostCenter~submit RESULT result.
ENDCLASS.

CLASS lhc_CostCenter IMPLEMENTATION.

  METHOD setInitialStatus.
    READ ENTITIES OF ZI_COSTCENTER IN LOCAL MODE
      ENTITY CostCenter
        FIELDS ( Status )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_costcenter).

    DELETE lt_costcenter WHERE Status IS NOT INITIAL.
    CHECK lt_costcenter IS NOT INITIAL.

    MODIFY ENTITIES OF ZI_COSTCENTER IN LOCAL MODE
      ENTITY CostCenter
        UPDATE FIELDS ( Status )
        WITH VALUE #( FOR ls IN lt_costcenter
                      ( %tky   = ls-%tky
                        Status = 'Open' ) ).
  ENDMETHOD.

  METHOD validateAmount.
    READ ENTITIES OF ZI_COSTCENTER IN LOCAL MODE
      ENTITY CostCenter
        FIELDS ( Amount )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_costcenter).

    LOOP AT lt_costcenter INTO DATA(ls_costcenter).
      IF ls_costcenter-Amount < 0.
        APPEND VALUE #( %tky = ls_costcenter-%tky ) TO failed-costcenter.
        APPEND VALUE #( %tky = ls_costcenter-%tky
                        %msg = new_message_with_text(
                          severity = if_abap_behv_message=>severity-error
                          text     = 'Amount must not be negative' )
                        %element-Amount = if_abap_behv=>mk-on ) TO reported-costcenter.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD submit.
    MODIFY ENTITIES OF ZI_COSTCENTER IN LOCAL MODE
      ENTITY CostCenter
        UPDATE FIELDS ( Status )
        WITH VALUE #( FOR key IN keys
                      ( %tky   = key-%tky
                        Status = 'Submitted' ) ).

    READ ENTITIES OF ZI_COSTCENTER IN LOCAL MODE
      ENTITY CostCenter
        ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_costcenter).

    result = VALUE #( FOR ls IN lt_costcenter
                      ( %tky   = ls-%tky
                        %param = ls ) ).
  ENDMETHOD.

ENDCLASS.