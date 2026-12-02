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
;; package workflows.template.data
(var BasicWorkFlow {})
(tset package.loaded "workflows.template.data.BasicWorkFlow" BasicWorkFlow)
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
(var TagSupport (java_lazy "javax.servlet.jsp.tagext.TagSupport"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var ValidationComponentInterface (java_lazy "org.allbinary.logic.control.validate.ValidationComponentInterface"))
(var WorkFlowData (java_lazy "org.allbinary.logic.control.workflow.WorkFlowData"))
(var WorkFlowInterface (java_lazy "org.allbinary.logic.control.workflow.WorkFlowInterface"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var ServiceClientInformationInterfaceFactory (java_lazy "org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory"))
(var TransformFactory (java_lazy "org.allbinary.logic.visual.transform.TransformFactory"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set BasicWorkFlow.javaClassName "workflows.template.data.BasicWorkFlow")
(set BasicWorkFlow.java_implements " WorkFlowInterface ")
(do
  (set BasicWorkFlow.java_interfaces (fn []
      [WorkFlowInterface])))
(fn BasicWorkFlow._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
  (if (= self.validationDomNodeInterface nil)
    (do
      (set self.validationDomNodeInterface nil)))
  (if (= self.propertiesHashMap nil)
    (do
      (set self.propertiesHashMap nil)))
  (if (= self.pageContext nil)
    (do
      (set self.pageContext nil))))
(fn BasicWorkFlow._jinit [self propertiesHashMap pageContext]
  (BasicWorkFlow._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "WORKFLOW"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Properties: ") ((. (require "allbinary_java") "to_string") (tostring propertiesHashMap))) self "BasicWorkFlow()")))
  (set self.propertiesHashMap propertiesHashMap)
  (set self.pageContext pageContext)
  (set self.validationDomNodeInterface (: (TransformFactory.getInstance) "getInstance" self.abeClientInformation propertiesHashMap pageContext))
  self)
(fn BasicWorkFlow.new [...]
  (var self (setmetatable {} BasicWorkFlow))
  (BasicWorkFlow._jinit self ...)
  self)
(fn BasicWorkFlow.getName [self]
  (: (self:getPropertiesHashMap) "get" (. (WorkFlowData.getInstance) "NAME")))
(fn BasicWorkFlow.getPropertiesHashMap [self]
  self.propertiesHashMap)
(fn BasicWorkFlow.getPageContext [self]
  self.pageContext)
(fn BasicWorkFlow.process [self]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "WORKFLOW"))
    (do
      (self.logUtil:putF self.commonStrings.START self self.commonStrings.PROCESS)))
  (if (self.validationDomNodeInterface:isValid)
    (do
      (: (self.pageContext:getOut) "print" (self.validationDomNodeInterface:view))
      (tostring TagSupport.EVAL_BODY_INCLUDE))
    (do
      (: (self.pageContext:getOut) "print" (self.validationDomNodeInterface:validationInfo))
      (tostring TagSupport.SKIP_BODY))))
BasicWorkFlow

