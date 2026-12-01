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
(var AcceptableResponseGenerator {})
(tset package.loaded "org.allbinary.logic.communication.http.AcceptableResponseGenerator" AcceptableResponseGenerator)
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
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set AcceptableResponseGenerator.__index AcceptableResponseGenerator)
(set AcceptableResponseGenerator.className "AcceptableResponseGenerator")
(set AcceptableResponseGenerator.javaClassName "org.allbinary.logic.communication.http.AcceptableResponseGenerator")
(fn AcceptableResponseGenerator._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn AcceptableResponseGenerator.getInstance []
  AcceptableResponseGenerator.instance_f)
(fn AcceptableResponseGenerator._jinit [self]
  (AcceptableResponseGenerator._init_fields self)
  self)
(fn AcceptableResponseGenerator.new [...]
  (var self (setmetatable {} AcceptableResponseGenerator))
  (AcceptableResponseGenerator._jinit self ...)
  self)
(fn AcceptableResponseGenerator.get [self httpServletRequest]
  (var commonStrings (CommonStrings.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (var acceptableResponseUtil (AcceptableResponseUtil.getInstance))
      (var acceptable (httpServletRequest:getHeader "accept"))
      (var result (acceptableResponseUtil:getTagName 0))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTP"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Request Type: ") ((. (require "allbinary_java") "to_string") acceptable)) self commonStrings.GET)))
      (if (not (rawequal acceptable nil))
        (do
          (var size (acceptableResponseUtil:size))
          (for [index 0 (- size 1)]
            (if (rawequal (or (or (and (< acceptable (acceptableResponseUtil:get index)) (- 1)) (and (> acceptable (acceptableResponseUtil:get index)) 1)) 0) 0)
              (do
                (set result (acceptableResponseUtil:getTagName index)))))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTP"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Response Type: ") ((. (require "allbinary_java") "to_string") result)) self commonStrings.GET)))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPERROR"))
        (do
          (self.logUtil:put commonStrings.EXCEPTION self commonStrings.GET e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(set AcceptableResponseGenerator.instance_f (AcceptableResponseGenerator.new))
AcceptableResponseGenerator

