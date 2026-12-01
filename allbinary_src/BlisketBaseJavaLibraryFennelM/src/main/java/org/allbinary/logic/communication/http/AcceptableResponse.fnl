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
(var AcceptableResponse {})
(tset package.loaded "org.allbinary.logic.communication.http.AcceptableResponse" AcceptableResponse)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var AcceptableResponseUtil (java_lazy "org.allbinary.logic.communication.http.AcceptableResponseUtil"))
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
(set AcceptableResponse.__index AcceptableResponse)
(set AcceptableResponse.className "AcceptableResponse")
(set AcceptableResponse.javaClassName "org.allbinary.logic.communication.http.AcceptableResponse")
(fn AcceptableResponse._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance)))
(fn AcceptableResponse._jinit [self candidate tagName index]
  (AcceptableResponse._init_fields self)
  (self.logUtil:putF tagName self self.commonStrings.CONSTRUCTOR)
  (var acceptableResponseUtil (AcceptableResponseUtil.getInstance))
  (acceptableResponseUtil.candidateVector:addAt index candidate)
  (acceptableResponseUtil.tagNameVector:addAt index tagName)
  self)
(fn AcceptableResponse.new [...]
  (var self (setmetatable {} AcceptableResponse))
  (AcceptableResponse._jinit self ...)
  self)
AcceptableResponse

