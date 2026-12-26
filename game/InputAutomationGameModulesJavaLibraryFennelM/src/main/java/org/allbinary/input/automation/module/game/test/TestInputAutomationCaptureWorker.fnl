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
;; package org.allbinary.input.automation.module.game.test
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var TestInputAutomationCaptureWorker {})
(tset package.loaded "org.allbinary.input.automation.module.game.test.TestInputAutomationCaptureWorker" TestInputAutomationCaptureWorker)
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
(var Set (java_lazy "java.util.Set"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var AbstractInputAutomationWorker (require "org.allbinary.input.automation.module.AbstractInputAutomationWorker"))
(var InputAutomationActionInterface (java_lazy "org.allbinary.input.automation.module.InputAutomationActionInterface"))
(var GenericProfileAction (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction"))
(var GenericProfileActions (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions"))
(var GenericProfileActionScript (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScript"))
(var CapturedBufferedImagesCacheSingleton (java_lazy "org.allbinary.input.media.image.capture.CapturedBufferedImagesCacheSingleton"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var J2SECacheInterface (java_lazy "org.allbinary.logic.util.cache.J2SECacheInterface"))
(var ImageComparatorConstraintsInterface (java_lazy "org.allbinary.media.image.comparison.ImageComparatorConstraintsInterface"))
(var MotionRectangleConstraintsInterface (java_lazy "org.allbinary.media.image.comparison.motion.MotionRectangleConstraintsInterface"))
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
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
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
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_15 false)
        (var jf_val_15 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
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
(set TestInputAutomationCaptureWorker.__index TestInputAutomationCaptureWorker)
(set TestInputAutomationCaptureWorker.className "TestInputAutomationCaptureWorker")
(set TestInputAutomationCaptureWorker.javaClassName "org.allbinary.input.automation.module.game.test.TestInputAutomationCaptureWorker")
(setmetatable TestInputAutomationCaptureWorker {"__index" AbstractInputAutomationWorker})
(fn TestInputAutomationCaptureWorker._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.genericProfileActions_pTestInputAutomationCaptureWorker nil)
    (do
      (set self.genericProfileActions_pTestInputAutomationCaptureWorker nil)))
  (set self.MESSAGE_pTestInputAutomationCaptureWorker "GenericInputAutomationCaptureWorker")
  (set self.PROCESS_DATA_WORKER_RESULTS_pTestInputAutomationCaptureWorker "processDataWorkerResults")
  (set self.IMAGE_AVAILABLE_SO_PROCESSING_pTestInputAutomationCaptureWorker "Image Available so processing")
  (set self.IMAGE_NOT_AVAILABLE_pTestInputAutomationCaptureWorker "Image Not Available"))
(fn TestInputAutomationCaptureWorker._jinit [self inputAutomationActionInterface genericProfileActions imageComparatorConstraintsInterface motionRectangleConstraintsInterface]
  (java_super_init AbstractInputAutomationWorker self inputAutomationActionInterface)
  (TestInputAutomationCaptureWorker._init_fields self)
  (self.logUtil:putF self.MESSAGE_pTestInputAutomationCaptureWorker self self.commonStrings.CONSTRUCTOR)
  (self:setGenericProfileActions genericProfileActions)
  self)
(fn TestInputAutomationCaptureWorker.new [...]
  (var self (setmetatable {} TestInputAutomationCaptureWorker))
  (TestInputAutomationCaptureWorker._jinit self ...)
  self)
(fn TestInputAutomationCaptureWorker.processDataWorkerResults [self]
  (var cacheInterface (CapturedBufferedImagesCacheSingleton.getInstance))
  (if (> (: (cacheInterface:keySet) "size") 0)
    (do
      (self.logUtil:putF self.IMAGE_AVAILABLE_SO_PROCESSING_pTestInputAutomationCaptureWorker self self.PROCESS_DATA_WORKER_RESULTS_pTestInputAutomationCaptureWorker)
      (var anyType (. (: (cacheInterface:keySet) "toArray") 1))
      (var hashMap (: (self:getGenericProfileActions) "getHashMap"))
      (var set_jf (hashMap:keySet))
      (var actionNameArray (set_jf:toArray))
      (var size (or actionNameArray.n (length actionNameArray)))
      (for [index 0 (- size 1)]
        (var actionNameString (. actionNameArray (+ index 1)))
        (var genericProfileAction (hashMap:get actionNameString))
        (var genericProfileActionScript (genericProfileAction:getGenericProfileActionScript))
        (var vector (genericProfileActionScript:getProfileActionConditionInterfaceVector)))
      (cacheInterface:get anyType))
    (do
      (self.logUtil:putF self.IMAGE_NOT_AVAILABLE_pTestInputAutomationCaptureWorker self self.PROCESS_DATA_WORKER_RESULTS_pTestInputAutomationCaptureWorker))))
(java_overload TestInputAutomationCaptureWorker "processDataWorkerResults" 0 nil "")
(fn TestInputAutomationCaptureWorker.process [self]
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.PROCESS)
  (self:startDataWorkers)
  (self:processDataWorkerResults)
  (values))
(java_overload TestInputAutomationCaptureWorker "process" 0 nil "")
(fn TestInputAutomationCaptureWorker.getGenericProfileActions [self]
  self.genericProfileActions_pTestInputAutomationCaptureWorker)
(java_overload TestInputAutomationCaptureWorker "getGenericProfileActions" 0 nil "")
(fn TestInputAutomationCaptureWorker.setGenericProfileActions [self genericProfileActions]
  (set self.genericProfileActions_pTestInputAutomationCaptureWorker genericProfileActions))
(do
  (java_overload TestInputAutomationCaptureWorker "setGenericProfileActions" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GenericProfileActions")))) "ClassOrInterfaceType:GenericProfileActions"))
TestInputAutomationCaptureWorker

