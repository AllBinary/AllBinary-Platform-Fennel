;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;; 
;; Generated Code Do Not Modify
;; package org.allbinary.game.score
(var HighScores {})
(tset package.loaded "org.allbinary.game.score.HighScores" HighScores)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var HighScoresInterface (require "org.allbinary.game.score.HighScoresInterface"))
(var HighScore (java_lazy "org.allbinary.game.score.HighScore"))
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
(set HighScores.__index HighScores)
(set HighScores.className "HighScores")
(set HighScores.javaClassName "org.allbinary.game.score.HighScores")
(set HighScores.java_implements " HighScoresInterface ")
(do
  (set HighScores.java_interfaces (fn []
      [HighScoresInterface])))
(fn HighScores._init_fields [self]
  (set self.orderedHighScoresList_pHighScores (BasicArrayListD.new))
  (if (= self.name_f_pHighScores nil)
    (do
      (set self.name_f_pHighScores nil)))
  (if (= self.heading_pHighScores nil)
    (do
      (set self.heading_pHighScores nil)))
  (set self.columnOneHeading_pHighScores "Name")
  (if (= self.columnTwoHeading_pHighScores nil)
    (do
      (set self.columnTwoHeading_pHighScores nil))))
(fn HighScores._jinit [self name heading columnTwoHeading]
  (HighScores._init_fields self)
  (set self.name_f_pHighScores name)
  (set self.heading_pHighScores heading)
  (set self.columnTwoHeading_pHighScores columnTwoHeading)
  self)
(fn HighScores.new [...]
  (var self (setmetatable {} HighScores))
  (HighScores._jinit self ...)
  self)
(fn HighScores.setList [self orderedHighScoresList]
  (set self.orderedHighScoresList_pHighScores orderedHighScoresList))
(fn HighScores.getList [self]
  self.orderedHighScoresList_pHighScores)
(fn HighScores.getName [self]
  self.name_f_pHighScores)
(fn HighScores.getTotal [self]
  (: (self:getList) "size"))
(fn HighScores.addHighScore [self newHighScore]
  (self.orderedHighScoresList_pHighScores:add newHighScore)
  (values))
(fn HighScores.getHeading [self]
  self.heading_pHighScores)
(fn HighScores.getColumnOneHeading [self]
  self.columnOneHeading_pHighScores)
(fn HighScores.getColumnTwoHeading [self]
  self.columnTwoHeading_pHighScores)
(fn HighScores.isBestScore [self newHighScore]
  false)
(fn HighScores.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "HighScores: ")
  (stringBuffer:append self.heading_pHighScores)
  (stringBuffer:append (. (CommonSeps.getInstance) "SPACE"))
  (stringBuffer:append (. (CommonLabels.getInstance) "TOTAL_LABEL"))
  (stringBuffer:appendint (self.orderedHighScoresList_pHighScores:size))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(do
  (set HighScores.__tostring (fn [self]
      (self:toString))))
HighScores

