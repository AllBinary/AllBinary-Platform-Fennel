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
;; package org.allbinary.logic.string.tokens
(var Tokenizer {})
(tset package.loaded "org.allbinary.logic.string.tokens.Tokenizer" Tokenizer)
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
(var TsUtil (java_lazy "org.allbinary.TsUtil"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set Tokenizer.__index Tokenizer)
(set Tokenizer.className "Tokenizer")
(set Tokenizer.javaClassName "org.allbinary.logic.string.tokens.Tokenizer")
(fn Tokenizer._init_fields [self]
  (if (= self.sep_pTokenizer nil)
    (do
      (set self.sep_pTokenizer nil)))
  (set self.endSep_pTokenizer (. (StringUtil.getInstance) "EMPTY_STRING")))
(fn Tokenizer._jinit [self sep]
  (Tokenizer._init_fields self)
  (if (rawequal (: (TsUtil.getInstance) "compareTo" sep (. (StringUtil.getInstance) "EMPTY_STRING")) 0)
    (do
      (error ((. (require "java.lang.Exception") "new") "Sep provided is not valid") 0)))
  (set self.sep_pTokenizer sep)
  self)
(fn Tokenizer.new [...]
  (var self (setmetatable {} Tokenizer))
  (Tokenizer._jinit self ...)
  self)
(fn Tokenizer.setSep [self sep]
  (set self.sep_pTokenizer sep))
(fn Tokenizer.setEndSep [self endSep]
  (set self.endSep_pTokenizer endSep))
(fn Tokenizer.getInsideSep [self string_]
  (var tokenList (BasicArrayListD.new))
  (var index 0)
  (var size (length string_))
  (var jf_brk_26 false)
  (while (and (not jf_brk_26) (< index size))
    (set index (- (or (string.find string_ self.sep_pTokenizer (+ index 1) true) 0) 1))
    (if (not (rawequal index (- 1)))
      (do
        (var end_ (- (or (string.find string_ self.endSep_pTokenizer (+ (- (band (+ (+ index (length self.sep_pTokenizer)) 0x80000000) 0xFFFFFFFF) 0x80000000) 1) true) 0) 1))
        (if (not (rawequal end_ (- 1)))
          (do
            (tokenList:add (string.sub string_ (+ (- (band (+ (+ index (length self.sep_pTokenizer)) 0x80000000) 0xFFFFFFFF) 0x80000000) 1) (- (band (+ (- end_ (- (length self.endSep_pTokenizer) 1)) 0x80000000) 0xFFFFFFFF) 0x80000000)))
            (set index (- (band (+ (+ end_ (length self.endSep_pTokenizer)) 0x80000000) 0xFFFFFFFF) 0x80000000)))))
      (do
        (set jf_brk_26 true))))
  tokenList)
(fn Tokenizer.getTokensFromString [self string_ tokenVector]
  (var index 0)
  (var end_ 0)
  (var jf_brk_28 false)
  (while (and (not jf_brk_28) (< index (length string_)))
    (set end_ (- (or (string.find string_ self.sep_pTokenizer (+ index 1) true) 0) 1))
    (if (not (rawequal end_ (- 1)))
      (do
        (tokenVector:add (string.sub string_ (+ index 1) end_))
        (set index (- (band (+ (+ end_ (length self.sep_pTokenizer)) 0x80000000) 0xFFFFFFFF) 0x80000000)))
      (do
        (tokenVector:add (string.sub string_ (+ index 1) (length string_)))
        (set jf_brk_28 true))))
  tokenVector)
(fn Tokenizer.getTokens [self stringVector]
  (var tokenHashtable (: (StdUtil.getInstance) "createHashtable"))
  (var string_ (. (StringUtil.getInstance) "EMPTY_STRING"))
  (var end_ 0)
  (var size (stringVector:size))
  (for [index 0 (- size 1)]
    (set string_ (. stringVector.objectArray (+ index 1)))
    (set end_ (- (or (string.find string_ self.sep_pTokenizer 1 true) 0) 1))
    (if (>= end_ 0)
      (do
        (tokenHashtable:put (string.sub string_ (+ 0 1) end_) (string.sub string_ (+ (- (band (+ (+ end_ 1) 0x80000000) 0xFFFFFFFF) 0x80000000) 1) (length string_))))))
  tokenHashtable)
Tokenizer

