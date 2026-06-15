CLASS ZBP_WORKORDER DEFINITION
  PUBLIC
  ABSTRACT
  FINAL
  FOR BEHAVIOR OF ZI_WORKORDER.
ENDCLASS.

CLASS ZBP_WORKORDER IMPLEMENTATION.
ENDCLASS.

CLASS lhc_WorkOrder DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS:
      setInitialStatus FOR DETERMINE ON MODIFY
        IMPORTING keys FOR WorkOrder~setInitialStatus,
      validateAmount FOR VALIDATE ON SAVE
        IMPORTING keys FOR WorkOrder~validateAmount,
      submit FOR MODIFY
        IMPORTING keys FOR ACTION WorkOrder~submit RESULT result.
ENDCLASS.

CLASS lhc_WorkOrder IMPLEMENTATION.

  METHOD setInitialStatus.
    READ ENTITIES OF ZI_WORKORDER IN LOCAL MODE
      ENTITY WorkOrder
        FIELDS ( Status )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_workorder).

    DELETE lt_workorder WHERE Status IS NOT INITIAL.
    CHECK lt_workorder IS NOT INITIAL.

    MODIFY ENTITIES OF ZI_WORKORDER IN LOCAL MODE
      ENTITY WorkOrder
        UPDATE FIELDS ( Status )
        WITH VALUE #( FOR ls IN lt_workorder
                      ( %tky   = ls-%tky
                        Status = 'Open' ) ).
  ENDMETHOD.

  METHOD validateAmount.
    READ ENTITIES OF ZI_WORKORDER IN LOCAL MODE
      ENTITY WorkOrder
        FIELDS ( Amount )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_workorder).

    LOOP AT lt_workorder INTO DATA(ls_workorder).
      IF ls_workorder-Amount < 0.
        APPEND VALUE #( %tky = ls_workorder-%tky ) TO failed-workorder.
        APPEND VALUE #( %tky = ls_workorder-%tky
                        %msg = new_message_with_text(
                          severity = if_abap_behv_message=>severity-error
                          text     = 'Amount must not be negative' )
                        %element-Amount = if_abap_behv=>mk-on ) TO reported-workorder.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD submit.
    MODIFY ENTITIES OF ZI_WORKORDER IN LOCAL MODE
      ENTITY WorkOrder
        UPDATE FIELDS ( Status )
        WITH VALUE #( FOR key IN keys
                      ( %tky   = key-%tky
                        Status = 'Submitted' ) ).

    READ ENTITIES OF ZI_WORKORDER IN LOCAL MODE
      ENTITY WorkOrder
        ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_workorder).

    result = VALUE #( FOR ls IN lt_workorder
                      ( %tky   = ls-%tky
                        %param = ls ) ).
  ENDMETHOD.

ENDCLASS.