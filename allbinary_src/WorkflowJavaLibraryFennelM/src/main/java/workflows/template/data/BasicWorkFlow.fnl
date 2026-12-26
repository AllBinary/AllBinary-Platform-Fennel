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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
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
      (self.logUtil:putF (.. "Properties: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") propertiesHashMap))) self "BasicWorkFlow()")))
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
      ((. (require "java.lang.Integer") "valueOf") TagSupport.EVAL_BODY_INCLUDE))
    (do
      (: (self.pageContext:getOut) "print" (self.validationDomNodeInterface:validationInfo))
      ((. (require "java.lang.Integer") "valueOf") TagSupport.SKIP_BODY))))
BasicWorkFlow

