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
;; package taghelpers
(var ViewHelper {})
(tset package.loaded "taghelpers.ViewHelper" ViewHelper)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var ServiceClientInformationInterfaceFactory (java_lazy "org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory"))
(var TransformFactory (java_lazy "org.allbinary.logic.visual.transform.TransformFactory"))
(var TransformInterface (java_lazy "org.allbinary.logic.visual.transform.TransformInterface"))
(var TransformDocumentInterface (java_lazy "org.allbinary.logic.visual.transform.data.TransformDocumentInterface"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set ViewHelper.__index ViewHelper)
(set ViewHelper.className "ViewHelper")
(set ViewHelper.javaClassName "taghelpers.ViewHelper")
(set ViewHelper.java_implements " TransformInterface ")
(do
  (set ViewHelper.java_interfaces (fn []
      [TransformInterface])))
(fn ViewHelper._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
  (if (= self.componentInterface nil)
    (do
      (set self.componentInterface nil)))
  (set self.NO_TYPE 0))
(fn ViewHelper._jinit [self hashMap pageContext]
  (ViewHelper._init_fields self)
  (set self.componentInterface (: (TransformFactory.getInstance) "getInstance" self.abeClientInformation hashMap pageContext))
  self)
(fn ViewHelper.new [...]
  (var self (setmetatable {} ViewHelper))
  (ViewHelper._jinit self ...)
  self)
(fn ViewHelper.getTypeId [self]
  self.NO_TYPE)
(fn ViewHelper.view [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" (self.componentInterface:view))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed to View: ")
      (if (not (rawequal self.componentInterface nil))
        (do
          (set error (.. error (tostring (or (. (getmetatable self.componentInterface) "javaClassName") (. (getmetatable self.componentInterface) "className"))))))
        (do
          (set error (.. error (tostring "Unknown")))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "view()" e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn ViewHelper.toXmlDoc [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "Hmm: ") ((. (require "allbinary_java") "to_string") (: (self.componentInterface:getTransformDocumentInterface) "getDoc")))) 0)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed to View: ")
      (if (not (rawequal self.componentInterface nil))
        (do
          (set error (.. error (tostring (or (. (getmetatable self.componentInterface) "javaClassName") (. (getmetatable self.componentInterface) "className"))))))
        (do
          (set error (.. error (tostring "Unknown")))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "view()" e)))
      (error e 0))))
(fn ViewHelper.getViewObject [self]
  self.componentInterface)
(fn ViewHelper.getTransformInfoInterface [self]
  (self.componentInterface:getTransformInfoInterface))
(fn ViewHelper.getTransformDocumentInterface [self]
  nil)
(fn ViewHelper.setTransformDocumentInterface [self viewDocumentInterface]
  (values))
ViewHelper

