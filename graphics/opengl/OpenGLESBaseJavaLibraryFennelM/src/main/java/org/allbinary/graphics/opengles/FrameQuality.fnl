;; Generated Code Do Not Modify
;; package org.allbinary.graphics.opengles
(var FrameQuality {})
(tset package.loaded "org.allbinary.graphics.opengles.FrameQuality" FrameQuality)
(require "java.lang.String")
(fn java_lazy [name]
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
(fn java_real [class]
  (var metatable (and (= (type class) "table") (getmetatable class)))
  (if (and metatable (rawget metatable "__jmodule"))
    (do
      (require metatable.__jmodule))
    (do
      class)))
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_fmax [a b]
  (if (not= a a)
    (do
      a)
    (do
      (if (not= b b)
        (do
          b)
        (do
          (if (and (= a 0) (= b 0))
            (do
              (if (< (/ 1 a) 0)
                (do
                  b)
                (do
                  a)))
            (do
              (if (>= a b)
                (do
                  a)
                (do
                  b)))))))))
(fn java_fmin [a b]
  (if (not= a a)
    (do
      a)
    (do
      (if (not= b b)
        (do
          b)
        (do
          (if (and (= a 0) (= b 0))
            (do
              (if (< (/ 1 b) 0)
                (do
                  b)
                (do
                  a)))
            (do
              (if (<= a b)
                (do
                  a)
                (do
                  b)))))))))
(set FrameQuality.__index FrameQuality)
(set FrameQuality.className "FrameQuality")
(set FrameQuality.javaClassName "org.allbinary.graphics.opengles.FrameQuality")
(fn FrameQuality._init_fields [self]
  (if (= self.scene_pFrameQuality nil)
    (do
      (set self.scene_pFrameQuality 0)))
  (if (= self.previous_pFrameQuality nil)
    (do
      (set self.previous_pFrameQuality 0)))
  (if (= self.readyAt_pFrameQuality nil)
    (do
      (set self.readyAt_pFrameQuality 0)))
  (if (= self.elapsed_pFrameQuality nil)
    (do
      (set self.elapsed_pFrameQuality 0)))
  (if (= self.count_pFrameQuality nil)
    (do
      (set self.count_pFrameQuality 0)))
  (if (= self.late_pFrameQuality nil)
    (do
      (set self.late_pFrameQuality 0)))
  (if (= self.slowWindows_pFrameQuality nil)
    (do
      (set self.slowWindows_pFrameQuality 0)))
  (if (= self.averageMs_f_pFrameQuality nil)
    (do
      (set self.averageMs_f_pFrameQuality 0)))
  (if (= self.latePercent_f_pFrameQuality nil)
    (do
      (set self.latePercent_f_pFrameQuality 0))))
(fn FrameQuality._jinit [self]
  (FrameQuality._init_fields self)
  self)
(fn FrameQuality.new []
  (FrameQuality._jinit (setmetatable {} FrameQuality)))
(fn FrameQuality.averageMs [self]
  self.averageMs_f_pFrameQuality)
(fn FrameQuality.latePercent [self]
  self.latePercent_f_pFrameQuality)
(fn FrameQuality.name [level]
  (. FrameQuality.NAMES (+ level 1)))
(fn FrameQuality.reset [self]
  (set self.scene_pFrameQuality FrameQuality.NONE)
  (set self.slowWindows_pFrameQuality 0))
(fn FrameQuality.sample [self now currentScene targetMs level]
  (var delta (- now self.previous_pFrameQuality))
  (set self.previous_pFrameQuality now)
  (if (or (or (or (not (rawequal currentScene FrameQuality.DEMO)) (not (rawequal currentScene self.scene_pFrameQuality))) (<= delta 0)) (> delta 500))
    (do
      (set self.scene_pFrameQuality currentScene)
      (set self.readyAt_pFrameQuality (+ now FrameQuality.WINDOW_MS))
      (set self.elapsed_pFrameQuality 0)
      (set self.count_pFrameQuality 0)
      (set self.late_pFrameQuality 0)
      (set self.slowWindows_pFrameQuality 0)
      (- 1))
    (do
      (if (< now self.readyAt_pFrameQuality)
        (do
          (- 1))
        (do
          (set self.elapsed_pFrameQuality (+ self.elapsed_pFrameQuality delta))
          (set self.count_pFrameQuality (- (band (+ (+ self.count_pFrameQuality 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (if (> delta (- (band (+ (+ targetMs FrameQuality.CLOCK_TOLERANCE_MS) 0x80000000) 0xFFFFFFFF) 0x80000000))
            (do
              (set self.late_pFrameQuality (- (band (+ (+ self.late_pFrameQuality 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
          (if (< self.elapsed_pFrameQuality FrameQuality.WINDOW_MS)
            (do
              (- 1))
            (do
              (set self.averageMs_f_pFrameQuality (- (band (+ (pick-values 1 (java_ldiv (+ self.elapsed_pFrameQuality (java_idiv self.count_pFrameQuality 2)) self.count_pFrameQuality)) 0x80000000) 0xFFFFFFFF) 0x80000000))
              (set self.latePercent_f_pFrameQuality (java_idiv (- (band (+ (* self.late_pFrameQuality 100) 0x80000000) 0xFFFFFFFF) 0x80000000) self.count_pFrameQuality))
              (var slow (or (>= self.latePercent_f_pFrameQuality FrameQuality.LATE_LIMIT_PERCENT) (and (>= self.latePercent_f_pFrameQuality 10) (> self.averageMs_f_pFrameQuality (- (band (+ (+ targetMs FrameQuality.CLOCK_TOLERANCE_MS) 0x80000000) 0xFFFFFFFF) 0x80000000)))))
              (set self.elapsed_pFrameQuality 0)
              (set self.count_pFrameQuality 0)
              (set self.late_pFrameQuality 0)
              (if (not slow)
                (do
                  (set self.slowWindows_pFrameQuality 0)
                  level)
                (do
                  (set self.slowWindows_pFrameQuality (- (band (+ (+ self.slowWindows_pFrameQuality 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
                  (if (and (< self.slowWindows_pFrameQuality 2) (< self.averageMs_f_pFrameQuality (java_idiv (- (band (+ (* targetMs 3) 0x80000000) 0xFFFFFFFF) 0x80000000) 2)))
                    (do
                      (- 1))
                    (do
                      (set self.slowWindows_pFrameQuality 0)
                      (set self.readyAt_pFrameQuality (+ now 750))
                      (math.max FrameQuality.LEGACY (- (band (+ (- level 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))))))))))))
(set FrameQuality.LEGACY 0)
(set FrameQuality.LOW 1)
(set FrameQuality.MEDIUM 2)
(set FrameQuality.HIGH 3)
(set FrameQuality.ULTRA 4)
(set FrameQuality.NONE 0)
(set FrameQuality.DEMO 1)
(set FrameQuality.GAME_START 2)
(set FrameQuality.NAMES ["Legacy" "Low" "Medium" "High" "Ultra"])
(set FrameQuality.WINDOW_MS 3000)
(set FrameQuality.CLOCK_TOLERANCE_MS 1)
(set FrameQuality.LATE_LIMIT_PERCENT 20)
FrameQuality

