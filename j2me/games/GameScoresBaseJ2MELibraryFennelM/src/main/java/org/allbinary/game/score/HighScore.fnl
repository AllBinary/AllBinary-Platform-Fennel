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
(var HighScore {})
(tset package.loaded "org.allbinary.game.score.HighScore" HighScore)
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
(var ByteArrayOutputStream (java_lazy "java.io.ByteArrayOutputStream"))
(var DataOutputStream (java_lazy "java.io.DataOutputStream"))
(var GameInfo (java_lazy "org.allbinary.game.GameInfo"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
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
(set HighScore.__index HighScore)
(set HighScore.className "HighScore")
(set HighScore.javaClassName "org.allbinary.game.score.HighScore")
(fn HighScore._init_fields [self]
  (if (= self.id_pHighScore nil)
    (do
      (set self.id_pHighScore 0)))
  (if (= self.name_f_pHighScore nil)
    (do
      (set self.name_f_pHighScore nil)))
  (if (= self.gameInfo_pHighScore nil)
    (do
      (set self.gameInfo_pHighScore nil)))
  (if (= self.score_pHighScore nil)
    (do
      (set self.score_pHighScore 0)))
  (if (= self.scoreString_pHighScore nil)
    (do
      (set self.scoreString_pHighScore nil))))
(fn HighScore._jinit [self id name gameInfo score]
  (HighScore._init_fields self)
  (set self.id_pHighScore id)
  (set self.name_f_pHighScore name)
  (set self.gameInfo_pHighScore gameInfo)
  (set self.score_pHighScore score)
  (set self.scoreString_pHighScore ((. (require "java.lang.Long") "toString") self.score_pHighScore))
  self)
(fn HighScore.new [...]
  (var self (setmetatable {} HighScore))
  (HighScore._jinit self ...)
  self)
(fn HighScore.getId [self]
  self.id_pHighScore)
(fn HighScore.getName [self]
  self.name_f_pHighScore)
(fn HighScore.getScore [self]
  self.score_pHighScore)
(fn HighScore.getAsBytes [self]
  (var byteArrayOutputStream ((. (require "java.io.ByteArrayOutputStream") "new")))
  (var outputStream (DataOutputStream.new byteArrayOutputStream))
  (outputStream:writeUTF (self:getName))
  (outputStream:writeLong (self:getScore))
  (byteArrayOutputStream:toByteArray))
(fn HighScore.getGameInfo [self]
  self.gameInfo_pHighScore)
(fn HighScore.getScoreString [self]
  self.scoreString_pHighScore)
(fn HighScore.setName [self name]
  (set self.name_f_pHighScore name))
(fn HighScore.toString [self]
  (var commonSeps (CommonSeps.getInstance))
  ((. (require "allbinary_java") "to_string") (: (: (: (: (: (StringMaker.new) "append" self.name_f_pHighScore) "append" commonSeps.COLON) "appendlong" self.score_pHighScore) "append" commonSeps.FORWARD_SLASH) "append" self.scoreString_pHighScore)))
(do
  (set HighScore.__tostring (fn [self]
      (self:toString))))
HighScore

