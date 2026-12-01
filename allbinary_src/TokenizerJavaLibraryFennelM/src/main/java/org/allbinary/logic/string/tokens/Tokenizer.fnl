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
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (. (require name) key)) "__newindex" (fn [_ key value]
      (tset (require name) key value))}))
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
(fn java_idiv [a b]
  (var q (/ a b))
  (if (< q 0)
    (do
      (math.ceil q))
    (do
      (math.floor q))))
(fn java_int [value]
  (if (= (type value) "string")
    (do
      (var (ok code) (pcall utf8.codepoint value))
      (if (and ok (not= code nil))
        (do
          code)
        (do
          (or (string.byte value) 0))))
    (do
      (if (< value 0)
        (do
          (math.tointeger (math.ceil value)))
        (do
          (math.tointeger (math.floor value)))))))
(set Tokenizer.__index Tokenizer)
(set Tokenizer.className "Tokenizer")
(set Tokenizer.javaClassName "org.allbinary.logic.string.tokens.Tokenizer")
(fn Tokenizer._init_fields [self]
  (if (= self.sep nil)
    (do
      (set self.sep nil)))
  (set self.endSep (. (StringUtil.getInstance) "EMPTY_STRING")))
(fn Tokenizer._jinit [self sep]
  (Tokenizer._init_fields self)
  (if (rawequal (: (TsUtil.getInstance) "compareTo" sep (. (StringUtil.getInstance) "EMPTY_STRING")) 0)
    (do
      (error ((. (require "java.lang.Exception") "new") "Sep provided is not valid") 0)))
  (set self.sep sep)
  self)
(fn Tokenizer.new [...]
  (var self (setmetatable {} Tokenizer))
  (Tokenizer._jinit self ...)
  self)
(fn Tokenizer.setSep [self sep]
  (set self.sep sep))
(fn Tokenizer.setEndSep [self endSep]
  (set self.endSep endSep))
(fn Tokenizer.getInsideSep [self string_]
  (var tokenList (BasicArrayListD.new))
  (var index 0)
  (var size (length string_))
  (var jf_brk_19 false)
  (while (and (not jf_brk_19) (< index size))
    (set index (- (or (string.find string_ self.sep (+ index 1) true) 0) 1))
    (if (not (rawequal index (- 1)))
      (do
        (var end_ (- (or (string.find string_ self.endSep (+ (+ index (length self.sep)) 1) true) 0) 1))
        (if (not (rawequal end_ (- 1)))
          (do
            (tokenList:add (string.sub string_ (+ (+ index (length self.sep)) 1) (- end_ (- (length self.endSep) 1))))
            (set index (+ end_ (length self.endSep))))))
      (do
        (set jf_brk_19 true))))
  tokenList)
(fn Tokenizer.getTokensFromString [self string_ tokenVector]
  (var index 0)
  (var end_ 0)
  (var jf_brk_21 false)
  (while (and (not jf_brk_21) (< index (length string_)))
    (set end_ (- (or (string.find string_ self.sep (+ index 1) true) 0) 1))
    (if (not (rawequal end_ (- 1)))
      (do
        (tokenVector:add (string.sub string_ (+ index 1) end_))
        (set index (+ end_ (length self.sep))))
      (do
        (tokenVector:add (string.sub string_ (+ index 1) (length string_)))
        (set jf_brk_21 true))))
  tokenVector)
(fn Tokenizer.getTokens [self stringVector]
  (var tokenHashtable (: (StdUtil.getInstance) "createHashtable"))
  (var string_ (. (StringUtil.getInstance) "EMPTY_STRING"))
  (var end_ 0)
  (var size (stringVector:size))
  (for [index 0 (- size 1)]
    (set string_ (. stringVector.objectArray (+ index 1)))
    (set end_ (- (or (string.find string_ self.sep 1 true) 0) 1))
    (if (>= end_ 0)
      (do
        (tokenHashtable:put (string.sub string_ (+ 0 1) end_) (string.sub string_ (+ (+ end_ 1) 1) (length string_))))))
  tokenHashtable)
Tokenizer

