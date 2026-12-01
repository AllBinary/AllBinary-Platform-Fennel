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
;; package org.allbinary.logic.communication.http
(var AcceptableResponseUtil {})
(tset package.loaded "org.allbinary.logic.communication.http.AcceptableResponseUtil" AcceptableResponseUtil)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var TsUtil (java_lazy "org.allbinary.TsUtil"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var AcceptableResponseFactory (java_lazy "org.allbinary.logic.communication.http.AcceptableResponseFactory"))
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
(set AcceptableResponseUtil.__index AcceptableResponseUtil)
(set AcceptableResponseUtil.className "AcceptableResponseUtil")
(set AcceptableResponseUtil.javaClassName "org.allbinary.logic.communication.http.AcceptableResponseUtil")
(fn AcceptableResponseUtil._init_fields [self]
  (set self.candidateVector (BasicArrayListD.new))
  (set self.tagNameVector (BasicArrayListD.new)))
(fn AcceptableResponseUtil._jinit [self]
  (AcceptableResponseUtil._init_fields self)
  self)
(fn AcceptableResponseUtil.new []
  (AcceptableResponseUtil._jinit (setmetatable {} AcceptableResponseUtil)))
(fn AcceptableResponseUtil.getInstance []
  AcceptableResponseUtil.instance_f)
(fn AcceptableResponseUtil.get [self index]
  (self.candidateVector:get index))
(fn AcceptableResponseUtil.getTagName [self index]
  (self.tagNameVector:get index))
(fn AcceptableResponseUtil.size [self]
  (self.candidateVector:size))
(set AcceptableResponseUtil.instance_f (AcceptableResponseUtil.new))
(do
  (: (TsUtil.getInstance) "hashCode" (. (AcceptableResponseFactory.getInstance) "HTML")))
AcceptableResponseUtil

