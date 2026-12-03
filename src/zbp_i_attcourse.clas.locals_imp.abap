CLASS lhc_course DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR Course
      RESULT result.
    METHODS validateCourse FOR VALIDATE ON SAVE
      IMPORTING keys FOR Course~validateCourse.
ENDCLASS.

CLASS lhc_course IMPLEMENTATION.
  METHOD get_global_authorizations.
    result-%create = if_abap_behv=>auth-allowed.
    result-%update = if_abap_behv=>auth-allowed.
    result-%delete = if_abap_behv=>auth-allowed.
  ENDMETHOD.

  METHOD validateCourse.
    READ ENTITIES OF ZI_ATTCourse IN LOCAL MODE
      ENTITY Course
        FIELDS ( CourseCode Title StartDate EndDate )
        WITH CORRESPONDING #( keys )
      RESULT DATA(courses).

    LOOP AT courses INTO DATA(course).
      APPEND VALUE #( %tky = course-%tky
                      %state_area = 'VALIDATE_COURSE' )
        TO reported-course.

      DATA(invalid) = abap_false.

      IF course-CourseCode IS INITIAL.
        invalid = abap_true.
        APPEND VALUE #(
          %tky = course-%tky
          %state_area = 'VALIDATE_COURSE'
          %msg = new_message_with_text(
            severity = if_abap_behv_message=>severity-error
            text = 'Indica el código del curso' )
          %element-CourseCode = if_abap_behv=>mk-on )
          TO reported-course.
      ENDIF.

      IF course-Title IS INITIAL.
        invalid = abap_true.
        APPEND VALUE #(
          %tky = course-%tky
          %state_area = 'VALIDATE_COURSE'
          %msg = new_message_with_text(
            severity = if_abap_behv_message=>severity-error
            text = 'Indica el título del curso' )
          %element-Title = if_abap_behv=>mk-on )
          TO reported-course.
      ENDIF.

      IF course-StartDate IS INITIAL.
        invalid = abap_true.
        APPEND VALUE #(
          %tky = course-%tky
          %state_area = 'VALIDATE_COURSE'
          %msg = new_message_with_text(
            severity = if_abap_behv_message=>severity-error
            text = 'Indica la fecha inicial' )
          %element-StartDate = if_abap_behv=>mk-on )
          TO reported-course.
      ENDIF.

      IF course-EndDate IS INITIAL.
        invalid = abap_true.
        APPEND VALUE #(
          %tky = course-%tky
          %state_area = 'VALIDATE_COURSE'
          %msg = new_message_with_text(
            severity = if_abap_behv_message=>severity-error
            text = 'Indica la fecha final' )
          %element-EndDate = if_abap_behv=>mk-on )
          TO reported-course.
      ENDIF.

      IF course-StartDate IS NOT INITIAL
         AND course-EndDate IS NOT INITIAL
         AND course-EndDate < course-StartDate.
        invalid = abap_true.
        APPEND VALUE #(
          %tky = course-%tky
          %state_area = 'VALIDATE_COURSE'
          %msg = new_message_with_text(
            severity = if_abap_behv_message=>severity-error
            text = 'La fecha final no puede ser anterior a la fecha inicial' )
          %element-StartDate = if_abap_behv=>mk-on
          %element-EndDate = if_abap_behv=>mk-on )
          TO reported-course.
      ENDIF.

      IF invalid = abap_true.
        APPEND VALUE #( %tky = course-%tky ) TO failed-course.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.
ENDCLASS.
