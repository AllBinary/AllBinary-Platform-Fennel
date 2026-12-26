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
;; package org.allbinary.input
(var KeySingletonFactory {})
(tset package.loaded "org.allbinary.input.KeySingletonFactory" KeySingletonFactory)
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
(var KeyEvent (java_lazy "java.awt.event.KeyEvent"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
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
(set KeySingletonFactory.__index KeySingletonFactory)
(set KeySingletonFactory.className "KeySingletonFactory")
(set KeySingletonFactory.javaClassName "org.allbinary.input.KeySingletonFactory")
(fn KeySingletonFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn KeySingletonFactory._jinit [self]
  (KeySingletonFactory._init_fields self)
  self)
(fn KeySingletonFactory.new [...]
  (var self (setmetatable {} KeySingletonFactory))
  (KeySingletonFactory._jinit self ...)
  self)
(fn KeySingletonFactory.getHashtable []
  KeySingletonFactory.keyStringHashtable)
(fn KeySingletonFactory.getInstance [index]
  ((. (require "java.lang.Integer") "valueOf") index))
(fn KeySingletonFactory.getArray []
  KeySingletonFactory.keyArray)
(set KeySingletonFactory.keyStringHashtable (: (StdUtil.getInstance) "createHashtable"))
(set KeySingletonFactory.keyArray [48 49 50 51 52 53 54 55 56 57 65 66 67 68 69 70 71 72 73 74 75 76 77 78 79 81 82 83 84 85 86 87 88 89 90 96 97 98 99 100 101 102 103 104 105 144 112 113 114 115 116 117 118 119 120 121 122 123 61440 61441 61442 61443 61444 61445 61446 61447 61448 61449 61450 61451 30 107 65481 256 240 18 65406 150 151 512 192 92 8 65368 161 162 3 20 514 12 93 258 513 44 65312 525 17 28 65485 65489 134 136 129 133 138 139 130 135 137 128 141 132 140 143 131 142 110 127 111 515 40 35 10 61 27 516 517 24 65488 243 160 244 156 242 36 263 155 518 260 259 261 21 262 25 241 225 226 227 224 37 519 153 157 45 31 106 29 520 91 34 33 65487 19 46 521 257 154 65482 222 152 39 522 145 59 108 108 16 47 32 65480 109 9 0 523 65483 38 524])
(do
  (var logUtil (LogUtil.getInstance))
  (var commonStrings (CommonStrings.getInstance))
  (var STATIC_BLOCK "Static Block")
  (var (try_ok try_error try_value) (pcall (fn []
      (for [index 0 (- (or KeySingletonFactory.keyArray.n (length KeySingletonFactory.keyArray)) 1)]
        (var keyAsString (KeyEvent.getKeyText (. KeySingletonFactory.keyArray (+ index 1))))
        (KeySingletonFactory.keyStringHashtable:put keyAsString (. KeySingletonFactory.keyArray (+ index 1)))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (logUtil:put commonStrings.EXCEPTION "KeySingleFactory" STATIC_BLOCK e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
KeySingletonFactory

