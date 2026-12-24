(defmodule space-age-tests
  (behaviour ltest-unit)
  (export all))

(include-lib "ltest/include/ltest-macros.lfe")

(deftest age-in-earth-years
  (equal-float? (space-age:age-on 'earth 1000000000) 31.69))

(deftest age-in-mercury-years
  (equal-float? (space-age:age-on 'earth 2134835688) 67.65)
  (equal-float? (space-age:age-on 'mercury 2134835688) 280.88))

(deftest age-in-venus-years
  (equal-float? (space-age:age-on 'earth 189839836) 6.02)
  (equal-float? (space-age:age-on 'venus 189839836) 9.78))

(deftest age-in-mars-years
  (equal-float? (space-age:age-on 'earth 2329871239) 73.83)
  (equal-float? (space-age:age-on 'mars 2329871239) 39.25))

(deftest age-in-jupiter-years
  (equal-float? (space-age:age-on 'earth 901876382) 28.58)
  (equal-float? (space-age:age-on 'jupiter 901876382) 2.41))

(deftest age-in-saturn-years
  (equal-float? (space-age:age-on 'earth 3000000000) 95.06)
  (equal-float? (space-age:age-on 'saturn 3000000000) 3.23))

(deftest age-in-uranus-years
  (equal-float? (space-age:age-on 'earth 3210123456) 101.72)
  (equal-float? (space-age:age-on 'uranus 3210123456) 1.21))

(deftest age-in-neptune-years
  (equal-float? (space-age:age-on 'earth 8210123456) 260.16)
  (equal-float? (space-age:age-on 'neptune 8210123456) 1.58))

(defun equal-float? (x y) (is-equal y (round x 2)))

(defun round (number precision)
  (let ((p (math:pow 10 precision)))
    (/ (round (* number p)) p)))
