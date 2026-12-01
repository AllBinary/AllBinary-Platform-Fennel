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
;; package org.allbinary.data.tree.dom
(var BasicErrorNodeUtil {})
(tset package.loaded "org.allbinary.data.tree.dom.BasicErrorNodeUtil" BasicErrorNodeUtil)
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
(var ErrorData (java_lazy "org.allbinary.business.error.ErrorData"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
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
(set BasicErrorNodeUtil.__index BasicErrorNodeUtil)
(set BasicErrorNodeUtil.className "BasicErrorNodeUtil")
(set BasicErrorNodeUtil.javaClassName "org.allbinary.data.tree.dom.BasicErrorNodeUtil")
(fn BasicErrorNodeUtil._jinit [self]
  self)
(fn BasicErrorNodeUtil.new [...]
  (var self (setmetatable {} BasicErrorNodeUtil))
  (BasicErrorNodeUtil._jinit self ...)
  self)
(fn BasicErrorNodeUtil.get [document errorText]
  (var (try_ok try_error try_value) (pcall (fn []
      (var node (document:createElement (. (ErrorData.getInstance) "NAME")))
      (node:appendChild (ModDomHelper.createNameValueNodes document (. (ErrorData.getInstance) "TEXT") errorText))
      (do
        (values "__jreturn" node)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error ((. (require "java.lang.Exception") "new") "Error Node Creation Failure") 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
BasicErrorNodeUtil

