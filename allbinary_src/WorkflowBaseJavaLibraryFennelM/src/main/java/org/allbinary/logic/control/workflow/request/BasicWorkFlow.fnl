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
;; package org.allbinary.logic.control.workflow.request
(var BasicWorkFlow {})
(tset package.loaded "org.allbinary.logic.control.workflow.request.BasicWorkFlow" BasicWorkFlow)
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
(var Calendar (java_lazy "java.util.Calendar"))
(var HashMap (java_lazy "java.util.HashMap"))
(var Set (java_lazy "java.util.Set"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var DomDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentHelper"))
(var XmlDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.XmlDocumentHelper"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var RequestParams (java_lazy "org.allbinary.logic.communication.http.request.RequestParams"))
(var WeblisketSession (java_lazy "org.allbinary.logic.communication.http.request.session.WeblisketSession"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var WorkFlowData (java_lazy "org.allbinary.logic.control.workflow.WorkFlowData"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set BasicWorkFlow.__index BasicWorkFlow)
(set BasicWorkFlow.className "BasicWorkFlow")
(set BasicWorkFlow.javaClassName "org.allbinary.logic.control.workflow.request.BasicWorkFlow")
(fn BasicWorkFlow._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.workFlowDoc nil)
    (do
      (set self.workFlowDoc nil)))
  (if (= self.workFlowName nil)
    (do
      (set self.workFlowName nil)))
  (if (= self.storeName nil)
    (do
      (set self.storeName nil))))
(fn BasicWorkFlow._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (BasicWorkFlow._new0 self ...)) (= count 2)
    (do
      (BasicWorkFlow._new2 self ...)) (= count 1)
    (do
      (BasicWorkFlow._new1 self ...))
    (do
      (error (.. "No constructor of BasicWorkFlow takes " (.. count " arguments")))
      (values))))
(fn BasicWorkFlow.new [...]
  (var self (setmetatable {} BasicWorkFlow))
  (BasicWorkFlow._jinit self ...)
  self)
(fn BasicWorkFlow._new0 [self]
  (BasicWorkFlow._init_fields self)
  (set self.workFlowName (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.workFlowDoc (DomDocumentHelper.create))
  (var workFlowNode (self.workFlowDoc:createElement (. (WorkFlowData.getInstance) "WORKFLOW")))
  (self.workFlowDoc:appendChild workFlowNode)
  self)
(fn BasicWorkFlow._new2 [self hashMap pageContext]
  (BasicWorkFlow._init_fields self)
  (var weblisketSession (WeblisketSession.new hashMap pageContext))
  (set self.storeName (weblisketSession:getStoreName))
  (var requestHashMap (: (RequestParams.new pageContext) "toHashMap"))
  (set self.workFlowName (requestHashMap:get (. (WorkFlowData.getInstance) "NAME")))
  (set self.workFlowDoc (DomDocumentHelper.create (requestHashMap:get (. (WorkFlowData.getInstance) "DATA"))))
  self)
(fn BasicWorkFlow._new1 [self hashMap]
  (BasicWorkFlow._init_fields self)
  (set self.workFlowName (hashMap:get (. (WorkFlowData.getInstance) "NAME")))
  (set self.storeName (hashMap:get (. (StoreFrontData.getInstance) "NAME")))
  (set self.workFlowDoc (DomDocumentHelper.create (hashMap:get (. (WorkFlowData.getInstance) "DATA"))))
  self)
(fn BasicWorkFlow.getName [self]
  self.workFlowName)
(fn BasicWorkFlow.getStoreName [self]
  self.storeName)
(fn BasicWorkFlow.getKey [self]
  (self:getName))
(fn BasicWorkFlow.toVector [self]
  (var values_jf (BasicArrayListD.new))
  (values_jf:add self.workFlowName)
  (values_jf:add self.storeName)
  (values_jf:add (XmlDocumentHelper.toString self.workFlowDoc))
  (var calendar (Calendar.getInstance))
  (var time (tostring (tostring (calendar:getTimeInMillis))))
  (values_jf:add time)
  (values_jf:add time)
  values_jf)
(fn BasicWorkFlow.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put (. (WorkFlowData.getInstance) "NAME") self.workFlowName)
  (hashMap:put (. (StoreFrontData.getInstance) "NAME") self.storeName)
  (hashMap:put (. (WorkFlowData.getInstance) "DATA") (XmlDocumentHelper.toString self.workFlowDoc))
  (var calendar (Calendar.getInstance))
  (var time (tostring (tostring (calendar:getTimeInMillis))))
  (hashMap:put (. (EntryData.getInstance) "LASTMODIFIED") time)
  hashMap)
(fn BasicWorkFlow.toXmlNode [self document]
  (var (try_ok try_error try_value) (pcall (fn []
      (var hashMap (self:toHashMap))
      (var keySet (hashMap:keySet))
      (var node (document:createElement (. (WorkFlowData.getInstance) "WORKFLOW")))
      (var nameArray (keySet:toArray))
      (var size (or nameArray.n (length nameArray)))
      (for [index 0 (- size 1)]
        (var name (. nameArray (+ index 1)))
        (var value (hashMap:get name))
        (node:appendChild (ModDomHelper.createNameValueNodes document name value)))
      (do
        (values "__jreturn" node)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "toXmlNode()" e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn BasicWorkFlow.toXmlDoc [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" self.workFlowDoc)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "toXmlDoc()" e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn BasicWorkFlow.isValid [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var returnBoolean true)
      (if (rawequal self.workFlowName nil)
        (do
          (set returnBoolean false)))
      (do
        (values "__jreturn" returnBoolean)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put "Failed to validate" self self.commonStrings.IS_VALID e)))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn BasicWorkFlow.validationInfo [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringBuffer (StringMaker.new))
      (if (rawequal self.workFlowName nil)
        (do
          (stringBuffer:append "No WorkFlow name specified.")))
      (do
        (values "__jreturn" (tostring stringBuffer))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
        (do
          (self.logUtil:put "Failed to generate validation error info" self "validationInfo()" e)))
      "Error Getting Validation Info")
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn BasicWorkFlow.toValidationInfoDoc [self]
  nil)
(fn BasicWorkFlow.toValidationInfoNode [self document]
  nil)
BasicWorkFlow

