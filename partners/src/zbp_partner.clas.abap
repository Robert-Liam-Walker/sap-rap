CLASS ZBP_PARTNER DEFINITION
  PUBLIC
  ABSTRACT
  FINAL
  FOR BEHAVIOR OF ZI_PARTNER.
ENDCLASS.

CLASS ZBP_PARTNER IMPLEMENTATION.
ENDCLASS.

CLASS lhc_Partner DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS:
      setInitialStatus FOR DETERMINE ON MODIFY
        IMPORTING keys FOR Partner~setInitialStatus,
      validateAmount FOR VALIDATE ON SAVE
        IMPORTING keys FOR Partner~validateAmount,
      submit FOR MODIFY
        IMPORTING keys FOR ACTION Partner~submit RESULT result.
ENDCLASS.

CLASS lhc_Partner IMPLEMENTATION.

  METHOD setInitialStatus.
    READ ENTITIES OF ZI_PARTNER IN LOCAL MODE
      ENTITY Partner
        FIELDS ( Status )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_partner).

    DELETE lt_partner WHERE Status IS NOT INITIAL.
    CHECK lt_partner IS NOT INITIAL.

    MODIFY ENTITIES OF ZI_PARTNER IN LOCAL MODE
      ENTITY Partner
        UPDATE FIELDS ( Status )
        WITH VALUE #( FOR ls IN lt_partner
                      ( %tky   = ls-%tky
                        Status = 'Open' ) ).
  ENDMETHOD.

  METHOD validateAmount.
    READ ENTITIES OF ZI_PARTNER IN LOCAL MODE
      ENTITY Partner
        FIELDS ( Amount )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_partner).

    LOOP AT lt_partner INTO DATA(ls_partner).
      IF ls_partner-Amount < 0.
        APPEND VALUE #( %tky = ls_partner-%tky ) TO failed-partner.
        APPEND VALUE #( %tky = ls_partner-%tky
                        %msg = new_message_with_text(
                          severity = if_abap_behv_message=>severity-error
                          text     = 'Amount must not be negative' )
                        %element-Amount = if_abap_behv=>mk-on ) TO reported-partner.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD submit.
    MODIFY ENTITIES OF ZI_PARTNER IN LOCAL MODE
      ENTITY Partner
        UPDATE FIELDS ( Status )
        WITH VALUE #( FOR key IN keys
                      ( %tky   = key-%tky
                        Status = 'Submitted' ) ).

    READ ENTITIES OF ZI_PARTNER IN LOCAL MODE
      ENTITY Partner
        ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_partner).

    result = VALUE #( FOR ls IN lt_partner
                      ( %tky   = ls-%tky
                        %param = ls ) ).
  ENDMETHOD.

ENDCLASS.