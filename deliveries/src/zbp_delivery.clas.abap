CLASS ZBP_DELIVERY DEFINITION
  PUBLIC
  ABSTRACT
  FINAL
  FOR BEHAVIOR OF ZI_DELIVERY.
ENDCLASS.

CLASS ZBP_DELIVERY IMPLEMENTATION.
ENDCLASS.

CLASS lhc_Delivery DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS:
      setInitialStatus FOR DETERMINE ON MODIFY
        IMPORTING keys FOR Delivery~setInitialStatus,
      validateAmount FOR VALIDATE ON SAVE
        IMPORTING keys FOR Delivery~validateAmount,
      submit FOR MODIFY
        IMPORTING keys FOR ACTION Delivery~submit RESULT result.
ENDCLASS.

CLASS lhc_Delivery IMPLEMENTATION.

  METHOD setInitialStatus.
    READ ENTITIES OF ZI_DELIVERY IN LOCAL MODE
      ENTITY Delivery
        FIELDS ( Status )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_delivery).

    DELETE lt_delivery WHERE Status IS NOT INITIAL.
    CHECK lt_delivery IS NOT INITIAL.

    MODIFY ENTITIES OF ZI_DELIVERY IN LOCAL MODE
      ENTITY Delivery
        UPDATE FIELDS ( Status )
        WITH VALUE #( FOR ls IN lt_delivery
                      ( %tky   = ls-%tky
                        Status = 'Open' ) ).
  ENDMETHOD.

  METHOD validateAmount.
    READ ENTITIES OF ZI_DELIVERY IN LOCAL MODE
      ENTITY Delivery
        FIELDS ( Amount )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_delivery).

    LOOP AT lt_delivery INTO DATA(ls_delivery).
      IF ls_delivery-Amount < 0.
        APPEND VALUE #( %tky = ls_delivery-%tky ) TO failed-delivery.
        APPEND VALUE #( %tky = ls_delivery-%tky
                        %msg = new_message_with_text(
                          severity = if_abap_behv_message=>severity-error
                          text     = 'Amount must not be negative' )
                        %element-Amount = if_abap_behv=>mk-on ) TO reported-delivery.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD submit.
    MODIFY ENTITIES OF ZI_DELIVERY IN LOCAL MODE
      ENTITY Delivery
        UPDATE FIELDS ( Status )
        WITH VALUE #( FOR key IN keys
                      ( %tky   = key-%tky
                        Status = 'Submitted' ) ).

    READ ENTITIES OF ZI_DELIVERY IN LOCAL MODE
      ENTITY Delivery
        ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_delivery).

    result = VALUE #( FOR ls IN lt_delivery
                      ( %tky   = ls-%tky
                        %param = ls ) ).
  ENDMETHOD.

ENDCLASS.