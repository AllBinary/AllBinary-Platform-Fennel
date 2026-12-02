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
;; package org.allbinary.logic.communication.smtp
(var EmailInterface {})
(tset package.loaded "org.allbinary.logic.communication.smtp.EmailInterface" EmailInterface)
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
(var MimeMessage (java_lazy "javax.mail.internet.MimeMessage"))
(var DomNodeInterface (require "org.allbinary.data.tree.dom.DomNodeInterface"))
(var DomDocumentMappingInterface (require "org.allbinary.data.tree.dom.document.mapping.DomDocumentMappingInterface"))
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
(set EmailInterface.__index EmailInterface)
(set EmailInterface.className "EmailInterface")
(set EmailInterface.javaClassName "org.allbinary.logic.communication.smtp.EmailInterface")
(setmetatable EmailInterface {"__index" DomNodeInterface})
(do
  (set EmailInterface.java_interfaces (fn []
      [DomNodeInterface DomDocumentMappingInterface])))
(fn EmailInterface.getDebugInfo [self]
  (error "abstract method getDebugInfo")
  (values))
(fn EmailInterface.getMimeMessage [self]
  (error "abstract method getMimeMessage")
  (values))
(fn EmailInterface.log [self]
  (error "abstract method log")
  (values))
EmailInterface

