CLASS lhc_animais DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PUBLIC SECTION.
    CLASS-DATA t_zanimal_fbs TYPE STANDARD TABLE OF zanimal_fbs.

  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR animais RESULT result.

    METHODS create FOR MODIFY
      IMPORTING entities FOR CREATE animais.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE animais.

    METHODS delete FOR MODIFY
      IMPORTING keys FOR DELETE animais.

    METHODS read FOR READ
      IMPORTING keys FOR READ animais RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK animais.

ENDCLASS.

CLASS lhc_animais IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD create.

    IF entities IS NOT INITIAL.

      SELECT SINGLE MAX( id ) FROM zanimal_fbs INTO @DATA(lv_max_id).

      LOOP AT entities INTO DATA(ls_entity).

        IF ls_entity-%data-Sexo <> 'M' AND ls_entity-%data-Sexo <> 'F'.
          APPEND VALUE #( %cid = ls_entity-%cid ) TO failed-animais.
          APPEND VALUE #( %cid = ls_entity-%cid %msg = new_message_with_text(
                     severity = if_abap_behv_message=>severity-error
                     text     = 'Inválido. Utilize M (Masculino) ou F (Feminino).'
                   )

          ) TO reported-animais.
          CONTINUE.
        ENDIF.

        lv_max_id += 1.
        ls_entity-%data-id = lv_max_id.
        INSERT CORRESPONDING #( ls_entity-%data ) INTO TABLE t_zanimal_fbs.

      ENDLOOP.

    ENDIF.

  ENDMETHOD.

  METHOD update.

    LOOP AT entities INTO DATA(ls_entity).

      DATA(ls_animal) =
        CORRESPONDING ztanimal_w( ls_entity-%data ).
      MODIFY zanimal_fbs FROM @ls_animal.

    ENDLOOP.

  ENDMETHOD.

  METHOD delete.

    LOOP AT keys INTO DATA(ls_key).
      DELETE FROM zanimal_fbs
      WHERE id = @ls_key-id.
    ENDLOOP.

  ENDMETHOD.

  METHOD read.

    SELECT *
    FROM zanimal_fbs
    FOR ALL ENTRIES IN @keys
    WHERE id EQ @keys-id
    INTO CORRESPONDING FIELDS OF TABLE @result.

  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_ZI_ANIMAL_FBS DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_ZI_ANIMAL_FBS IMPLEMENTATION.

  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.
    INSERT zanimal_fbs FROM TABLE @lhc_animais=>t_zanimal_fbs.
  ENDMETHOD.

  METHOD cleanup.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
