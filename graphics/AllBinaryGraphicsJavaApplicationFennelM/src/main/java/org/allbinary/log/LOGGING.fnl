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
;; package org.allbinary.log
(var LOGGING {})
(tset package.loaded "org.allbinary.log.LOGGING" LOGGING)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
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
(set LOGGING.__index LOGGING)
(set LOGGING.className "LOGGING")
(set LOGGING.javaClassName "org.allbinary.log.LOGGING")
(fn LOGGING._init_fields [self]
  (if (= self.name_f_pLOGGING nil)
    (do
      (set self.name_f_pLOGGING nil))))
(fn LOGGING._jinit [self value]
  (LOGGING._init_fields self)
  (set self.name_f_pLOGGING value)
  (LOGGING.logging:add value)
  self)
(fn LOGGING.new [...]
  (var self (setmetatable {} LOGGING))
  (LOGGING._jinit self ...)
  self)
(fn LOGGING.contains [logType]
  (LOGGING.logging:contains ((. (require "allbinary_java") "to_string") logType)))
(fn LOGGING.toString [self]
  self.name_f_pLOGGING)
(do
  (set LOGGING.__tostring (fn [self]
      (self:toString))))
(set LOGGING.logging (BasicArrayListD.new))
(set LOGGING.GRAPHICSPAINT (LOGGING.new "Graphics Paint"))
(set LOGGING.GRAPHICSCREATION (LOGGING.new "Graphics Creation"))
(set LOGGING.GRAPHICSDELETION (LOGGING.new "Graphics Deletion"))
(set LOGGING.LOADINGERROR (LOGGING.new "Loading Error"))
(set LOGGING.MENUEVENT (LOGGING.new "Menu Action Event"))
(set LOGGING.MOUSEEVENT (LOGGING.new "Mouse Action Event"))
(set LOGGING.KEYEVENT (LOGGING.new "Keyboard Action Event"))
(set LOGGING.ACTIONEVENT (LOGGING.new "Action Event"))
(set LOGGING.ADJUSTMENTEVENT (LOGGING.new "Adjustment Action Event"))
(set LOGGING.COMPONENTEVENT (LOGGING.new "Component Action Event"))
(set LOGGING.CONTAINEREVENT (LOGGING.new "Container Action Event"))
(set LOGGING.FOCUSEVENT (LOGGING.new "Focus Action Event"))
(set LOGGING.HIERARCHYEVENT (LOGGING.new "Hierarchy Action Event"))
(set LOGGING.INPUTEVENT (LOGGING.new "Input Action Event"))
(set LOGGING.INVOCATIONEVENT (LOGGING.new "Invocation Action Event"))
(set LOGGING.ITEMEVENT (LOGGING.new "Item Action Event"))
(set LOGGING.PAINTEVENT (LOGGING.new "Paint Action Event"))
(set LOGGING.TEXTEVENT (LOGGING.new "Text Action Event"))
(set LOGGING.WINDOWEVENT (LOGGING.new "Window Action Event"))
LOGGING

