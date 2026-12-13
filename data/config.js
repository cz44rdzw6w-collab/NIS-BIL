/*
 * Платформа баптаулары.
 *
 * teacherSheetUrl: мұғалімнің Google Sheets скриптінің сілтемесі (Apps Script → Deploy → Web app).
 * Сілтеме https://script.google.com/macros/s/.../exec түрінде болады.
 * Орнату нұсқаулығы: teacher/README.md
 *
 * supabaseUrl / supabaseKey / supabaseTable: Supabase дерекқоры.
 * Нәтижелер AI-Зертхананың кестесінен БӨЛЕК, `nis_bil_results` кестесіне жазылады.
 * Кесте құру SQL-і: supabase/schema.sql.
 * Тек publishable (anon) кілтін жазыңыз. secret/service_role кілтін ЕШҚАШАН жазбаңыз.
 *
 * Екеуі де бос тұрса, «Мұғалімге жіберу» мүмкіндігі сайтта көрінбейді.
 */
window.APP_CONFIG = {
  teacherSheetUrl: "",

  supabaseUrl: "https://ojwwbdalfdvtsomjrlbo.supabase.co",
  supabaseKey: "sb_publishable_y17fHuW7C6Vtvq9x_3svlA_MTJDoUiI",
  supabaseTable: "nis_bil_results",
};
