CLASS ZBP_SERVICEREQUEST DEFINITION
  PUBLIC
  ABSTRACT
  FINAL
  FOR BEHAVIOR OF ZI_SERVICEREQUEST.
ENDCLASS.

CLASS ZBP_SERVICEREQUEST IMPLEMENTATION.
ENDCLASS.

CLASS lhc_ServiceRequest DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS:
      setInitialStatus FOR DETERMINE ON MODIFY
        IMPORTING keys FOR ServiceRequest~setInitialStatus,
      validateAmount FOR VALIDATE ON SAVE
        IMPORTING keys FOR ServiceRequest~validateAmount,
      submit FOR MODIFY
        IMPORTING keys FOR ACTION ServiceRequest~submit RESULT result.
ENDCLASS.

CLASS lhc_ServiceRequest IMPLEMENTATION.

  METHOD setInitialStatus.
    READ ENTITIES OF ZI_SERVICEREQUEST IN LOCAL MODE
      ENTITY ServiceRequest
        FIELDS ( Status )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_servicerequest).

    DELETE lt_servicerequest WHERE Status IS NOT INITIAL.
    CHECK lt_servicerequest IS NOT INITIAL.

    MODIFY ENTITIES OF ZI_SERVICEREQUEST IN LOCAL MODE
      ENTITY ServiceRequest
        UPDATE FIELDS ( Status )
        WITH VALUE #( FOR ls IN lt_servicerequest
                      ( %tky   = ls-%tky
                        Status = 'Open' ) ).
  ENDMETHOD.

  METHOD validateAmount.
    READ ENTITIES OF ZI_SERVICEREQUEST IN LOCAL MODE
      ENTITY ServiceRequest
        FIELDS ( Amount )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_servicerequest).

    LOOP AT lt_servicerequest INTO DATA(ls_servicerequest).
      IF ls_servicerequest-Amount < 0.
        APPEND VALUE #( %tky = ls_servicerequest-%tky ) TO failed-servicerequest.
        APPEND VALUE #( %tky = ls_servicerequest-%tky
                        %msg = new_message_with_text(
                          severity = if_abap_behv_message=>severity-error
                          text     = 'Amount must not be negative' )
                        %element-Amount = if_abap_behv=>mk-on ) TO reported-servicerequest.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD submit.
    MODIFY ENTITIES OF ZI_SERVICEREQUEST IN LOCAL MODE
      ENTITY ServiceRequest
        UPDATE FIELDS ( Status )
        WITH VALUE #( FOR key IN keys
                      ( %tky   = key-%tky
                        Status = 'Submitted' ) ).

    READ ENTITIES OF ZI_SERVICEREQUEST IN LOCAL MODE
      ENTITY ServiceRequest
        ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_servicerequest).

    result = VALUE #( FOR ls IN lt_servicerequest
                      ( %tky   = ls-%tky
                        %param = ls ) ).
  ENDMETHOD.

ENDCLASS.