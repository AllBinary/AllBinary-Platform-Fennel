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
;; package org.allbinary.logic.communication.http.request
(var HttpRequestUtil {})
(tset package.loaded "org.allbinary.logic.communication.http.request.HttpRequestUtil" HttpRequestUtil)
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
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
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
(set HttpRequestUtil.__index HttpRequestUtil)
(set HttpRequestUtil.className "HttpRequestUtil")
(set HttpRequestUtil.javaClassName "org.allbinary.logic.communication.http.request.HttpRequestUtil")
(fn HttpRequestUtil.getInstance []
  HttpRequestUtil.instance_f)
(fn HttpRequestUtil._jinit [self]
  self)
(fn HttpRequestUtil.new [...]
  (var self (setmetatable {} HttpRequestUtil))
  (HttpRequestUtil._jinit self ...)
  self)
(fn HttpRequestUtil.getLastSeparatorIndex [self requestPath]
  (var beginIndex (requestPath:lastIndexOf (. (AbPathData.getInstance) "SEPARATOR")))
  (if (< beginIndex 0)
    (do
      (set beginIndex (requestPath:lastIndexOf "\\"))))
  beginIndex)
(fn HttpRequestUtil.generateFileName [self requestPath]
  (var beginIndex (self:getLastSeparatorIndex requestPath))
  (if (< beginIndex 0)
    (do
      requestPath)
    (do
      (string.sub requestPath (+ (+ beginIndex 1) 1)))))
(set HttpRequestUtil.instance_f (HttpRequestUtil.new))
HttpRequestUtil

