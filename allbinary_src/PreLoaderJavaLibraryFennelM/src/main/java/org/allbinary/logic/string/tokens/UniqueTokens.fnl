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
(var UniqueTokens {})
(tset package.loaded "org.allbinary.logic.string.tokens.UniqueTokens" UniqueTokens)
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
(var HashSet (java_lazy "java.util.HashSet"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var Replace (java_lazy "org.allbinary.logic.string.regex.replace.Replace"))
(var CommonPhoneStrings (java_lazy "org.allbinary.string.CommonPhoneStrings"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var Tokenizer (java_lazy "org.allbinary.logic.string.tokens.Tokenizer"))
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
(set UniqueTokens.__index UniqueTokens)
(set UniqueTokens.className "UniqueTokens")
(set UniqueTokens.javaClassName "org.allbinary.logic.string.tokens.UniqueTokens")
(fn UniqueTokens._init_fields [self]
  (set self.specialCharacters_pUniqueTokens (BasicArrayListD.new)))
(fn UniqueTokens._jinit [self]
  (UniqueTokens._init_fields self)
  (self.specialCharacters_pUniqueTokens:add "!")
  (self.specialCharacters_pUniqueTokens:add "@")
  (self.specialCharacters_pUniqueTokens:add (. (CommonPhoneStrings.getInstance) "POUND"))
  (self.specialCharacters_pUniqueTokens:add "$")
  (self.specialCharacters_pUniqueTokens:add "%")
  (self.specialCharacters_pUniqueTokens:add "^")
  (self.specialCharacters_pUniqueTokens:add (. (CommonSeps.getInstance) "AMPERSAND"))
  (self.specialCharacters_pUniqueTokens:add (. (CommonPhoneStrings.getInstance) "STAR"))
  (self.specialCharacters_pUniqueTokens:add "(")
  (self.specialCharacters_pUniqueTokens:add ")")
  (self.specialCharacters_pUniqueTokens:add "-")
  (self.specialCharacters_pUniqueTokens:add "_")
  (self.specialCharacters_pUniqueTokens:add "+")
  (self.specialCharacters_pUniqueTokens:add "=")
  (self.specialCharacters_pUniqueTokens:add "\\")
  (self.specialCharacters_pUniqueTokens:add "|")
  (self.specialCharacters_pUniqueTokens:add (. (AbPathData.getInstance) "EXTENSION_SEP"))
  (self.specialCharacters_pUniqueTokens:add ",")
  (self.specialCharacters_pUniqueTokens:add "<")
  (self.specialCharacters_pUniqueTokens:add ">")
  (self.specialCharacters_pUniqueTokens:add "?")
  (self.specialCharacters_pUniqueTokens:add "/")
  (self.specialCharacters_pUniqueTokens:add "~")
  (self.specialCharacters_pUniqueTokens:add "`")
  self)
(fn UniqueTokens.new [...]
  (var self (setmetatable {} UniqueTokens))
  (UniqueTokens._jinit self ...)
  self)
(fn UniqueTokens.getWhithoutDashesAndSkipNumberOnlyTokens [self stringVector]
  (var (try_ok try_error try_value) (pcall (fn []
      (var hashSet (HashSet.new))
      (var index 0)
      (var commonSeps (CommonSeps.getInstance))
      (while (< index (stringVector:size))
        (var keywords (stringVector:get index))
        (var tokenizer (Tokenizer.new commonSeps.COMMA))
        (var keywordVector (tokenizer:getTokensFromString keywords (BasicArrayListD.new)))
        (do
          (var forIndex 0)
          (while (< forIndex (keywordVector:size))
            (var cleanString (keywordVector:get forIndex))
            (set cleanString ((. string "match") cleanString "^%s*(.-)%s*$"))
            (if (not (rawequal (- (or (string.find cleanString "-" 1 true) 0) 1) (- 1)))
              (do
                (set cleanString (: (Replace.new "-" commonSeps.SPACE) "all" cleanString))))
            (hashSet:add cleanString)
            (if (not (rawequal (- (or (string.find cleanString " " 1 true) 0) 1) (- 1)))
              (do
                (var spaceTokenizer (Tokenizer.new commonSeps.SPACE))
                (var subKeywordVector (spaceTokenizer:getTokensFromString cleanString (BasicArrayListD.new)))
                (do
                  (var spaceIndex 0)
                  (while (< spaceIndex (subKeywordVector:size))
                    (var subCleanString (subKeywordVector:get spaceIndex))
                    (if (and (not (pick-values 1 (self:isSpecialCharacter subCleanString))) (not (pick-values 1 (self:numberOnly subCleanString))))
                      (do
                        (hashSet:add subCleanString)))
                    (set spaceIndex (- (band (+ (+ spaceIndex 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))))
            (set forIndex (- (band (+ (+ forIndex 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
        (set index (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
      (do
        (values "__jreturn" hashSet)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn UniqueTokens.numberOnly [self subCleaningString]
  (var jf_ret_23 false)
  (var jf_val_23 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      ((. (require "java.lang.Integer") "parseInt") subCleaningString)
      (do
        (values "__jreturn" true)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "NumberFormatException")
        (do
          (set try_ok true)
          (var e try_error)
          (set jf_ret_23 true) (set jf_val_23 false)))))
  (if jf_ret_23 jf_val_23
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn UniqueTokens.isSpecialCharacter [self subCleaningString]
  (var jf_ret_25 false)
  (var jf_val_25 nil)
  (for [index 0 (- (self.specialCharacters_pUniqueTokens:size) 1) &until jf_ret_25]
    (if (rawequal (or (or (and (< subCleaningString (self.specialCharacters_pUniqueTokens:get index)) (- 1)) (and (> subCleaningString (self.specialCharacters_pUniqueTokens:get index)) 1)) 0) 0)
      (do
        (set jf_ret_25 true) (set jf_val_25 true))))
  (if jf_ret_25 jf_val_25
    (do
    false)))
UniqueTokens

