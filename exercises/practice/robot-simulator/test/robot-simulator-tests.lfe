(defmodule robot-simulator-tests
  (behaviour ltest-unit)
  (export all))

(include-lib "ltest/include/ltest-macros.lfe")

(deftest create
  (let ((robot (robot-simulator:create)))
    (is-equal 'undefined (robot-simulator:direction robot))
    (is-equal #(undefined undefined) (robot-simulator:position robot))))

(deftest place
  (let ((robot     (robot-simulator:create))
        (direction 'north)
        (position  #(1 2)))
    (robot-simulator:place robot direction position)
    (is-equal direction (robot-simulator:direction robot))
    (is-equal position (robot-simulator:position robot))))

(deftest left
  (let ((robot (robot-simulator:create)))
    (robot-simulator:place robot 'north #(3 4))
    (lists:foreach
      (lambda (direction)
        (robot-simulator:left robot)
        (is-equal direction (robot-simulator:direction robot))
        (is-equal #(3 4) (robot-simulator:position robot)))
      '(west south east north))))

(deftest right
  (let ((robot (robot-simulator:create)))
    (robot-simulator:place robot 'north #(5 6))
    (lists:foreach
      (lambda (direction)
        (robot-simulator:right robot)
        (is-equal direction (robot-simulator:direction robot))
        (is-equal #(5 6) (robot-simulator:position robot)))
      '(east south west north))))

(deftest advance-north
  (let ((robot (robot-simulator:create)))
    (robot-simulator:place robot 'north #(7 8))
    (robot-simulator:advance robot)
    (is-equal 'north (robot-simulator:direction robot))
    (is-equal #(7 9) (robot-simulator:position robot))))

(deftest advance-south
  (let ((robot (robot-simulator:create)))
    (robot-simulator:place robot 'south #(9 10))
    (robot-simulator:advance robot)
    (is-equal 'south (robot-simulator:direction robot))
    (is-equal #(9 9) (robot-simulator:position robot))))

(deftest advance-east
  (let ((robot (robot-simulator:create)))
    (robot-simulator:place robot 'east #(11 12))
    (robot-simulator:advance robot)
    (is-equal 'east (robot-simulator:direction robot))
    (is-equal #(12 12) (robot-simulator:position robot))))

(deftest advance-west
  (let ((robot (robot-simulator:create)))
    (robot-simulator:place robot 'west #(13 14))
    (robot-simulator:advance robot)
    (is-equal 'west (robot-simulator:direction robot))
    (is-equal #(12 14) (robot-simulator:position robot))))

(deftest control-RAALAL
  (let ((robot (robot-simulator:create)))
    (robot-simulator:place robot 'north #(7 3))
    (robot-simulator:control robot "RAALAL")
    (is-equal 'west (robot-simulator:direction robot))
    (is-equal #(9 4) (robot-simulator:position robot))))

(deftest control-unknown
  (let ((robot (robot-simulator:create)))
    (robot-simulator:place robot 'north #(7 3))
    (robot-simulator:control robot "unknown")
    (is-equal 'north (robot-simulator:direction robot))
    (is-equal #(7 3) (robot-simulator:position robot))))
