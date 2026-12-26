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
(var ScoreComparator {})
(tset package.loaded "org.allbinary.game.score.ScoreComparator" ScoreComparator)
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
(var ByteArrayInputStream (java_lazy "java.io.ByteArrayInputStream"))
(var DataInputStream (java_lazy "java.io.DataInputStream"))
(var EOFException (java_lazy "java.io.EOFException"))
(var IOException (java_lazy "java.io.IOException"))
(var RecordComparator (java_lazy "javax.microedition.rms.RecordComparator"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set ScoreComparator.__index ScoreComparator)
(set ScoreComparator.className "ScoreComparator")
(set ScoreComparator.javaClassName "org.allbinary.game.score.ScoreComparator")
(set ScoreComparator.java_implements " RecordComparator ")
(do
  (set ScoreComparator.java_interfaces (fn []
      [RecordComparator])))
(fn ScoreComparator._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.isHighestBest_pScoreComparator nil)
    (do
      (set self.isHighestBest_pScoreComparator false))))
(fn ScoreComparator._jinit [self isHighestBest]
  (ScoreComparator._init_fields self)
  (set self.isHighestBest_pScoreComparator isHighestBest)
  self)
(fn ScoreComparator.new [...]
  (var self (setmetatable {} ScoreComparator))
  (ScoreComparator._jinit self ...)
  self)
(fn ScoreComparator.getBestScore [self]
  ((fn []
      (if self.isHighestBest_pScoreComparator
        (do
          (. (require "java.lang.Long") "MAX_VALUE"))
        (do
          0)))))
(fn ScoreComparator.compare [self recordOne recordTwo]
  (var byteArrayInputStreamOne (ByteArrayInputStream.new recordOne))
  (var inputStreamOne (DataInputStream.new byteArrayInputStreamOne))
  (var byteArrayInputStreamTwo (ByteArrayInputStream.new recordTwo))
  (var inputStreamTwo (DataInputStream.new byteArrayInputStreamTwo))
  (var scoreOne 0)
  (var scoreTwo 0)
  (var (try_ok try_error try_value) (pcall (fn []
      (inputStreamOne:readUTF)
      (inputStreamTwo:readUTF)
      (set scoreOne (inputStreamOne:readLong))
      (set scoreTwo (inputStreamTwo:readLong)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "EOFException")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put commonStrings.EXCEPTION self "compare" e)) ((. (require "allbinary_java") "catches") try_error "IOException")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put commonStrings.EXCEPTION self "compare" e)) ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put commonStrings.EXCEPTION self "compare" e)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if self.isHighestBest_pScoreComparator
    (do
      (self:getHighTooLow scoreOne scoreTwo))
    (do
      (self:getLowTooHigh scoreOne scoreTwo))))
(fn ScoreComparator.getHighTooLow [self scoreOne scoreTwo]
  (if (> scoreOne scoreTwo)
    (do
      RecordComparator.PRECEDES) (< scoreOne scoreTwo)
    (do
      RecordComparator.FOLLOWS)
    (do
      RecordComparator.EQUIVALENT)))
(fn ScoreComparator.getLowTooHigh [self scoreOne scoreTwo]
  (if (< scoreOne scoreTwo)
    (do
      RecordComparator.PRECEDES) (> scoreOne scoreTwo)
    (do
      RecordComparator.FOLLOWS)
    (do
      RecordComparator.EQUIVALENT)))
ScoreComparator

