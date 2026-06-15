CLASS ZBP_PURCHASEORDER DEFINITION
  PUBLIC
  ABSTRACT
  FINAL
  FOR BEHAVIOR OF ZI_PURCHASEORDER.
ENDCLASS.

CLASS ZBP_PURCHASEORDER IMPLEMENTATION.
ENDCLASS.

CLASS lhc_PurchaseOrder DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS:
      setInitialStatus FOR DETERMINE ON MODIFY
        IMPORTING keys FOR PurchaseOrder~setInitialStatus,
      validateAmount FOR VALIDATE ON SAVE
        IMPORTING keys FOR PurchaseOrder~validateAmount,
      submit FOR MODIFY
        IMPORTING keys FOR ACTION PurchaseOrder~submit RESULT result.
ENDCLASS.

CLASS lhc_PurchaseOrder IMPLEMENTATION.

  METHOD setInitialStatus.
    READ ENTITIES OF ZI_PURCHASEORDER IN LOCAL MODE
      ENTITY PurchaseOrder
        FIELDS ( Status )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_purchaseorder).

    DELETE lt_purchaseorder WHERE Status IS NOT INITIAL.
    CHECK lt_purchaseorder IS NOT INITIAL.

    MODIFY ENTITIES OF ZI_PURCHASEORDER IN LOCAL MODE
      ENTITY PurchaseOrder
        UPDATE FIELDS ( Status )
        WITH VALUE #( FOR ls IN lt_purchaseorder
                      ( %tky   = ls-%tky
                        Status = 'Open' ) ).
  ENDMETHOD.

  METHOD validateAmount.
    READ ENTITIES OF ZI_PURCHASEORDER IN LOCAL MODE
      ENTITY PurchaseOrder
        FIELDS ( Amount )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_purchaseorder).

    LOOP AT lt_purchaseorder INTO DATA(ls_purchaseorder).
      IF ls_purchaseorder-Amount < 0.
        APPEND VALUE #( %tky = ls_purchaseorder-%tky ) TO failed-purchaseorder.
        APPEND VALUE #( %tky = ls_purchaseorder-%tky
                        %msg = new_message_with_text(
                          severity = if_abap_behv_message=>severity-error
                          text     = 'Amount must not be negative' )
                        %element-Amount = if_abap_behv=>mk-on ) TO reported-purchaseorder.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD submit.
    MODIFY ENTITIES OF ZI_PURCHASEORDER IN LOCAL MODE
      ENTITY PurchaseOrder
        UPDATE FIELDS ( Status )
        WITH VALUE #( FOR key IN keys
                      ( %tky   = key-%tky
                        Status = 'Submitted' ) ).

    READ ENTITIES OF ZI_PURCHASEORDER IN LOCAL MODE
      ENTITY PurchaseOrder
        ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_purchaseorder).

    result = VALUE #( FOR ls IN lt_purchaseorder
                      ( %tky   = ls-%tky
                        %param = ls ) ).
  ENDMETHOD.

ENDCLASS.