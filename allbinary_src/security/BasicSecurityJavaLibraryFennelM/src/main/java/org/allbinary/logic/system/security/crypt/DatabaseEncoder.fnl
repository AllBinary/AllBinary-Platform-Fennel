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
;; package org.allbinary.logic.system.security.crypt
(var DatabaseEncoder {})
(tset package.loaded "org.allbinary.logic.system.security.crypt.DatabaseEncoder" DatabaseEncoder)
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
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var Tokenizer (java_lazy "org.allbinary.logic.string.tokens.Tokenizer"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set DatabaseEncoder.__index DatabaseEncoder)
(set DatabaseEncoder.className "DatabaseEncoder")
(set DatabaseEncoder.javaClassName "org.allbinary.logic.system.security.crypt.DatabaseEncoder")
(fn DatabaseEncoder._jinit [self]
  self)
(fn DatabaseEncoder.new [...]
  (var self (setmetatable {} DatabaseEncoder))
  (DatabaseEncoder._jinit self ...)
  self)
(fn DatabaseEncoder.encode [value]
  (var (try_ok try_error try_value) (pcall (fn []
      (var array value)
      (var stringBuffer (StringMaker.new))
      (for [index 0 (- (or array.n (length array)) 1)]
        (stringBuffer:append (tostring (. array (+ index 1))))
        (if (< index (- (or array.n (length array)) 1))
          (do
            (stringBuffer:append (. (CommonSeps.getInstance) "SPACE")))))
      (do
        (values "__jreturn" (tostring stringBuffer))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (PreLogUtil.putOE commonStrings.EXCEPTION "DatabaseEncoder" "decode" e)
      (. (StringUtil.getInstance) "EMPTY_STRING"))
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn DatabaseEncoder.decode [value]
  (var (try_ok try_error try_value) (pcall (fn []
      (var tokenizer (Tokenizer.new (. (CommonSeps.getInstance) "SPACE")))
      (var vector (tokenizer:getTokensFromString value (BasicArrayListD.new)))
      (var size (vector:size))
      (var decode (java_typed_array "B" (java_new_array 0 size)))
      (var byteOfData nil)
      (for [index 0 (- size 1)]
        (set byteOfData (. vector.objectArray (+ index 1)))
        (tset decode (+ index 1) ((. (require "java.lang.Byte") "parseByte") byteOfData)))
      (do
        (values "__jreturn" decode)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (PreLogUtil.putSE commonStrings.EXCEPTION "DatabaseEncoder" "decode" e)
      (. (NullUtil.getInstance) "NULL_BYTE_ARRAY"))
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
DatabaseEncoder

