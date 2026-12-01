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
;; package org.allbinary.graphics.j2me
(var StatusFactory {})
(tset package.loaded "org.allbinary.graphics.j2me.StatusFactory" StatusFactory)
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
(var MyFrame (java_lazy "org.allbinary.graphics.j2me.MyFrame"))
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
(set StatusFactory.__index StatusFactory)
(set StatusFactory.className "StatusFactory")
(set StatusFactory.javaClassName "org.allbinary.graphics.j2me.StatusFactory")
(fn StatusFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.SETSTATUS "setStatus")
  (set self.STATUS_LABEL "Status: "))
(fn StatusFactory._jinit [self]
  (StatusFactory._init_fields self)
  self)
(fn StatusFactory.new []
  (StatusFactory._jinit (setmetatable {} StatusFactory)))
(fn StatusFactory.getInstance []
  StatusFactory.instance_f)
(fn StatusFactory.setStatusNoLog [self status]
  (MyFrame.statusJLabel:setText status)
  (values))
(fn StatusFactory.setStatus [self status]
  (self:setStatusNoLog status)
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") self.STATUS_LABEL) ((. (require "allbinary_java") "to_string") status)) self self.SETSTATUS)
  (values))
(set StatusFactory.instance_f (StatusFactory.new))
StatusFactory

