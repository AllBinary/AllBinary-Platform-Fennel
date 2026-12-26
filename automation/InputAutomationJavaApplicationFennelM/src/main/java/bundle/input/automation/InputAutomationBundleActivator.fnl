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
;; package bundle.input.automation
(var InputAutomationBundleActivator {})
(tset package.loaded "bundle.input.automation.InputAutomationBundleActivator" InputAutomationBundleActivator)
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
(var BundleActivator (java_lazy "org.osgi.framework.BundleActivator"))
(var BundleContext (java_lazy "org.osgi.framework.BundleContext"))
(var InputAutomationConfigurationModuleChangeListener (java_lazy "bundle.input.automation.module.configuration.InputAutomationConfigurationModuleChangeListener"))
(var InputAutomationRobotChangeListener (java_lazy "bundle.input.automation.robot.InputAutomationRobotChangeListener"))
(var InputAutomationJFrame (java_lazy "org.allbinary.input.automation.InputAutomationJFrame"))
(var InputAutomationModuleServiceConsumer (java_lazy "org.allbinary.input.automation.module.osgi.InputAutomationModuleServiceConsumer"))
(var InputAutomationNewBundleRunnable (java_lazy "org.allbinary.input.automation.module.osgi.InputAutomationNewBundleRunnable"))
(var InputAutomationServiceFactory (java_lazy "org.allbinary.input.automation.osgi.InputAutomationServiceFactory"))
(var InputAutomationRobotServiceConsumer (java_lazy "org.allbinary.input.automation.robot.osgi.InputAutomationRobotServiceConsumer"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var OSGIActivatorUtil (java_lazy "org.allbinary.osgi.OSGIActivatorUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var InputAutomationBundleActivatorListenerInterface (require "bundle.input.automation.InputAutomationBundleActivatorListenerInterface"))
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
(set InputAutomationBundleActivator.__index InputAutomationBundleActivator)
(set InputAutomationBundleActivator.className "InputAutomationBundleActivator")
(set InputAutomationBundleActivator.javaClassName "bundle.input.automation.InputAutomationBundleActivator")
(set InputAutomationBundleActivator.java_implements " BundleActivator InputAutomationBundleActivatorListenerInterface ")
(do
  (set InputAutomationBundleActivator.java_interfaces (fn []
      [BundleActivator InputAutomationBundleActivatorListenerInterface])))
(fn InputAutomationBundleActivator._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance)))
(fn InputAutomationBundleActivator._jinit [self]
  (InputAutomationBundleActivator._init_fields self)
  self)
(fn InputAutomationBundleActivator.new []
  (InputAutomationBundleActivator._jinit (setmetatable {} InputAutomationBundleActivator)))
(fn InputAutomationBundleActivator.getBundleContext []
  InputAutomationBundleActivator.bundleContext)
(fn InputAutomationBundleActivator.start [self bundleContext]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self self.commonStrings.START)
      (set InputAutomationBundleActivator.bundleContext bundleContext)
      (set InputAutomationBundleActivator.moduleManagementThread ((. (require "java.lang.Thread") "new") (InputAutomationNewBundleRunnable.new self)))
      (InputAutomationBundleActivator.moduleManagementThread:start)
      (InputAutomationJFrame.create self)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.START e)
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn InputAutomationBundleActivator.registerAsService [self]
  (OSGIActivatorUtil.registerAsService (self:getBundleContext) (InputAutomationServiceFactory.getInstance) InputAutomationConfigurationModuleChangeListener.javaClassName)
  (OSGIActivatorUtil.registerAsService (self:getBundleContext) (InputAutomationServiceFactory.getInstance) InputAutomationRobotChangeListener.javaClassName)
  (values))
(fn InputAutomationBundleActivator.useServices [self]
  (: (InputAutomationRobotServiceConsumer.new (self:getBundleContext)) "process")
  (: (InputAutomationModuleServiceConsumer.new (self:getBundleContext)) "process")
  (values))
(fn InputAutomationBundleActivator.stop [self context]
  (self.logUtil:putF self.commonStrings.START self "stop")
  (if (not (rawequal (InputAutomationJFrame.getInstance) nil))
    (do
      (InputAutomationJFrame.destroy))
    (do
      (self.logUtil:putF "Nothing to stop" self "stop"))))
(set InputAutomationBundleActivator.moduleManagementThread nil)
(set InputAutomationBundleActivator.bundleContext nil)
InputAutomationBundleActivator

