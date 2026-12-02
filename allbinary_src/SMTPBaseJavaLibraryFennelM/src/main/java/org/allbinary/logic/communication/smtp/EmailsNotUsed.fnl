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
(var EmailsNotUsed {})
(tset package.loaded "org.allbinary.logic.communication.smtp.EmailsNotUsed" EmailsNotUsed)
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
(var BasicErrorNodeUtil (java_lazy "org.allbinary.data.tree.dom.BasicErrorNodeUtil"))
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var Email (java_lazy "org.allbinary.logic.communication.smtp.Email"))
(var EmailData (java_lazy "org.allbinary.logic.communication.smtp.EmailData"))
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
(set EmailsNotUsed.__index EmailsNotUsed)
(set EmailsNotUsed.className "EmailsNotUsed")
(set EmailsNotUsed.javaClassName "org.allbinary.logic.communication.smtp.EmailsNotUsed")
(set EmailsNotUsed.java_implements " DomNodeInterface ")
(do
  (set EmailsNotUsed.java_interfaces (fn []
      [DomNodeInterface])))
(fn EmailsNotUsed._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.emailInfoVector nil)
    (do
      (set self.emailInfoVector nil))))
(fn EmailsNotUsed._jinit [self]
  (EmailsNotUsed._init_fields self)
  (set self.emailInfoVector (BasicArrayListD.new))
  self)
(fn EmailsNotUsed.new [...]
  (var self (setmetatable {} EmailsNotUsed))
  (EmailsNotUsed._jinit self ...)
  self)
(fn EmailsNotUsed.toXmlNode [self document]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PAYMENT"))
        (do
          (self.logUtil:putF self.commonStrings.START self "toXmlNode")))
      (var node (document:createElement EmailData.NAME))
      (var size (self.emailInfoVector:size))
      (for [index 0 (- size 1)]
        (var email (self.emailInfoVector:get index))
        (var emailNode (email:toXmlNode document))
        (if (not (rawequal emailNode nil))
          (do
            (node:appendChild emailNode))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PAYMENT"))
        (do
          (self.logUtil:putF self.commonStrings.END self "toXmlNode()")))
      (do
        (values "__jreturn" node)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGINGERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "toXmlNode()" e)))
      (var error "Error Processing Order.  Please contact us if error persists.<p/>")
      (BasicErrorNodeUtil.get document error))
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
EmailsNotUsed

