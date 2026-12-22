@echo off
rem Saves T. Madas's booklets from madasmaths.com for personal use. Please do not share or re-upload them.
cd /d "%~dp0"
if not exist "Madas booklets" mkdir "Madas booklets"
cd "Madas booklets"
echo 1 of 274: basic_skills
if not exist "basic_skills.pdf" curl -fsSL -o "basic_skills.pdf" "https://www.madasmaths.com/archive/maths_booklets/elementary_topics/basic_skills.pdf" && timeout /t 1 /nobreak >nul
echo 2 of 274: basic_skills_student_version
if not exist "basic_skills_student_version.pdf" curl -fsSL -o "basic_skills_student_version.pdf" "https://www.madasmaths.com/archive/maths_booklets/elementary_topics/basic_skills_student_version.pdf" && timeout /t 1 /nobreak >nul
echo 3 of 274: indices_practice
if not exist "indices_practice.pdf" curl -fsSL -o "indices_practice.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/indices_practice.pdf" && timeout /t 1 /nobreak >nul
echo 4 of 274: indices_practice_student_version
if not exist "indices_practice_student_version.pdf" curl -fsSL -o "indices_practice_student_version.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/indices_practice_student_version.pdf" && timeout /t 1 /nobreak >nul
echo 5 of 274: indices_exam_questions
if not exist "indices_exam_questions.pdf" curl -fsSL -o "indices_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/indices_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 6 of 274: surds
if not exist "surds.pdf" curl -fsSL -o "surds.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/surds.pdf" && timeout /t 1 /nobreak >nul
echo 7 of 274: surds_student_version
if not exist "surds_student_version.pdf" curl -fsSL -o "surds_student_version.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/surds_student_version.pdf" && timeout /t 1 /nobreak >nul
echo 8 of 274: surd_exam_questions
if not exist "surd_exam_questions.pdf" curl -fsSL -o "surd_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/surd_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 9 of 274: algebraic_fractions
if not exist "algebraic_fractions.pdf" curl -fsSL -o "algebraic_fractions.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/algebraic_fractions.pdf" && timeout /t 1 /nobreak >nul
echo 10 of 274: algebraic_fractions_exam_questions
if not exist "algebraic_fractions_exam_questions.pdf" curl -fsSL -o "algebraic_fractions_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/algebraic_fractions_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 11 of 274: identities
if not exist "identities.pdf" curl -fsSL -o "identities.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/identities.pdf" && timeout /t 1 /nobreak >nul
echo 12 of 274: quadratics
if not exist "quadratics.pdf" curl -fsSL -o "quadratics.pdf" "https://www.madasmaths.com/archive/maths_booklets/elementary_topics/quadratics.pdf" && timeout /t 1 /nobreak >nul
echo 13 of 274: quadratic_sketching
if not exist "quadratic_sketching.pdf" curl -fsSL -o "quadratic_sketching.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/quadratic_sketching.pdf" && timeout /t 1 /nobreak >nul
echo 14 of 274: quadratics_exam_questions
if not exist "quadratics_exam_questions.pdf" curl -fsSL -o "quadratics_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/quadratics_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 15 of 274: discriminant_practice
if not exist "discriminant_practice.pdf" curl -fsSL -o "discriminant_practice.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/discriminant_practice.pdf" && timeout /t 1 /nobreak >nul
echo 16 of 274: discriminant_exam_questions
if not exist "discriminant_exam_questions.pdf" curl -fsSL -o "discriminant_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/discriminant_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 17 of 274: equations_basic_techniques
if not exist "equations_basic_techniques.pdf" curl -fsSL -o "equations_basic_techniques.pdf" "https://www.madasmaths.com/archive/maths_booklets/elementary_topics/equations_basic_techniques.pdf" && timeout /t 1 /nobreak >nul
echo 18 of 274: equations_exam_questions_i
if not exist "equations_exam_questions_i.pdf" curl -fsSL -o "equations_exam_questions_i.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/equations_exam_questions_i.pdf" && timeout /t 1 /nobreak >nul
echo 19 of 274: inequalities_basic_practice
if not exist "inequalities_basic_practice.pdf" curl -fsSL -o "inequalities_basic_practice.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/inequalities_basic_practice.pdf" && timeout /t 1 /nobreak >nul
echo 20 of 274: inequalities_exam_questions
if not exist "inequalities_exam_questions.pdf" curl -fsSL -o "inequalities_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/inequalities_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 21 of 274: inequalities
if not exist "inequalities.pdf" curl -fsSL -o "inequalities.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/various/inequalities.pdf" && timeout /t 1 /nobreak >nul
echo 22 of 274: equations_advanced_skills
if not exist "equations_advanced_skills.pdf" curl -fsSL -o "equations_advanced_skills.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/various/equations_advanced_skills.pdf" && timeout /t 1 /nobreak >nul
echo 23 of 274: polynomials_practice_intro
if not exist "polynomials_practice_intro.pdf" curl -fsSL -o "polynomials_practice_intro.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/polynomials_practice_intro.pdf" && timeout /t 1 /nobreak >nul
echo 24 of 274: polynomials_exam_questions_intro
if not exist "polynomials_exam_questions_intro.pdf" curl -fsSL -o "polynomials_exam_questions_intro.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/polynomials_exam_questions_intro.pdf" && timeout /t 1 /nobreak >nul
echo 25 of 274: cubics_exam_questions
if not exist "cubics_exam_questions.pdf" curl -fsSL -o "cubics_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/cubics_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 26 of 274: polynomials
if not exist "polynomials.pdf" curl -fsSL -o "polynomials.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/various/polynomials.pdf" && timeout /t 1 /nobreak >nul
echo 27 of 274: line_coordinate_geometry_practice
if not exist "line_coordinate_geometry_practice.pdf" curl -fsSL -o "line_coordinate_geometry_practice.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/line_coordinate_geometry_practice.pdf" && timeout /t 1 /nobreak >nul
echo 28 of 274: line_coordinate_geometry_exam_questions
if not exist "line_coordinate_geometry_exam_questions.pdf" curl -fsSL -o "line_coordinate_geometry_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/line_coordinate_geometry_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 29 of 274: circle_coordinate_geometry_exam_questions
if not exist "circle_coordinate_geometry_exam_questions.pdf" curl -fsSL -o "circle_coordinate_geometry_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/circle_coordinate_geometry_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 30 of 274: cubic_sketching
if not exist "cubic_sketching.pdf" curl -fsSL -o "cubic_sketching.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/cubic_sketching.pdf" && timeout /t 1 /nobreak >nul
echo 31 of 274: reciprocal_functions
if not exist "reciprocal_functions.pdf" curl -fsSL -o "reciprocal_functions.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/reciprocal_functions.pdf" && timeout /t 1 /nobreak >nul
echo 32 of 274: transformations_of_graphs_practice
if not exist "transformations_of_graphs_practice.pdf" curl -fsSL -o "transformations_of_graphs_practice.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/various/transformations_of_graphs_practice.pdf" && timeout /t 1 /nobreak >nul
echo 33 of 274: transformations_of_graphs_practice_student_version
if not exist "transformations_of_graphs_practice_student_version.pdf" curl -fsSL -o "transformations_of_graphs_practice_student_version.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/various/transformations_of_graphs_practice_student_version.pdf" && timeout /t 1 /nobreak >nul
echo 34 of 274: transformations_of_graphs_exam_questions
if not exist "transformations_of_graphs_exam_questions.pdf" curl -fsSL -o "transformations_of_graphs_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/various/transformations_of_graphs_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 35 of 274: curve_sketching_exam_questions
if not exist "curve_sketching_exam_questions.pdf" curl -fsSL -o "curve_sketching_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/various/curve_sketching_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 36 of 274: function_practice
if not exist "function_practice.pdf" curl -fsSL -o "function_practice.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/various/function_practice.pdf" && timeout /t 1 /nobreak >nul
echo 37 of 274: function_exam_questions
if not exist "function_exam_questions.pdf" curl -fsSL -o "function_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/various/function_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 38 of 274: modulus_function_practice
if not exist "modulus_function_practice.pdf" curl -fsSL -o "modulus_function_practice.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/various/modulus_function_practice.pdf" && timeout /t 1 /nobreak >nul
echo 39 of 274: modulus_function_exam_questions
if not exist "modulus_function_exam_questions.pdf" curl -fsSL -o "modulus_function_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/various/modulus_function_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 40 of 274: arithmetic_series_exam_questions
if not exist "arithmetic_series_exam_questions.pdf" curl -fsSL -o "arithmetic_series_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/arithmetic_series_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 41 of 274: arithmetic_series_worded_questions
if not exist "arithmetic_series_worded_questions.pdf" curl -fsSL -o "arithmetic_series_worded_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/arithmetic_series_worded_questions.pdf" && timeout /t 1 /nobreak >nul
echo 42 of 274: geometric_series
if not exist "geometric_series.pdf" curl -fsSL -o "geometric_series.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/geometric_series.pdf" && timeout /t 1 /nobreak >nul
echo 43 of 274: geometric_series_worded_questions
if not exist "geometric_series_worded_questions.pdf" curl -fsSL -o "geometric_series_worded_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/geometric_series_worded_questions.pdf" && timeout /t 1 /nobreak >nul
echo 44 of 274: recurrence_relations
if not exist "recurrence_relations.pdf" curl -fsSL -o "recurrence_relations.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/recurrence_relations.pdf" && timeout /t 1 /nobreak >nul
echo 45 of 274: series_mixed_exam_questions
if not exist "series_mixed_exam_questions.pdf" curl -fsSL -o "series_mixed_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/series_mixed_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 46 of 274: binomial_expansions_practice
if not exist "binomial_expansions_practice.pdf" curl -fsSL -o "binomial_expansions_practice.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/binomial_expansions_practice.pdf" && timeout /t 1 /nobreak >nul
echo 47 of 274: binomial_expansions_exam_questions
if not exist "binomial_expansions_exam_questions.pdf" curl -fsSL -o "binomial_expansions_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/binomial_expansions_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 48 of 274: binomial_series_expansions_practice
if not exist "binomial_series_expansions_practice.pdf" curl -fsSL -o "binomial_series_expansions_practice.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/various/binomial_series_expansions_practice.pdf" && timeout /t 1 /nobreak >nul
echo 49 of 274: binomial_series_expansions_exam_questions
if not exist "binomial_series_expansions_exam_questions.pdf" curl -fsSL -o "binomial_series_expansions_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/various/binomial_series_expansions_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 50 of 274: logarithms_practice
if not exist "logarithms_practice.pdf" curl -fsSL -o "logarithms_practice.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/logarithms_practice.pdf" && timeout /t 1 /nobreak >nul
echo 51 of 274: logarithms_exam_questions
if not exist "logarithms_exam_questions.pdf" curl -fsSL -o "logarithms_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/logarithms_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 52 of 274: exponentials_logarithms_practice
if not exist "exponentials_logarithms_practice.pdf" curl -fsSL -o "exponentials_logarithms_practice.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/various/exponentials_logarithms_practice.pdf" && timeout /t 1 /nobreak >nul
echo 53 of 274: exponentials_logarithms_exam_questions
if not exist "exponentials_logarithms_exam_questions.pdf" curl -fsSL -o "exponentials_logarithms_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/various/exponentials_logarithms_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 54 of 274: linearization_of_graphs
if not exist "linearization_of_graphs.pdf" curl -fsSL -o "linearization_of_graphs.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/various/linearization_of_graphs.pdf" && timeout /t 1 /nobreak >nul
echo 55 of 274: trigonometric_graphs
if not exist "trigonometric_graphs.pdf" curl -fsSL -o "trigonometric_graphs.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/trigonometry/trigonometric_graphs.pdf" && timeout /t 1 /nobreak >nul
echo 56 of 274: trigonometric_equations_introduction
if not exist "trigonometric_equations_introduction.pdf" curl -fsSL -o "trigonometric_equations_introduction.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/trigonometry/trigonometric_equations_introduction.pdf" && timeout /t 1 /nobreak >nul
echo 57 of 274: trigonometry_introduction_exam_equations
if not exist "trigonometry_introduction_exam_equations.pdf" curl -fsSL -o "trigonometry_introduction_exam_equations.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/trigonometry/trigonometry_introduction_exam_equations.pdf" && timeout /t 1 /nobreak >nul
echo 58 of 274: trigonometric_equations
if not exist "trigonometric_equations.pdf" curl -fsSL -o "trigonometric_equations.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/trigonometry/trigonometric_equations.pdf" && timeout /t 1 /nobreak >nul
echo 59 of 274: trigonometry_minor_trig_ratios
if not exist "trigonometry_minor_trig_ratios.pdf" curl -fsSL -o "trigonometry_minor_trig_ratios.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/trigonometry/trigonometry_minor_trig_ratios.pdf" && timeout /t 1 /nobreak >nul
echo 60 of 274: trigonometry_pythagorean_identities
if not exist "trigonometry_pythagorean_identities.pdf" curl -fsSL -o "trigonometry_pythagorean_identities.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/trigonometry/trigonometry_pythagorean_identities.pdf" && timeout /t 1 /nobreak >nul
echo 61 of 274: trigonometry_compound_angle_identities
if not exist "trigonometry_compound_angle_identities.pdf" curl -fsSL -o "trigonometry_compound_angle_identities.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/trigonometry/trigonometry_compound_angle_identities.pdf" && timeout /t 1 /nobreak >nul
echo 62 of 274: trigonometry_double_angle_identities
if not exist "trigonometry_double_angle_identities.pdf" curl -fsSL -o "trigonometry_double_angle_identities.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/trigonometry/trigonometry_double_angle_identities.pdf" && timeout /t 1 /nobreak >nul
echo 63 of 274: trigonometry_r_transformations
if not exist "trigonometry_r_transformations.pdf" curl -fsSL -o "trigonometry_r_transformations.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/trigonometry/trigonometry_r_transformations.pdf" && timeout /t 1 /nobreak >nul
echo 64 of 274: trigonometric_identities_with_solutions
if not exist "trigonometric_identities_with_solutions.pdf" curl -fsSL -o "trigonometric_identities_with_solutions.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/trigonometry/trigonometric_identities_with_solutions.pdf" && timeout /t 1 /nobreak >nul
echo 65 of 274: trigonometric_inverse_functions
if not exist "trigonometric_inverse_functions.pdf" curl -fsSL -o "trigonometric_inverse_functions.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/trigonometry/trigonometric_inverse_functions.pdf" && timeout /t 1 /nobreak >nul
echo 66 of 274: trigonometric_general_solutions
if not exist "trigonometric_general_solutions.pdf" curl -fsSL -o "trigonometric_general_solutions.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/trigonometry/trigonometric_general_solutions.pdf" && timeout /t 1 /nobreak >nul
echo 67 of 274: trigonometry_exam_questions
if not exist "trigonometry_exam_questions.pdf" curl -fsSL -o "trigonometry_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/trigonometry/trigonometry_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 68 of 274: differentiation_from_first_principles
if not exist "differentiation_from_first_principles.pdf" curl -fsSL -o "differentiation_from_first_principles.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/various/differentiation_from_first_principles.pdf" && timeout /t 1 /nobreak >nul
echo 69 of 274: differentiation_practice_i
if not exist "differentiation_practice_i.pdf" curl -fsSL -o "differentiation_practice_i.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/calculus/differentiation_practice_i.pdf" && timeout /t 1 /nobreak >nul
echo 70 of 274: calculus_introduction_exam_questions
if not exist "calculus_introduction_exam_questions.pdf" curl -fsSL -o "calculus_introduction_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/calculus/calculus_introduction_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 71 of 274: differentiation_optimization_problems
if not exist "differentiation_optimization_problems.pdf" curl -fsSL -o "differentiation_optimization_problems.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/calculus/differentiation_optimization_problems.pdf" && timeout /t 1 /nobreak >nul
echo 72 of 274: differentiation_practice_ii
if not exist "differentiation_practice_ii.pdf" curl -fsSL -o "differentiation_practice_ii.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/various/differentiation_practice_ii.pdf" && timeout /t 1 /nobreak >nul
echo 73 of 274: differentiation_practice_ii_student_version
if not exist "differentiation_practice_ii_student_version.pdf" curl -fsSL -o "differentiation_practice_ii_student_version.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/various/differentiation_practice_ii_student_version.pdf" && timeout /t 1 /nobreak >nul
echo 74 of 274: differentiation_practice_ii_exam_questions
if not exist "differentiation_practice_ii_exam_questions.pdf" curl -fsSL -o "differentiation_practice_ii_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/various/differentiation_practice_ii_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 75 of 274: differentiation_ii_exam_questions
if not exist "differentiation_ii_exam_questions.pdf" curl -fsSL -o "differentiation_ii_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/various/differentiation_ii_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 76 of 274: implicit_differentiation
if not exist "implicit_differentiation.pdf" curl -fsSL -o "implicit_differentiation.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/various/implicit_differentiation.pdf" && timeout /t 1 /nobreak >nul
echo 77 of 274: implicit_equations_exam_questions
if not exist "implicit_equations_exam_questions.pdf" curl -fsSL -o "implicit_equations_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/various/implicit_equations_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 78 of 274: related_rates_of_change
if not exist "related_rates_of_change.pdf" curl -fsSL -o "related_rates_of_change.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/various/related_rates_of_change.pdf" && timeout /t 1 /nobreak >nul
echo 79 of 274: integration_intro
if not exist "integration_intro.pdf" curl -fsSL -o "integration_intro.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/calculus/integration_intro.pdf" && timeout /t 1 /nobreak >nul
echo 80 of 274: integration_areas_intro
if not exist "integration_areas_intro.pdf" curl -fsSL -o "integration_areas_intro.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/calculus/integration_areas_intro.pdf" && timeout /t 1 /nobreak >nul
echo 81 of 274: integration_basics
if not exist "integration_basics.pdf" curl -fsSL -o "integration_basics.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/integration/integration_basics.pdf" && timeout /t 1 /nobreak >nul
echo 82 of 274: integration_basics_student_version
if not exist "integration_basics_student_version.pdf" curl -fsSL -o "integration_basics_student_version.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/integration/integration_basics_student_version.pdf" && timeout /t 1 /nobreak >nul
echo 83 of 274: integration_by_reverse_chain_rule
if not exist "integration_by_reverse_chain_rule.pdf" curl -fsSL -o "integration_by_reverse_chain_rule.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/integration/integration_by_reverse_chain_rule.pdf" && timeout /t 1 /nobreak >nul
echo 84 of 274: integration_by_reverse_chain_rule_student_version
if not exist "integration_by_reverse_chain_rule_student_version.pdf" curl -fsSL -o "integration_by_reverse_chain_rule_student_version.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/integration/integration_by_reverse_chain_rule_student_version.pdf" && timeout /t 1 /nobreak >nul
echo 85 of 274: integration_by_trigonometric_identities
if not exist "integration_by_trigonometric_identities.pdf" curl -fsSL -o "integration_by_trigonometric_identities.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/integration/integration_by_trigonometric_identities.pdf" && timeout /t 1 /nobreak >nul
echo 86 of 274: integration_by_trigonometric_identities_student_version
if not exist "integration_by_trigonometric_identities_student_version.pdf" curl -fsSL -o "integration_by_trigonometric_identities_student_version.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/integration/integration_by_trigonometric_identities_student_version.pdf" && timeout /t 1 /nobreak >nul
echo 87 of 274: integration_partial_fractions
if not exist "integration_partial_fractions.pdf" curl -fsSL -o "integration_partial_fractions.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/integration/integration_partial_fractions.pdf" && timeout /t 1 /nobreak >nul
echo 88 of 274: integration_partial_fractions_student_version
if not exist "integration_partial_fractions_student_version.pdf" curl -fsSL -o "integration_partial_fractions_student_version.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/integration/integration_partial_fractions_student_version.pdf" && timeout /t 1 /nobreak >nul
echo 89 of 274: integration_by_substitution
if not exist "integration_by_substitution.pdf" curl -fsSL -o "integration_by_substitution.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/integration/integration_by_substitution.pdf" && timeout /t 1 /nobreak >nul
echo 90 of 274: integration_by_substitution_student_version
if not exist "integration_by_substitution_student_version.pdf" curl -fsSL -o "integration_by_substitution_student_version.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/integration/integration_by_substitution_student_version.pdf" && timeout /t 1 /nobreak >nul
echo 91 of 274: integration_by_parts
if not exist "integration_by_parts.pdf" curl -fsSL -o "integration_by_parts.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/integration/integration_by_parts.pdf" && timeout /t 1 /nobreak >nul
echo 92 of 274: integration_by_parts_student_version
if not exist "integration_by_parts_student_version.pdf" curl -fsSL -o "integration_by_parts_student_version.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/integration/integration_by_parts_student_version.pdf" && timeout /t 1 /nobreak >nul
echo 93 of 274: integration_by_a_special_manipulation
if not exist "integration_by_a_special_manipulation.pdf" curl -fsSL -o "integration_by_a_special_manipulation.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/integration/integration_by_a_special_manipulation.pdf" && timeout /t 1 /nobreak >nul
echo 94 of 274: integration_by_a_special_manipulation_student_version
if not exist "integration_by_a_special_manipulation_student_version.pdf" curl -fsSL -o "integration_by_a_special_manipulation_student_version.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/integration/integration_by_a_special_manipulation_student_version.pdf" && timeout /t 1 /nobreak >nul
echo 95 of 274: integration_indefinite_mix
if not exist "integration_indefinite_mix.pdf" curl -fsSL -o "integration_indefinite_mix.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/integration/integration_indefinite_mix.pdf" && timeout /t 1 /nobreak >nul
echo 96 of 274: integration_indefinite_mix_student_version
if not exist "integration_indefinite_mix_student_version.pdf" curl -fsSL -o "integration_indefinite_mix_student_version.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/integration/integration_indefinite_mix_student_version.pdf" && timeout /t 1 /nobreak >nul
echo 97 of 274: integration_indefinite_mix_student_version_condense
if not exist "integration_indefinite_mix_student_version_condense.pdf" curl -fsSL -o "integration_indefinite_mix_student_version_condense.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/integration/integration_indefinite_mix_student_version_condense.pdf" && timeout /t 1 /nobreak >nul
echo 98 of 274: integration_areas
if not exist "integration_areas.pdf" curl -fsSL -o "integration_areas.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/integration/integration_areas.pdf" && timeout /t 1 /nobreak >nul
echo 99 of 274: integration_structured_exam_questions_part_i
if not exist "integration_structured_exam_questions_part_i.pdf" curl -fsSL -o "integration_structured_exam_questions_part_i.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/integration/integration_structured_exam_questions_part_i.pdf" && timeout /t 1 /nobreak >nul
echo 100 of 274: odes_separable_no_context
if not exist "odes_separable_no_context.pdf" curl -fsSL -o "odes_separable_no_context.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/integration/odes_separable_no_context.pdf" && timeout /t 1 /nobreak >nul
echo 101 of 274: odes_context_modelling
if not exist "odes_context_modelling.pdf" curl -fsSL -o "odes_context_modelling.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/integration/odes_context_modelling.pdf" && timeout /t 1 /nobreak >nul
echo 102 of 274: parametric_equations
if not exist "parametric_equations.pdf" curl -fsSL -o "parametric_equations.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/various/parametric_equations.pdf" && timeout /t 1 /nobreak >nul
echo 103 of 274: parametric_equations_exam_questions
if not exist "parametric_equations_exam_questions.pdf" curl -fsSL -o "parametric_equations_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/various/parametric_equations_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 104 of 274: parametric_integration_exam_questions
if not exist "parametric_integration_exam_questions.pdf" curl -fsSL -o "parametric_integration_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/integration/parametric_integration_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 105 of 274: numerical_solutions_of_equations
if not exist "numerical_solutions_of_equations.pdf" curl -fsSL -o "numerical_solutions_of_equations.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/various/numerical_solutions_of_equations.pdf" && timeout /t 1 /nobreak >nul
echo 106 of 274: integration_numerical
if not exist "integration_numerical.pdf" curl -fsSL -o "integration_numerical.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/integration/integration_numerical.pdf" && timeout /t 1 /nobreak >nul
echo 107 of 274: vector_algebra_introduction
if not exist "vector_algebra_introduction.pdf" curl -fsSL -o "vector_algebra_introduction.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/vector_algebra_introduction.pdf" && timeout /t 1 /nobreak >nul
echo 108 of 274: proof_general
if not exist "proof_general.pdf" curl -fsSL -o "proof_general.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/various/proof_general.pdf" && timeout /t 1 /nobreak >nul
echo 109 of 274: practical_arithmetic_problem_solving
if not exist "practical_arithmetic_problem_solving.pdf" curl -fsSL -o "practical_arithmetic_problem_solving.pdf" "https://www.madasmaths.com/archive/maths_booklets/elementary_topics/practical_arithmetic_problem_solving.pdf" && timeout /t 1 /nobreak >nul
echo 110 of 274: geometric_mensuration
if not exist "geometric_mensuration.pdf" curl -fsSL -o "geometric_mensuration.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/geometric_mensuration.pdf" && timeout /t 1 /nobreak >nul
echo 111 of 274: 3d_geometric_mensuration
if not exist "3d_geometric_mensuration.pdf" curl -fsSL -o "3d_geometric_mensuration.pdf" "https://www.madasmaths.com/archive/maths_booklets/basic_topics/various/3d_geometric_mensuration.pdf" && timeout /t 1 /nobreak >nul
echo 112 of 274: data_analysis
if not exist "data_analysis.pdf" curl -fsSL -o "data_analysis.pdf" "https://www.madasmaths.com/archive/maths_booklets/statistics/data_analysis.pdf" && timeout /t 1 /nobreak >nul
echo 113 of 274: data_analysis_exam_questions
if not exist "data_analysis_exam_questions.pdf" curl -fsSL -o "data_analysis_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/statistics/data_analysis_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 114 of 274: correlation_and_regression
if not exist "correlation_and_regression.pdf" curl -fsSL -o "correlation_and_regression.pdf" "https://www.madasmaths.com/archive/maths_booklets/statistics/correlation_and_regression.pdf" && timeout /t 1 /nobreak >nul
echo 115 of 274: probability
if not exist "probability.pdf" curl -fsSL -o "probability.pdf" "https://www.madasmaths.com/archive/maths_booklets/statistics/probability.pdf" && timeout /t 1 /nobreak >nul
echo 116 of 274: combinations_and_permutations
if not exist "combinations_and_permutations.pdf" curl -fsSL -o "combinations_and_permutations.pdf" "https://www.madasmaths.com/archive/maths_booklets/statistics/combinations_and_permutations.pdf" && timeout /t 1 /nobreak >nul
echo 117 of 274: binomial_distribution
if not exist "binomial_distribution.pdf" curl -fsSL -o "binomial_distribution.pdf" "https://www.madasmaths.com/archive/maths_booklets/statistics/binomial_distribution.pdf" && timeout /t 1 /nobreak >nul
echo 118 of 274: normal_distribution_calculations
if not exist "normal_distribution_calculations.pdf" curl -fsSL -o "normal_distribution_calculations.pdf" "https://www.madasmaths.com/archive/maths_booklets/statistics/normal_distribution_calculations.pdf" && timeout /t 1 /nobreak >nul
echo 119 of 274: distributional_approximations
if not exist "distributional_approximations.pdf" curl -fsSL -o "distributional_approximations.pdf" "https://www.madasmaths.com/archive/maths_booklets/statistics/distributional_approximations.pdf" && timeout /t 1 /nobreak >nul
echo 120 of 274: hypothesis_testing_introduction
if not exist "hypothesis_testing_introduction.pdf" curl -fsSL -o "hypothesis_testing_introduction.pdf" "https://www.madasmaths.com/archive/maths_booklets/statistics/hypothesis_testing_introduction.pdf" && timeout /t 1 /nobreak >nul
echo 121 of 274: hypothesis_testing_normal_distribution
if not exist "hypothesis_testing_normal_distribution.pdf" curl -fsSL -o "hypothesis_testing_normal_distribution.pdf" "https://www.madasmaths.com/archive/maths_booklets/statistics/hypothesis_testing_normal_distribution.pdf" && timeout /t 1 /nobreak >nul
echo 122 of 274: m1_kinematics
if not exist "m1_kinematics.pdf" curl -fsSL -o "m1_kinematics.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m1_kinematics.pdf" && timeout /t 1 /nobreak >nul
echo 123 of 274: m1_kinematic_graphs
if not exist "m1_kinematic_graphs.pdf" curl -fsSL -o "m1_kinematic_graphs.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m1_kinematic_graphs.pdf" && timeout /t 1 /nobreak >nul
echo 124 of 274: m1_m2_kinematics_using_calculus
if not exist "m1_m2_kinematics_using_calculus.pdf" curl -fsSL -o "m1_m2_kinematics_using_calculus.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m1_m2_kinematics_using_calculus.pdf" && timeout /t 1 /nobreak >nul
echo 125 of 274: m1_resultants
if not exist "m1_resultants.pdf" curl -fsSL -o "m1_resultants.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m1_resultants.pdf" && timeout /t 1 /nobreak >nul
echo 126 of 274: m1_equilibrium
if not exist "m1_equilibrium.pdf" curl -fsSL -o "m1_equilibrium.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m1_equilibrium.pdf" && timeout /t 1 /nobreak >nul
echo 127 of 274: m1_dynamics
if not exist "m1_dynamics.pdf" curl -fsSL -o "m1_dynamics.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m1_dynamics.pdf" && timeout /t 1 /nobreak >nul
echo 128 of 274: m1_connected_particles
if not exist "m1_connected_particles.pdf" curl -fsSL -o "m1_connected_particles.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m1_connected_particles.pdf" && timeout /t 1 /nobreak >nul
echo 129 of 274: m1_vectors_applications
if not exist "m1_vectors_applications.pdf" curl -fsSL -o "m1_vectors_applications.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m1_vectors_applications.pdf" && timeout /t 1 /nobreak >nul
echo 130 of 274: m1_m2_moments
if not exist "m1_m2_moments.pdf" curl -fsSL -o "m1_m2_moments.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m1_m2_moments.pdf" && timeout /t 1 /nobreak >nul
echo 131 of 274: m2_equilibrium_of_rigid_bodies
if not exist "m2_equilibrium_of_rigid_bodies.pdf" curl -fsSL -o "m2_equilibrium_of_rigid_bodies.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m2_equilibrium_of_rigid_bodies.pdf" && timeout /t 1 /nobreak >nul
echo 132 of 274: m1_m2_projectiles
if not exist "m1_m2_projectiles.pdf" curl -fsSL -o "m1_m2_projectiles.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m1_m2_projectiles.pdf" && timeout /t 1 /nobreak >nul
echo 133 of 274: complex_numbers_part_1
if not exist "complex_numbers_part_1.pdf" curl -fsSL -o "complex_numbers_part_1.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/various/complex_numbers_part_1.pdf" && timeout /t 1 /nobreak >nul
echo 134 of 274: complex_numbers_part_1_exam_questions
if not exist "complex_numbers_part_1_exam_questions.pdf" curl -fsSL -o "complex_numbers_part_1_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/various/complex_numbers_part_1_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 135 of 274: complex_numbers_part_2
if not exist "complex_numbers_part_2.pdf" curl -fsSL -o "complex_numbers_part_2.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/various/complex_numbers_part_2.pdf" && timeout /t 1 /nobreak >nul
echo 136 of 274: complex_numbers_part_2_exam_questions
if not exist "complex_numbers_part_2_exam_questions.pdf" curl -fsSL -o "complex_numbers_part_2_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/various/complex_numbers_part_2_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 137 of 274: matrices_practice
if not exist "matrices_practice.pdf" curl -fsSL -o "matrices_practice.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/linear_algebra/matrices_practice.pdf" && timeout /t 1 /nobreak >nul
echo 138 of 274: matrices_exam_questions_part_a
if not exist "matrices_exam_questions_part_a.pdf" curl -fsSL -o "matrices_exam_questions_part_a.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/linear_algebra/matrices_exam_questions_part_a.pdf" && timeout /t 1 /nobreak >nul
echo 139 of 274: matrices_exam_questions_part_b
if not exist "matrices_exam_questions_part_b.pdf" curl -fsSL -o "matrices_exam_questions_part_b.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/linear_algebra/matrices_exam_questions_part_b.pdf" && timeout /t 1 /nobreak >nul
echo 140 of 274: consistency_of_equations
if not exist "consistency_of_equations.pdf" curl -fsSL -o "consistency_of_equations.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/linear_algebra/consistency_of_equations.pdf" && timeout /t 1 /nobreak >nul
echo 141 of 274: vector_practice_part_a
if not exist "vector_practice_part_a.pdf" curl -fsSL -o "vector_practice_part_a.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/linear_algebra/vector_practice_part_a.pdf" && timeout /t 1 /nobreak >nul
echo 142 of 274: vector_exam_questions_part_a
if not exist "vector_exam_questions_part_a.pdf" curl -fsSL -o "vector_exam_questions_part_a.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/linear_algebra/vector_exam_questions_part_a.pdf" && timeout /t 1 /nobreak >nul
echo 143 of 274: vectors_practice_part_b
if not exist "vectors_practice_part_b.pdf" curl -fsSL -o "vectors_practice_part_b.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/linear_algebra/vectors_practice_part_b.pdf" && timeout /t 1 /nobreak >nul
echo 144 of 274: vectors_exam_questions_part_b
if not exist "vectors_exam_questions_part_b.pdf" curl -fsSL -o "vectors_exam_questions_part_b.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/linear_algebra/vectors_exam_questions_part_b.pdf" && timeout /t 1 /nobreak >nul
echo 145 of 274: roots_of_polynomial_equations
if not exist "roots_of_polynomial_equations.pdf" curl -fsSL -o "roots_of_polynomial_equations.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/various/roots_of_polynomial_equations.pdf" && timeout /t 1 /nobreak >nul
echo 146 of 274: series_summation_practice
if not exist "series_summation_practice.pdf" curl -fsSL -o "series_summation_practice.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/various/series_summation_practice.pdf" && timeout /t 1 /nobreak >nul
echo 147 of 274: series_and_integrals
if not exist "series_and_integrals.pdf" curl -fsSL -o "series_and_integrals.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/various/series_and_integrals.pdf" && timeout /t 1 /nobreak >nul
echo 148 of 274: series_expansions
if not exist "series_expansions.pdf" curl -fsSL -o "series_expansions.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/various/series_expansions.pdf" && timeout /t 1 /nobreak >nul
echo 149 of 274: proof_by_induction
if not exist "proof_by_induction.pdf" curl -fsSL -o "proof_by_induction.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/various/proof_by_induction.pdf" && timeout /t 1 /nobreak >nul
echo 150 of 274: integration_volume_of_revolution
if not exist "integration_volume_of_revolution.pdf" curl -fsSL -o "integration_volume_of_revolution.pdf" "https://www.madasmaths.com/archive/maths_booklets/standard_topics/integration/integration_volume_of_revolution.pdf" && timeout /t 1 /nobreak >nul
echo 151 of 274: polar_coordinates_practice
if not exist "polar_coordinates_practice.pdf" curl -fsSL -o "polar_coordinates_practice.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/various/polar_coordinates_practice.pdf" && timeout /t 1 /nobreak >nul
echo 152 of 274: polar_coordinates_exam_questions
if not exist "polar_coordinates_exam_questions.pdf" curl -fsSL -o "polar_coordinates_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/various/polar_coordinates_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 153 of 274: hyperbolic_functions
if not exist "hyperbolic_functions.pdf" curl -fsSL -o "hyperbolic_functions.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/various/hyperbolic_functions.pdf" && timeout /t 1 /nobreak >nul
echo 154 of 274: 1st_order_differential_equations_practice
if not exist "1st_order_differential_equations_practice.pdf" curl -fsSL -o "1st_order_differential_equations_practice.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/integration/1st_order_differential_equations_practice.pdf" && timeout /t 1 /nobreak >nul
echo 155 of 274: 1st_order_differential_equations_exam_questions
if not exist "1st_order_differential_equations_exam_questions.pdf" curl -fsSL -o "1st_order_differential_equations_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/integration/1st_order_differential_equations_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 156 of 274: 1st_order_differential_equations_substitutions
if not exist "1st_order_differential_equations_substitutions.pdf" curl -fsSL -o "1st_order_differential_equations_substitutions.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/integration/1st_order_differential_equations_substitutions.pdf" && timeout /t 1 /nobreak >nul
echo 157 of 274: 2nd_order_differential_equations_practice
if not exist "2nd_order_differential_equations_practice.pdf" curl -fsSL -o "2nd_order_differential_equations_practice.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/integration/2nd_order_differential_equations_practice.pdf" && timeout /t 1 /nobreak >nul
echo 158 of 274: 2nd_order_differential_equations_exam_questions
if not exist "2nd_order_differential_equations_exam_questions.pdf" curl -fsSL -o "2nd_order_differential_equations_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/integration/2nd_order_differential_equations_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 159 of 274: 2nd_order_differential_equations_substitutions
if not exist "2nd_order_differential_equations_substitutions.pdf" curl -fsSL -o "2nd_order_differential_equations_substitutions.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/integration/2nd_order_differential_equations_substitutions.pdf" && timeout /t 1 /nobreak >nul
echo 160 of 274: differential_equations_numerical_methods
if not exist "differential_equations_numerical_methods.pdf" curl -fsSL -o "differential_equations_numerical_methods.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/integration/differential_equations_numerical_methods.pdf" && timeout /t 1 /nobreak >nul
echo 161 of 274: differentiation_practice_iii
if not exist "differentiation_practice_iii.pdf" curl -fsSL -o "differentiation_practice_iii.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/various/differentiation_practice_iii.pdf" && timeout /t 1 /nobreak >nul
echo 162 of 274: improper_integrals
if not exist "improper_integrals.pdf" curl -fsSL -o "improper_integrals.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/integration/improper_integrals.pdf" && timeout /t 1 /nobreak >nul
echo 163 of 274: arclength_surface_of_revolution
if not exist "arclength_surface_of_revolution.pdf" curl -fsSL -o "arclength_surface_of_revolution.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/integration/arclength_surface_of_revolution.pdf" && timeout /t 1 /nobreak >nul
echo 164 of 274: reduction_formulas
if not exist "reduction_formulas.pdf" curl -fsSL -o "reduction_formulas.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/integration/reduction_formulas.pdf" && timeout /t 1 /nobreak >nul
echo 165 of 274: integration_definite_megamix
if not exist "integration_definite_megamix.pdf" curl -fsSL -o "integration_definite_megamix.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/integration/integration_definite_megamix.pdf" && timeout /t 1 /nobreak >nul
echo 166 of 274: integration_definite_megamix_student_version
if not exist "integration_definite_megamix_student_version.pdf" curl -fsSL -o "integration_definite_megamix_student_version.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/integration/integration_definite_megamix_student_version.pdf" && timeout /t 1 /nobreak >nul
echo 167 of 274: integration_indefinite_megamix
if not exist "integration_indefinite_megamix.pdf" curl -fsSL -o "integration_indefinite_megamix.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/integration/integration_indefinite_megamix.pdf" && timeout /t 1 /nobreak >nul
echo 168 of 274: integration_indefinite_megamix_student_version
if not exist "integration_indefinite_megamix_student_version.pdf" curl -fsSL -o "integration_indefinite_megamix_student_version.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/integration/integration_indefinite_megamix_student_version.pdf" && timeout /t 1 /nobreak >nul
echo 169 of 274: integration_indefinite_megamix_student_version_condense
if not exist "integration_indefinite_megamix_student_version_condense.pdf" curl -fsSL -o "integration_indefinite_megamix_student_version_condense.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/integration/integration_indefinite_megamix_student_version_condense.pdf" && timeout /t 1 /nobreak >nul
echo 170 of 274: integration_structured_exam_questions_part_ii
if not exist "integration_structured_exam_questions_part_ii.pdf" curl -fsSL -o "integration_structured_exam_questions_part_ii.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/integration/integration_structured_exam_questions_part_ii.pdf" && timeout /t 1 /nobreak >nul
echo 171 of 274: conic_sections
if not exist "conic_sections.pdf" curl -fsSL -o "conic_sections.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/various/conic_sections.pdf" && timeout /t 1 /nobreak >nul
echo 172 of 274: rational_functions
if not exist "rational_functions.pdf" curl -fsSL -o "rational_functions.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/various/rational_functions.pdf" && timeout /t 1 /nobreak >nul
echo 173 of 274: curve_sketching
if not exist "curve_sketching.pdf" curl -fsSL -o "curve_sketching.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/various/curve_sketching.pdf" && timeout /t 1 /nobreak >nul
echo 174 of 274: groups_and_relations
if not exist "groups_and_relations.pdf" curl -fsSL -o "groups_and_relations.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/various/groups_and_relations.pdf" && timeout /t 1 /nobreak >nul
echo 175 of 274: number_theory
if not exist "number_theory.pdf" curl -fsSL -o "number_theory.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/various/number_theory.pdf" && timeout /t 1 /nobreak >nul
echo 176 of 274: combinatorics
if not exist "combinatorics.pdf" curl -fsSL -o "combinatorics.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/various/combinatorics.pdf" && timeout /t 1 /nobreak >nul
echo 177 of 274: advanced_mensuration
if not exist "advanced_mensuration.pdf" curl -fsSL -o "advanced_mensuration.pdf" "https://www.madasmaths.com/archive/maths_booklets/further_topics/various/advanced_mensuration.pdf" && timeout /t 1 /nobreak >nul
echo 178 of 274: poisson_distribution
if not exist "poisson_distribution.pdf" curl -fsSL -o "poisson_distribution.pdf" "https://www.madasmaths.com/archive/maths_booklets/statistics/poisson_distribution.pdf" && timeout /t 1 /nobreak >nul
echo 179 of 274: geometric_distribution
if not exist "geometric_distribution.pdf" curl -fsSL -o "geometric_distribution.pdf" "https://www.madasmaths.com/archive/maths_booklets/statistics/geometric_distribution.pdf" && timeout /t 1 /nobreak >nul
echo 180 of 274: discrete_random_variables
if not exist "discrete_random_variables.pdf" curl -fsSL -o "discrete_random_variables.pdf" "https://www.madasmaths.com/archive/maths_booklets/statistics/discrete_random_variables.pdf" && timeout /t 1 /nobreak >nul
echo 181 of 274: probability_density_functions
if not exist "probability_density_functions.pdf" curl -fsSL -o "probability_density_functions.pdf" "https://www.madasmaths.com/archive/maths_booklets/statistics/probability_density_functions.pdf" && timeout /t 1 /nobreak >nul
echo 182 of 274: rectangular_distribution
if not exist "rectangular_distribution.pdf" curl -fsSL -o "rectangular_distribution.pdf" "https://www.madasmaths.com/archive/maths_booklets/statistics/rectangular_distribution.pdf" && timeout /t 1 /nobreak >nul
echo 183 of 274: normal_variables
if not exist "normal_variables.pdf" curl -fsSL -o "normal_variables.pdf" "https://www.madasmaths.com/archive/maths_booklets/statistics/normal_variables.pdf" && timeout /t 1 /nobreak >nul
echo 184 of 274: related_random_variables
if not exist "related_random_variables.pdf" curl -fsSL -o "related_random_variables.pdf" "https://www.madasmaths.com/archive/maths_booklets/statistics/related_random_variables.pdf" && timeout /t 1 /nobreak >nul
echo 185 of 274: goodness_of_fit
if not exist "goodness_of_fit.pdf" curl -fsSL -o "goodness_of_fit.pdf" "https://www.madasmaths.com/archive/maths_booklets/statistics/goodness_of_fit.pdf" && timeout /t 1 /nobreak >nul
echo 186 of 274: contingency_tables
if not exist "contingency_tables.pdf" curl -fsSL -o "contingency_tables.pdf" "https://www.madasmaths.com/archive/maths_booklets/statistics/contingency_tables.pdf" && timeout /t 1 /nobreak >nul
echo 187 of 274: probability_sampling_distributions
if not exist "probability_sampling_distributions.pdf" curl -fsSL -o "probability_sampling_distributions.pdf" "https://www.madasmaths.com/archive/maths_booklets/statistics/probability_sampling_distributions.pdf" && timeout /t 1 /nobreak >nul
echo 188 of 274: proportion_samples
if not exist "proportion_samples.pdf" curl -fsSL -o "proportion_samples.pdf" "https://www.madasmaths.com/archive/maths_booklets/statistics/proportion_samples.pdf" && timeout /t 1 /nobreak >nul
echo 189 of 274: t_distribution
if not exist "t_distribution.pdf" curl -fsSL -o "t_distribution.pdf" "https://www.madasmaths.com/archive/maths_booklets/statistics/t_distribution.pdf" && timeout /t 1 /nobreak >nul
echo 190 of 274: m1_collisions
if not exist "m1_collisions.pdf" curl -fsSL -o "m1_collisions.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m1_collisions.pdf" && timeout /t 1 /nobreak >nul
echo 191 of 274: m2_collisions
if not exist "m2_collisions.pdf" curl -fsSL -o "m2_collisions.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m2_collisions.pdf" && timeout /t 1 /nobreak >nul
echo 192 of 274: m2_m3_impulse
if not exist "m2_m3_impulse.pdf" curl -fsSL -o "m2_m3_impulse.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m2_m3_impulse.pdf" && timeout /t 1 /nobreak >nul
echo 193 of 274: m3_m4_oblique_collisions
if not exist "m3_m4_oblique_collisions.pdf" curl -fsSL -o "m3_m4_oblique_collisions.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m3_m4_oblique_collisions.pdf" && timeout /t 1 /nobreak >nul
echo 194 of 274: m2_work_and_energy
if not exist "m2_work_and_energy.pdf" curl -fsSL -o "m2_work_and_energy.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m2_work_and_energy.pdf" && timeout /t 1 /nobreak >nul
echo 195 of 274: m2_power
if not exist "m2_power.pdf" curl -fsSL -o "m2_power.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m2_power.pdf" && timeout /t 1 /nobreak >nul
echo 196 of 274: m2_m3_elastic_strings_springs
if not exist "m2_m3_elastic_strings_springs.pdf" curl -fsSL -o "m2_m3_elastic_strings_springs.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m2_m3_elastic_strings_springs.pdf" && timeout /t 1 /nobreak >nul
echo 197 of 274: m2_m3_circular_motion
if not exist "m2_m3_circular_motion.pdf" curl -fsSL -o "m2_m3_circular_motion.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m2_m3_circular_motion.pdf" && timeout /t 1 /nobreak >nul
echo 198 of 274: m3_m5_s.h.m
if not exist "m3_m5_s.h.m.pdf" curl -fsSL -o "m3_m5_s.h.m.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m3_m5_s.h.m.pdf" && timeout /t 1 /nobreak >nul
echo 199 of 274: m2_centre_of_mass
if not exist "m2_centre_of_mass.pdf" curl -fsSL -o "m2_centre_of_mass.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m2_centre_of_mass.pdf" && timeout /t 1 /nobreak >nul
echo 200 of 274: m3_centre_of_mass
if not exist "m3_centre_of_mass.pdf" curl -fsSL -o "m3_centre_of_mass.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m3_centre_of_mass.pdf" && timeout /t 1 /nobreak >nul
echo 201 of 274: m2_m4_frameworks_multistructures
if not exist "m2_m4_frameworks_multistructures.pdf" curl -fsSL -o "m2_m4_frameworks_multistructures.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m2_m4_frameworks_multistructures.pdf" && timeout /t 1 /nobreak >nul
echo 202 of 274: m3_gravitation_problems
if not exist "m3_gravitation_problems.pdf" curl -fsSL -o "m3_gravitation_problems.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m3_gravitation_problems.pdf" && timeout /t 1 /nobreak >nul
echo 203 of 274: m3_m4_kinematics_dynamics_easier_odes
if not exist "m3_m4_kinematics_dynamics_easier_odes.pdf" curl -fsSL -o "m3_m4_kinematics_dynamics_easier_odes.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m3_m4_kinematics_dynamics_easier_odes.pdf" && timeout /t 1 /nobreak >nul
echo 204 of 274: m3_m4_relative_motion
if not exist "m3_m4_relative_motion.pdf" curl -fsSL -o "m3_m4_relative_motion.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m3_m4_relative_motion.pdf" && timeout /t 1 /nobreak >nul
echo 205 of 274: m3_m6_advanced_projectiles
if not exist "m3_m6_advanced_projectiles.pdf" curl -fsSL -o "m3_m6_advanced_projectiles.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m3_m6_advanced_projectiles.pdf" && timeout /t 1 /nobreak >nul
echo 206 of 274: m3_m6_pendulum_motion
if not exist "m3_m6_pendulum_motion.pdf" curl -fsSL -o "m3_m6_pendulum_motion.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m3_m6_pendulum_motion.pdf" && timeout /t 1 /nobreak >nul
echo 207 of 274: m4_m5_moment_of_inertia_calculations
if not exist "m4_m5_moment_of_inertia_calculations.pdf" curl -fsSL -o "m4_m5_moment_of_inertia_calculations.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m4_m5_moment_of_inertia_calculations.pdf" && timeout /t 1 /nobreak >nul
echo 208 of 274: m4_m6_equilibrium_and_potential_energy
if not exist "m4_m6_equilibrium_and_potential_energy.pdf" curl -fsSL -o "m4_m6_equilibrium_and_potential_energy.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m4_m6_equilibrium_and_potential_energy.pdf" && timeout /t 1 /nobreak >nul
echo 209 of 274: m4_m6_kinematics_dynamics_harder_odes
if not exist "m4_m6_kinematics_dynamics_harder_odes.pdf" curl -fsSL -o "m4_m6_kinematics_dynamics_harder_odes.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m4_m6_kinematics_dynamics_harder_odes.pdf" && timeout /t 1 /nobreak >nul
echo 210 of 274: m4_m6_moments_in_vector_form
if not exist "m4_m6_moments_in_vector_form.pdf" curl -fsSL -o "m4_m6_moments_in_vector_form.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m4_m6_moments_in_vector_form.pdf" && timeout /t 1 /nobreak >nul
echo 211 of 274: m4_m6_polar_cordinates_and_central_forces
if not exist "m4_m6_polar_cordinates_and_central_forces.pdf" curl -fsSL -o "m4_m6_polar_cordinates_and_central_forces.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m4_m6_polar_cordinates_and_central_forces.pdf" && timeout /t 1 /nobreak >nul
echo 212 of 274: m4_m6_rotational_and_translational_motion
if not exist "m4_m6_rotational_and_translational_motion.pdf" curl -fsSL -o "m4_m6_rotational_and_translational_motion.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m4_m6_rotational_and_translational_motion.pdf" && timeout /t 1 /nobreak >nul
echo 213 of 274: m4_m6_rotational_motion
if not exist "m4_m6_rotational_motion.pdf" curl -fsSL -o "m4_m6_rotational_motion.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m4_m6_rotational_motion.pdf" && timeout /t 1 /nobreak >nul
echo 214 of 274: m4_m6_variable_mass_problems
if not exist "m4_m6_variable_mass_problems.pdf" curl -fsSL -o "m4_m6_variable_mass_problems.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m4_m6_variable_mass_problems.pdf" && timeout /t 1 /nobreak >nul
echo 215 of 274: m4_m6_vector_differential_equations
if not exist "m4_m6_vector_differential_equations.pdf" curl -fsSL -o "m4_m6_vector_differential_equations.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m4_m6_vector_differential_equations.pdf" && timeout /t 1 /nobreak >nul
echo 216 of 274: m4_m6_work_in_vector_form
if not exist "m4_m6_work_in_vector_form.pdf" curl -fsSL -o "m4_m6_work_in_vector_form.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m4_m6_work_in_vector_form.pdf" && timeout /t 1 /nobreak >nul
echo 217 of 274: m6_intrinsic_coordinates
if not exist "m6_intrinsic_coordinates.pdf" curl -fsSL -o "m6_intrinsic_coordinates.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m6_intrinsic_coordinates.pdf" && timeout /t 1 /nobreak >nul
echo 218 of 274: m6_motion_on_axisymmetric_surfaces
if not exist "m6_motion_on_axisymmetric_surfaces.pdf" curl -fsSL -o "m6_motion_on_axisymmetric_surfaces.pdf" "https://www.madasmaths.com/archive/maths_booklets/mechanics/m6_motion_on_axisymmetric_surfaces.pdf" && timeout /t 1 /nobreak >nul
echo 219 of 274: odes_by_variation_of_parameters
if not exist "odes_by_variation_of_parameters.pdf" curl -fsSL -o "odes_by_variation_of_parameters.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/odes_by_variation_of_parameters.pdf" && timeout /t 1 /nobreak >nul
echo 220 of 274: odes_series_solutions
if not exist "odes_series_solutions.pdf" curl -fsSL -o "odes_series_solutions.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/odes_series_solutions.pdf" && timeout /t 1 /nobreak >nul
echo 221 of 274: odes_systematic_1
if not exist "odes_systematic_1.pdf" curl -fsSL -o "odes_systematic_1.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/odes_systematic_1.pdf" && timeout /t 1 /nobreak >nul
echo 222 of 274: odes_systematic_2
if not exist "odes_systematic_2.pdf" curl -fsSL -o "odes_systematic_2.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/odes_systematic_2.pdf" && timeout /t 1 /nobreak >nul
echo 223 of 274: odes_various
if not exist "odes_various.pdf" curl -fsSL -o "odes_various.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/odes_various.pdf" && timeout /t 1 /nobreak >nul
echo 224 of 274: d_operator
if not exist "d_operator.pdf" curl -fsSL -o "d_operator.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/d_operator.pdf" && timeout /t 1 /nobreak >nul
echo 225 of 274: difference_equations
if not exist "difference_equations.pdf" curl -fsSL -o "difference_equations.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/difference_equations.pdf" && timeout /t 1 /nobreak >nul
echo 226 of 274: pdes_general_applied
if not exist "pdes_general_applied.pdf" curl -fsSL -o "pdes_general_applied.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/pdes_general_applied.pdf" && timeout /t 1 /nobreak >nul
echo 227 of 274: pdes_general_introduction
if not exist "pdes_general_introduction.pdf" curl -fsSL -o "pdes_general_introduction.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/pdes_general_introduction.pdf" && timeout /t 1 /nobreak >nul
echo 228 of 274: pdes_integral_tranformations
if not exist "pdes_integral_tranformations.pdf" curl -fsSL -o "pdes_integral_tranformations.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/pdes_integral_tranformations.pdf" && timeout /t 1 /nobreak >nul
echo 229 of 274: pdes_the_heat_equation
if not exist "pdes_the_heat_equation.pdf" curl -fsSL -o "pdes_the_heat_equation.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/pdes_the_heat_equation.pdf" && timeout /t 1 /nobreak >nul
echo 230 of 274: pdes_the_laplace_equation
if not exist "pdes_the_laplace_equation.pdf" curl -fsSL -o "pdes_the_laplace_equation.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/pdes_the_laplace_equation.pdf" && timeout /t 1 /nobreak >nul
echo 231 of 274: pdes_the_wave_equation
if not exist "pdes_the_wave_equation.pdf" curl -fsSL -o "pdes_the_wave_equation.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/pdes_the_wave_equation.pdf" && timeout /t 1 /nobreak >nul
echo 232 of 274: laplace_transforms_applications
if not exist "laplace_transforms_applications.pdf" curl -fsSL -o "laplace_transforms_applications.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/laplace_transforms_applications.pdf" && timeout /t 1 /nobreak >nul
echo 233 of 274: laplace_transforms_further
if not exist "laplace_transforms_further.pdf" curl -fsSL -o "laplace_transforms_further.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/laplace_transforms_further.pdf" && timeout /t 1 /nobreak >nul
echo 234 of 274: laplace_transforms_introduction
if not exist "laplace_transforms_introduction.pdf" curl -fsSL -o "laplace_transforms_introduction.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/laplace_transforms_introduction.pdf" && timeout /t 1 /nobreak >nul
echo 235 of 274: fourier_series
if not exist "fourier_series.pdf" curl -fsSL -o "fourier_series.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/fourier_series.pdf" && timeout /t 1 /nobreak >nul
echo 236 of 274: fourier_transform
if not exist "fourier_transform.pdf" curl -fsSL -o "fourier_transform.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/fourier_transform.pdf" && timeout /t 1 /nobreak >nul
echo 237 of 274: z_transforms
if not exist "z_transforms.pdf" curl -fsSL -o "z_transforms.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/z_transforms.pdf" && timeout /t 1 /nobreak >nul
echo 238 of 274: heaviside_function
if not exist "heaviside_function.pdf" curl -fsSL -o "heaviside_function.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/heaviside_function.pdf" && timeout /t 1 /nobreak >nul
echo 239 of 274: impulse_function
if not exist "impulse_function.pdf" curl -fsSL -o "impulse_function.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/impulse_function.pdf" && timeout /t 1 /nobreak >nul
echo 240 of 274: special_functions_and_general_transforms
if not exist "special_functions_and_general_transforms.pdf" curl -fsSL -o "special_functions_and_general_transforms.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/special_functions_and_general_transforms.pdf" && timeout /t 1 /nobreak >nul
echo 241 of 274: partial_differentiation_applications
if not exist "partial_differentiation_applications.pdf" curl -fsSL -o "partial_differentiation_applications.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/partial_differentiation_applications.pdf" && timeout /t 1 /nobreak >nul
echo 242 of 274: partial_differentiation_introduction
if not exist "partial_differentiation_introduction.pdf" curl -fsSL -o "partial_differentiation_introduction.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/partial_differentiation_introduction.pdf" && timeout /t 1 /nobreak >nul
echo 243 of 274: multivariable_integration_in_cartesian
if not exist "multivariable_integration_in_cartesian.pdf" curl -fsSL -o "multivariable_integration_in_cartesian.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/multivariable_integration_in_cartesian.pdf" && timeout /t 1 /nobreak >nul
echo 244 of 274: multivariable_integration_in_polars
if not exist "multivariable_integration_in_polars.pdf" curl -fsSL -o "multivariable_integration_in_polars.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/multivariable_integration_in_polars.pdf" && timeout /t 1 /nobreak >nul
echo 245 of 274: multivariable_integration_in_spherical_polars
if not exist "multivariable_integration_in_spherical_polars.pdf" curl -fsSL -o "multivariable_integration_in_spherical_polars.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/multivariable_integration_in_spherical_polars.pdf" && timeout /t 1 /nobreak >nul
echo 246 of 274: jacobians_and_curvilinear_coodinates
if not exist "jacobians_and_curvilinear_coodinates.pdf" curl -fsSL -o "jacobians_and_curvilinear_coodinates.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/jacobians_and_curvilinear_coodinates.pdf" && timeout /t 1 /nobreak >nul
echo 247 of 274: line_integrals
if not exist "line_integrals.pdf" curl -fsSL -o "line_integrals.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/line_integrals.pdf" && timeout /t 1 /nobreak >nul
echo 248 of 274: surface_integrals
if not exist "surface_integrals.pdf" curl -fsSL -o "surface_integrals.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/surface_integrals.pdf" && timeout /t 1 /nobreak >nul
echo 249 of 274: vector_integrals
if not exist "vector_integrals.pdf" curl -fsSL -o "vector_integrals.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/vector_integrals.pdf" && timeout /t 1 /nobreak >nul
echo 250 of 274: vector_operators
if not exist "vector_operators.pdf" curl -fsSL -o "vector_operators.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/vector_operators.pdf" && timeout /t 1 /nobreak >nul
echo 251 of 274: big_integral_theorems
if not exist "big_integral_theorems.pdf" curl -fsSL -o "big_integral_theorems.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/big_integral_theorems.pdf" && timeout /t 1 /nobreak >nul
echo 252 of 274: volume_by_slicing
if not exist "volume_by_slicing.pdf" curl -fsSL -o "volume_by_slicing.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/volume_by_slicing.pdf" && timeout /t 1 /nobreak >nul
echo 253 of 274: sketching_in_3_dimensions
if not exist "sketching_in_3_dimensions.pdf" curl -fsSL -o "sketching_in_3_dimensions.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/sketching_in_3_dimensions.pdf" && timeout /t 1 /nobreak >nul
echo 254 of 274: parameterization
if not exist "parameterization.pdf" curl -fsSL -o "parameterization.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/parameterization.pdf" && timeout /t 1 /nobreak >nul
echo 255 of 274: complex_variables
if not exist "complex_variables.pdf" curl -fsSL -o "complex_variables.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/complex_variables.pdf" && timeout /t 1 /nobreak >nul
echo 256 of 274: residues_and_applications_in_integration
if not exist "residues_and_applications_in_integration.pdf" curl -fsSL -o "residues_and_applications_in_integration.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/residues_and_applications_in_integration.pdf" && timeout /t 1 /nobreak >nul
echo 257 of 274: residues_and_applications_in_series_summation
if not exist "residues_and_applications_in_series_summation.pdf" curl -fsSL -o "residues_and_applications_in_series_summation.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/residues_and_applications_in_series_summation.pdf" && timeout /t 1 /nobreak >nul
echo 258 of 274: gamma_and_beta_functions
if not exist "gamma_and_beta_functions.pdf" curl -fsSL -o "gamma_and_beta_functions.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/gamma_and_beta_functions.pdf" && timeout /t 1 /nobreak >nul
echo 259 of 274: bessel_functions
if not exist "bessel_functions.pdf" curl -fsSL -o "bessel_functions.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/bessel_functions.pdf" && timeout /t 1 /nobreak >nul
echo 260 of 274: legendre_functions_and_polynomials
if not exist "legendre_functions_and_polynomials.pdf" curl -fsSL -o "legendre_functions_and_polynomials.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/legendre_functions_and_polynomials.pdf" && timeout /t 1 /nobreak >nul
echo 261 of 274: calculus_of_variations
if not exist "calculus_of_variations.pdf" curl -fsSL -o "calculus_of_variations.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/calculus_of_variations.pdf" && timeout /t 1 /nobreak >nul
echo 262 of 274: diagonalization_of_conics_and_quadrics
if not exist "diagonalization_of_conics_and_quadrics.pdf" curl -fsSL -o "diagonalization_of_conics_and_quadrics.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/diagonalization_of_conics_and_quadrics.pdf" && timeout /t 1 /nobreak >nul
echo 263 of 274: differential_geometry
if not exist "differential_geometry.pdf" curl -fsSL -o "differential_geometry.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/differential_geometry.pdf" && timeout /t 1 /nobreak >nul
echo 264 of 274: differentiation_under_the_integral_sign
if not exist "differentiation_under_the_integral_sign.pdf" curl -fsSL -o "differentiation_under_the_integral_sign.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/differentiation_under_the_integral_sign.pdf" && timeout /t 1 /nobreak >nul
echo 265 of 274: index_summation_notation
if not exist "index_summation_notation.pdf" curl -fsSL -o "index_summation_notation.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/index_summation_notation.pdf" && timeout /t 1 /nobreak >nul
echo 266 of 274: integral_equations
if not exist "integral_equations.pdf" curl -fsSL -o "integral_equations.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/integral_equations.pdf" && timeout /t 1 /nobreak >nul
echo 267 of 274: integration_further_applications
if not exist "integration_further_applications.pdf" curl -fsSL -o "integration_further_applications.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/integration_further_applications.pdf" && timeout /t 1 /nobreak >nul
echo 268 of 274: intrinsic_coordinates
if not exist "intrinsic_coordinates.pdf" curl -fsSL -o "intrinsic_coordinates.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/intrinsic_coordinates.pdf" && timeout /t 1 /nobreak >nul
echo 269 of 274: leibniz_rule_diffeentiation
if not exist "leibniz_rule_diffeentiation.pdf" curl -fsSL -o "leibniz_rule_diffeentiation.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/leibniz_rule_diffeentiation.pdf" && timeout /t 1 /nobreak >nul
echo 270 of 274: limits
if not exist "limits.pdf" curl -fsSL -o "limits.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/limits.pdf" && timeout /t 1 /nobreak >nul
echo 271 of 274: matrix_row_reducing
if not exist "matrix_row_reducing.pdf" curl -fsSL -o "matrix_row_reducing.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/matrix_row_reducing.pdf" && timeout /t 1 /nobreak >nul
echo 272 of 274: product_operator
if not exist "product_operator.pdf" curl -fsSL -o "product_operator.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/product_operator.pdf" && timeout /t 1 /nobreak >nul
echo 273 of 274: series_exam_questions
if not exist "series_exam_questions.pdf" curl -fsSL -o "series_exam_questions.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/series_exam_questions.pdf" && timeout /t 1 /nobreak >nul
echo 274 of 274: tensors
if not exist "tensors.pdf" curl -fsSL -o "tensors.pdf" "https://www.madasmaths.com/archive/maths_booklets/advanced_topics/tensors.pdf" && timeout /t 1 /nobreak >nul
echo Done. Now choose the "Madas booklets" folder in Margin.
pause
