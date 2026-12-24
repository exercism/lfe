(defmodule acronym-tests
  (behaviour ltest-unit)
  (export all))

(include-lib "ltest/include/ltest-macros.lfe")

(deftest basic
  (is-equal "PNG" (acronym:abbreviate "Portable Network Graphics")))

(deftest lowercase-words
  (is-equal "ROR" (acronym:abbreviate "Ruby on Rails")))

(deftest punctuation
  (is-equal "FIFO" (acronym:abbreviate "First In, First Out")))

(deftest all-caps-word
  (is-equal "GIMP" (acronym:abbreviate "GNU Image Manipulation Program")))

(deftest punctuation-without-whitespace
  (is-equal "CMOS" (acronym:abbreviate "Complementary metal-oxide semiconductor")))

(deftest very-long-abbreviation
  (is-equal "ROTFLSHTMDCOALM"
            (acronym:abbreviate
             "Rolling On The Floor Laughing So Hard That My Dogs Came Over And Licked Me")))

(deftest consecutive-delimiters
  (is-equal "SIMUFTA" (acronym:abbreviate "Something - I made up from thin air")))

(deftest apostrophes
  (is-equal "HC" (acronym:abbreviate "Halley's Comet")))

(deftest underscore-emphasis
  (is-equal "TRNT" (acronym:abbreviate "The Road _Not_ Taken")))
