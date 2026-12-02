CLASS zcl_att_data_generator DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_att_data_generator IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
    DATA(course_abap) = CONV sysuuid_x16( 'A1000000000000000000000000000001' ).
    DATA(course_rap) = CONV sysuuid_x16( 'A1000000000000000000000000000002' ).
    DATA(student_ana) = CONV sysuuid_x16( 'B1000000000000000000000000000001' ).
    DATA(student_luis) = CONV sysuuid_x16( 'B1000000000000000000000000000002' ).
    DATA(student_marta) = CONV sysuuid_x16( 'B1000000000000000000000000000003' ).
    DATA(session_abap_1) = CONV sysuuid_x16( 'C1000000000000000000000000000001' ).
    DATA(session_abap_2) = CONV sysuuid_x16( 'C1000000000000000000000000000002' ).
    DATA(session_rap_1) = CONV sysuuid_x16( 'C1000000000000000000000000000003' ).

    DATA timestamp TYPE timestampl.
    GET TIME STAMP FIELD timestamp.

    DATA courses TYPE STANDARD TABLE OF zatt_course WITH EMPTY KEY.
    courses = VALUE #(
      ( course_uuid = course_abap
        course_code = 'ABAP-2027'
        title = 'Fundamentos de ABAP'
        description = 'Curso de introducción al desarrollo ABAP'
        start_date = '20270115'
        end_date = '20270228'
        instructor = 'Instructor Demo'
        max_participants = 20
        local_created_by = sy-uname
        local_created_at = timestamp
        local_last_changed_by = sy-uname
        local_last_changed_at = timestamp
        last_changed_at = timestamp )
      ( course_uuid = course_rap
        course_code = 'RAP-2027'
        title = 'Desarrollo con ABAP RAP'
        description = 'Aplicaciones transaccionales con RAP y Fiori Elements'
        start_date = '20270301'
        end_date = '20270415'
        instructor = 'Instructor Demo'
        max_participants = 15
        local_created_by = sy-uname
        local_created_at = timestamp
        local_last_changed_by = sy-uname
        local_last_changed_at = timestamp
        last_changed_at = timestamp ) ).

    DATA students TYPE STANDARD TABLE OF zatt_student WITH EMPTY KEY.
    students = VALUE #(
      ( student_uuid = student_ana
        student_number = 'ALU-001'
        first_name = 'Ana'
        last_name = 'García'
        email = 'ana.garcia@example.com'
        active = abap_true
        local_created_by = sy-uname
        local_created_at = timestamp
        local_last_changed_by = sy-uname
        local_last_changed_at = timestamp
        last_changed_at = timestamp )
      ( student_uuid = student_luis
        student_number = 'ALU-002'
        first_name = 'Luis'
        last_name = 'Martínez'
        email = 'luis.martinez@example.com'
        active = abap_true
        local_created_by = sy-uname
        local_created_at = timestamp
        local_last_changed_by = sy-uname
        local_last_changed_at = timestamp
        last_changed_at = timestamp )
      ( student_uuid = student_marta
        student_number = 'ALU-003'
        first_name = 'Marta'
        last_name = 'Sánchez'
        email = 'marta.sanchez@example.com'
        active = abap_true
        local_created_by = sy-uname
        local_created_at = timestamp
        local_last_changed_by = sy-uname
        local_last_changed_at = timestamp
        last_changed_at = timestamp ) ).

    DATA sessions TYPE STANDARD TABLE OF zatt_session WITH EMPTY KEY.
    sessions = VALUE #(
      ( session_uuid = session_abap_1 course_uuid = course_abap
        session_date = '20270115' start_time = '090000' end_time = '130000'
        topic = 'Introducción a ABAP' room = 'Aula 1'
        local_created_by = sy-uname local_created_at = timestamp
        local_last_changed_by = sy-uname local_last_changed_at = timestamp last_changed_at = timestamp )
      ( session_uuid = session_abap_2 course_uuid = course_abap
        session_date = '20270122' start_time = '090000' end_time = '130000'
        topic = 'Open SQL y diccionario ABAP' room = 'Aula 1'
        local_created_by = sy-uname local_created_at = timestamp
        local_last_changed_by = sy-uname local_last_changed_at = timestamp last_changed_at = timestamp )
      ( session_uuid = session_rap_1 course_uuid = course_rap
        session_date = '20270301' start_time = '090000' end_time = '140000'
        topic = 'Modelo de datos y behavior RAP' room = 'Aula 2'
        local_created_by = sy-uname local_created_at = timestamp
        local_last_changed_by = sy-uname local_last_changed_at = timestamp last_changed_at = timestamp ) ).

    DATA enrollments TYPE STANDARD TABLE OF zatt_enroll WITH EMPTY KEY.
    enrollments = VALUE #(
      ( enrollment_uuid = CONV sysuuid_x16( 'D1000000000000000000000000000001' ) course_uuid = course_abap student_uuid = student_ana
        enrollment_date = '20270105' status = 'A' local_created_by = sy-uname local_created_at = timestamp
        local_last_changed_by = sy-uname local_last_changed_at = timestamp last_changed_at = timestamp )
      ( enrollment_uuid = CONV sysuuid_x16( 'D1000000000000000000000000000002' ) course_uuid = course_abap student_uuid = student_luis
        enrollment_date = '20270106' status = 'A' local_created_by = sy-uname local_created_at = timestamp
        local_last_changed_by = sy-uname local_last_changed_at = timestamp last_changed_at = timestamp )
      ( enrollment_uuid = CONV sysuuid_x16( 'D1000000000000000000000000000003' ) course_uuid = course_rap student_uuid = student_ana
        enrollment_date = '20270215' status = 'A' local_created_by = sy-uname local_created_at = timestamp
        local_last_changed_by = sy-uname local_last_changed_at = timestamp last_changed_at = timestamp )
      ( enrollment_uuid = CONV sysuuid_x16( 'D1000000000000000000000000000004' ) course_uuid = course_rap student_uuid = student_marta
        enrollment_date = '20270216' status = 'A' local_created_by = sy-uname local_created_at = timestamp
        local_last_changed_by = sy-uname local_last_changed_at = timestamp last_changed_at = timestamp ) ).

    DATA attendances TYPE STANDARD TABLE OF zatt_attend WITH EMPTY KEY.
    attendances = VALUE #(
      ( attendance_uuid = CONV sysuuid_x16( 'E1000000000000000000000000000001' ) session_uuid = session_abap_1 student_uuid = student_ana
        attendance_status = 'P' remarks = 'Presente' local_created_by = sy-uname local_created_at = timestamp
        local_last_changed_by = sy-uname local_last_changed_at = timestamp last_changed_at = timestamp )
      ( attendance_uuid = CONV sysuuid_x16( 'E1000000000000000000000000000002' ) session_uuid = session_abap_1 student_uuid = student_luis
        attendance_status = 'L' remarks = 'Llegó con retraso' local_created_by = sy-uname local_created_at = timestamp
        local_last_changed_by = sy-uname local_last_changed_at = timestamp last_changed_at = timestamp )
      ( attendance_uuid = CONV sysuuid_x16( 'E1000000000000000000000000000003' ) session_uuid = session_abap_2 student_uuid = student_ana
        attendance_status = 'P' remarks = 'Presente' local_created_by = sy-uname local_created_at = timestamp
        local_last_changed_by = sy-uname local_last_changed_at = timestamp last_changed_at = timestamp )
      ( attendance_uuid = CONV sysuuid_x16( 'E1000000000000000000000000000004' ) session_uuid = session_abap_2 student_uuid = student_luis
        attendance_status = 'A' remarks = 'Ausente' local_created_by = sy-uname local_created_at = timestamp
        local_last_changed_by = sy-uname local_last_changed_at = timestamp last_changed_at = timestamp )
      ( attendance_uuid = CONV sysuuid_x16( 'E1000000000000000000000000000005' ) session_uuid = session_rap_1 student_uuid = student_ana
        attendance_status = 'P' remarks = 'Presente' local_created_by = sy-uname local_created_at = timestamp
        local_last_changed_by = sy-uname local_last_changed_at = timestamp last_changed_at = timestamp )
      ( attendance_uuid = CONV sysuuid_x16( 'E1000000000000000000000000000006' ) session_uuid = session_rap_1 student_uuid = student_marta
        attendance_status = 'P' remarks = 'Presente' local_created_by = sy-uname local_created_at = timestamp
        local_last_changed_by = sy-uname local_last_changed_at = timestamp last_changed_at = timestamp ) ).

    DELETE zatt_attend FROM TABLE @attendances.
    DELETE zatt_enroll FROM TABLE @enrollments.
    DELETE zatt_session FROM TABLE @sessions.
    DELETE zatt_course FROM TABLE @courses.
    DELETE zatt_student FROM TABLE @students.

    INSERT zatt_course FROM TABLE @courses.
    INSERT zatt_student FROM TABLE @students.
    INSERT zatt_session FROM TABLE @sessions.
    INSERT zatt_enroll FROM TABLE @enrollments.
    INSERT zatt_attend FROM TABLE @attendances.

    COMMIT WORK.

    out->write( |Datos de prueba generados: { lines( courses ) } cursos, { lines( students ) } alumnos, | &&
                |{ lines( sessions ) } sesiones, { lines( enrollments ) } matrículas y | &&
                |{ lines( attendances ) } asistencias.| ).
  ENDMETHOD.
ENDCLASS.
