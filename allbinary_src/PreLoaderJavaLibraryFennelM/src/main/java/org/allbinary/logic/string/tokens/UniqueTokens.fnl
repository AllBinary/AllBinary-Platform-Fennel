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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var UniqueTokens {})
(tset package.loaded "org.allbinary.logic.string.tokens.UniqueTokens" UniqueTokens)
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
(var HashSet (java_lazy "java.util.HashSet"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var Replace (java_lazy "org.allbinary.logic.string.regex.replace.Replace"))
(var CommonPhoneStrings (java_lazy "org.allbinary.string.CommonPhoneStrings"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var Tokenizer (java_lazy "org.allbinary.logic.string.tokens.Tokenizer"))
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
(set UniqueTokens.__index UniqueTokens)
(set UniqueTokens.className "UniqueTokens")
(set UniqueTokens.javaClassName "org.allbinary.logic.string.tokens.UniqueTokens")
(fn UniqueTokens._init_fields [self]
  (set self.specialCharacters (BasicArrayListD.new)))
(fn UniqueTokens._jinit [self]
  (UniqueTokens._init_fields self)
  (self.specialCharacters:add "!")
  (self.specialCharacters:add "@")
  (self.specialCharacters:add (. (CommonPhoneStrings.getInstance) "POUND"))
  (self.specialCharacters:add "$")
  (self.specialCharacters:add "%")
  (self.specialCharacters:add "^")
  (self.specialCharacters:add (. (CommonSeps.getInstance) "AMPERSAND"))
  (self.specialCharacters:add (. (CommonPhoneStrings.getInstance) "STAR"))
  (self.specialCharacters:add "(")
  (self.specialCharacters:add ")")
  (self.specialCharacters:add "-")
  (self.specialCharacters:add "_")
  (self.specialCharacters:add "+")
  (self.specialCharacters:add "=")
  (self.specialCharacters:add "\\")
  (self.specialCharacters:add "|")
  (self.specialCharacters:add (. (AbPathData.getInstance) "EXTENSION_SEP"))
  (self.specialCharacters:add ",")
  (self.specialCharacters:add "<")
  (self.specialCharacters:add ">")
  (self.specialCharacters:add "?")
  (self.specialCharacters:add "/")
  (self.specialCharacters:add "~")
  (self.specialCharacters:add "`")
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
        (for [forIndex 0 (- (keywordVector:size) 1)]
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
              (for [spaceIndex 0 (- (subKeywordVector:size) 1)]
                (var subCleanString (subKeywordVector:get spaceIndex))
                (if (and (not (pick-values 1 (self:isSpecialCharacter subCleanString))) (not (pick-values 1 (self:numberOnly subCleanString))))
                  (do
                    (hashSet:add subCleanString)))))))
        (set index (+ index 1)))
      (do
        (values "__jreturn" hashSet)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn UniqueTokens.numberOnly [self subCleaningString]
  (var (try_ok try_error try_value) (pcall (fn []
      (math.tointeger (tonumber subCleaningString))
      (do
        (values "__jreturn" true)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn UniqueTokens.isSpecialCharacter [self subCleaningString]
  (var jf_ret_18 false)
  (var jf_val_18 nil)
  (for [index 0 (- (self.specialCharacters:size) 1) &until jf_ret_18]
    (if (rawequal (or (or (and (< subCleaningString (self.specialCharacters:get index)) (- 1)) (and (> subCleaningString (self.specialCharacters:get index)) 1)) 0) 0)
      (do
        (set jf_ret_18 true) (set jf_val_18 true))))
  (if jf_ret_18 jf_val_18
    (do
    false)))
UniqueTokens

