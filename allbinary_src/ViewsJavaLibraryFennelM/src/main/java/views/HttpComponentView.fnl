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
;; package views
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var HttpComponentView {})
(tset package.loaded "views.HttpComponentView" HttpComponentView)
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
(var DomNodeHelper (java_lazy "org.allbinary.data.tree.dom.DomNodeHelper"))
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var XmlDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.XmlDocumentHelper"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var ServiceClientInformationInterfaceFactory (java_lazy "org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory"))
(var BasicTransformer (java_lazy "org.allbinary.logic.visual.transform.BasicTransformer"))
(var TransformInterface (java_lazy "org.allbinary.logic.visual.transform.TransformInterface"))
(var TransformDocumentInterface (java_lazy "org.allbinary.logic.visual.transform.data.TransformDocumentInterface"))
(var TransformHttpRequestDocumentFactory (java_lazy "org.allbinary.logic.visual.transform.data.TransformHttpRequestDocumentFactory"))
(var TransformInfoHttpComposite (require "org.allbinary.logic.visual.transform.info.TransformInfoHttpComposite"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
(fn java_super [class name count]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_17) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_17 true) (set jf_val_17 method)))
    (when (not jf_ret_17)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_17 true) (set jf_val_17 method)))
      (when (not jf_ret_17)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_17 jf_val_17
    (do
    (. class name))))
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
(set HttpComponentView.__index HttpComponentView)
(set HttpComponentView.className "HttpComponentView")
(set HttpComponentView.javaClassName "views.HttpComponentView")
(setmetatable HttpComponentView {"__index" TransformInfoHttpComposite})
(set HttpComponentView.java_implements " TransformInterface ")
(do
  (set HttpComponentView.java_interfaces (fn []
      [TransformInterface])))
(fn HttpComponentView._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
  (if (= self.domNodeInterfaceVector nil)
    (do
      (set self.domNodeInterfaceVector nil)))
  (if (= self.transformDocumentInterface nil)
    (do
      (set self.transformDocumentInterface nil)))
  (set self.NO_TYPE 0))
(fn HttpComponentView._jinit [self transformInfoInterface]
  (java_super_init TransformInfoHttpComposite self transformInfoInterface)
  (HttpComponentView._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "View Name: ") ((. (require "allbinary_java") "to_string") (transformInfoInterface:getName))) self self.commonStrings.CONSTRUCTOR)))
  (set self.domNodeInterfaceVector (BasicArrayListD.new))
  (self:setTransformDocumentInterface (TransformHttpRequestDocumentFactory.getInstance (self:getPageContext) (self:getWeblisketSession)))
  self)
(fn HttpComponentView.new [...]
  (var self (setmetatable {} HttpComponentView))
  (HttpComponentView._jinit self ...)
  self)
(fn HttpComponentView.getTypeId [self]
  self.NO_TYPE)
(java_overload HttpComponentView "getTypeId" 0)
(fn HttpComponentView.getTransformDocumentInterface [self]
  self.transformDocumentInterface)
(java_overload HttpComponentView "getTransformDocumentInterface" 0)
(fn HttpComponentView.setTransformDocumentInterface [self transformDocumentInterface]
  (set self.transformDocumentInterface transformDocumentInterface))
(do
  (java_overload HttpComponentView "setTransformDocumentInterface" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "TransformDocumentInterface"))))))
(fn HttpComponentView.addDomNodeInterface [self domNodeInterface]
  (self.domNodeInterfaceVector:add domNodeInterface)
  (values))
(do
  (java_overload HttpComponentView "addDomNodeInterface" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "DomNodeInterface"))))))
(fn HttpComponentView.toXmlDoc [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var size (self.domNodeInterfaceVector:size))
      (for [index 0 (- size 1)]
        (var domNodeInterface (self.domNodeInterfaceVector:get index))
        (: (self.transformDocumentInterface:getBaseNode) "appendChild" (domNodeInterface:toXmlNode (self.transformDocumentInterface:getDoc))))
      (do
        (values "__jreturn" (: (self:getTransformDocumentInterface) "getDoc"))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "toXmlDoc()" e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(java_overload HttpComponentView "toXmlDoc" 0)
(fn HttpComponentView.getDoc [self]
  (var document (: (self:getTransformInfoInterface) "getDataDocument"))
  (var node (DomNodeHelper.getFirstChildElement document))
  (if (not (rawequal node nil))
    (do
      (var dataNode (: (: (self:getTransformDocumentInterface) "getDoc") "importNode" node true))
      (if (not (rawequal dataNode nil))
        (do
          (: (: (self:getTransformDocumentInterface) "getBaseNode") "appendChild" dataNode)))))
  (: (self:getTransformDocumentInterface) "getDoc"))
(java_overload HttpComponentView "getDoc" 0)
(fn HttpComponentView.view [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self:toXmlDoc)
      (var success (XmlDocumentHelper.toString (self:getDoc)))
      (var result (: (BasicTransformer.new self.abeClientInformation (self:getTransformInfoInterface)) "translate" success))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "view()" e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(java_overload HttpComponentView "view" 0)
(fn HttpComponentView.getTransformInfoInterface [self]
  ((java_super TransformInfoHttpComposite "getTransformInfoInterface" 0) self))
(java_overload HttpComponentView "getTransformInfoInterface" 0)
HttpComponentView

