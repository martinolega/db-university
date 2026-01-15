-- JOIN --
    -- 1. Selezionare tutti gli studenti iscritti al Corso di Laurea in Economia
    SELECT `students`.*
    FROM `students`
    INNER JOIN `degrees`
    ON `degrees`.`id` = `students`.`degree_id`
    WHERE `degrees`.`name` = "Corso di Laurea in Economia"
    -- 2. Selezionare tutti i Corsi di Laurea Magistrale del Dipartimento di Neuroscienze
    SELECT `degrees`.*
    FROM `departments`
    INNER JOIN `degrees`
    ON `degrees`.`department_id` = `departments`.`id`
    WHERE `degrees`.`level` = "magistrale"
    -- 3. Selezionare tutti i corsi in cui insegna Fulvio Amato (id=44)
    SELECT `courses`.*
    FROM `teachers`
    INNER JOIN `course_teacher`
    ON `teachers`.`id` = `course_teacher`.`teacher_id`
    INNER JOIN `courses`
    ON `courses`.`id` = `course_teacher`.`course_id`
    WHERE `teachers`.`id` = 44
    -- 4. Selezionare tutti gli studenti con i dati relativi al corso di laurea a cui sono iscritti e il relativo dipartimento, in ordine alfabetico per cognome e nome
    SELECT `students`.`id`, `students`.`name`, `students`.`surname`, `degrees`.*, `departments`.*
    FROM `students`
    INNER JOIN `degrees`
    ON `degrees`.`id` = `students`.`degree_id`
    INNER JOIN `departments`
    ON `departments`.`id` = `degrees`.`department_id`
    ORDER BY `students`.`surname` ASC, `students`.`name` ASC
    -- 5. Selezionare tutti i corsi di laurea con i relativi corsi e insegnanti
    SELECT `degrees`.`name` AS `degree_name`, `courses`.`name` AS `course_name`, `teachers`.`name` AS `teacher_name`, `teachers`.`surname` AS `teacher_surname`
    FROM `courses`
    INNER JOIN `degrees`
    ON `degrees`.`id` = `courses`.`degree_id`
    INNER JOIN `course_teacher`
    ON `courses`.`id` = `course_teacher`.`course_id`
    INNER JOIN `teachers`
    ON `teachers`.`id` = `course_teacher`.`teacher_id`
    ORDER BY `degrees`.`name` ASC, `degree_name`, `courses`.`name` ASC
    -- 6. Selezionare tutti i docenti che insegnano nel Dipartimento di Matematica (54)
    SELECT DISTINCT `teachers`.`id`, `teachers`.`name`, `teachers`.`surname`
    FROM `departments`
    INNER JOIN `degrees`
    ON `departments`.`id` = `degrees`.`department_id`
    INNER JOIN `courses`
    ON `degrees`.`id` = `courses`.`degree_id`
    INNER JOIN `course_teacher`
    ON `courses`.`id` = `course_teacher`.`course_id`
    INNER JOIN `teachers`
    ON `teachers`.`id` = `course_teacher`.`teacher_id`
    WHERE `departments`.`name` = "Dipartimento di Matematica"
    ORDER BY `teachers`.`surname`
    -- 7. BONUS: Selezionare per ogni studente quanti tentativi d’esame ha sostenuto per superare ciascuno dei suoi esami
    SELECT `students`.`id` AS `student_id`, `students`.`name` AS `student_name`, `students`.`surname` AS `student_surname`, `courses`.`id` AS `course_id`, `courses`.`name` AS `course_name`, COUNT(`exam_student`.`exam_id`) AS `exam_attemps`
    FROM `students`
    INNER JOIN `exam_student`
    ON `students`.`id` = `exam_student`.`student_id`
    INNER JOIN `exams`
    ON `exams`.`id` = `exam_student`.`exam_id`
    INNER JOIN `courses`
    ON `courses`.`id` = `exams`.`course_id`
    GROUP BY `students`.`id`, `courses`.`id`