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
;; package org.allbinary.input.automation.module.generic
(var GenericInputAutomationWorker {})
(tset package.loaded "org.allbinary.input.automation.module.generic.GenericInputAutomationWorker" GenericInputAutomationWorker)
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
(var Set (java_lazy "java.util.Set"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var AbstractInputAutomationWorker (require "org.allbinary.input.automation.module.AbstractInputAutomationWorker"))
(var InputAutomationActionInterface (java_lazy "org.allbinary.input.automation.module.InputAutomationActionInterface"))
(var GenericProfile (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile"))
(var GenericProfileDataWorkerType (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType"))
(var GenericProfileAction (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction"))
(var GenericProfileActionScript (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScript"))
(var CapturedBufferedImagesCacheSingleton (java_lazy "org.allbinary.input.media.image.capture.CapturedBufferedImagesCacheSingleton"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var J2SECacheInterface (java_lazy "org.allbinary.logic.util.cache.J2SECacheInterface"))
(var ImageComparatorConstraintsInterface (java_lazy "org.allbinary.media.image.comparison.ImageComparatorConstraintsInterface"))
(var ImageComparisonWorker (java_lazy "org.allbinary.media.image.comparison.ImageComparisonWorker"))
(var MotionRectangleConstraintsInterface (java_lazy "org.allbinary.media.image.comparison.motion.MotionRectangleConstraintsInterface"))
(var MotionRectanglesWorker (java_lazy "org.allbinary.media.image.comparison.motion.MotionRectanglesWorker"))
(var CaptureWorkerUtil (java_lazy "org.allbinary.input.automation.module.generic.CaptureWorkerUtil"))
(var GenericProfileCaptureWorkerFactory (java_lazy "org.allbinary.input.automation.module.generic.GenericProfileCaptureWorkerFactory"))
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
(set GenericInputAutomationWorker.__index GenericInputAutomationWorker)
(set GenericInputAutomationWorker.className "GenericInputAutomationWorker")
(set GenericInputAutomationWorker.javaClassName "org.allbinary.input.automation.module.generic.GenericInputAutomationWorker")
(setmetatable GenericInputAutomationWorker {"__index" AbstractInputAutomationWorker})
(fn GenericInputAutomationWorker._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.PROCESS_DATA_WORKER_RESULTS "processDataWorkerResults")
  (set self.lastFrame (- 1))
  (if (= self.frame nil)
    (do
      (set self.frame nil)))
  (if (= self.genericProfile nil)
    (do
      (set self.genericProfile nil))))
(fn GenericInputAutomationWorker._jinit [self inputAutomationActionInterface genericProfile motionRectangleConstraintsInterface imageComparatorConstraintsInterface]
  (java_super_init AbstractInputAutomationWorker self inputAutomationActionInterface)
  (GenericInputAutomationWorker._init_fields self)
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
  (self:setCaptureWorker (GenericProfileCaptureWorkerFactory.getInstance genericProfile))
  (self:setInputAutomationActionInterface inputAutomationActionInterface)
  (self:setImageComparisonWorker (ImageComparisonWorker.new imageComparatorConstraintsInterface))
  (self:setMotionRectanglesWorker (MotionRectanglesWorker.new motionRectangleConstraintsInterface))
  (self:setGenericProfile genericProfile)
  (var vector (: (self:getGenericProfile) "getGenericProfileDataWorkerTypeVector"))
  (var size (vector:size))
  (for [index 0 (- size 1)]
    (var genericProfileDataWorkerType (vector:get index))
    (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Adding Listener: ") ((. (require "allbinary_java") "to_string") genericProfileDataWorkerType)) self self.commonStrings.CONSTRUCTOR)
    (if (rawequal genericProfileDataWorkerType GenericProfileDataWorkerType.COMPARISON)
      (do
        (: (self:getCaptureWorker) "addListenerInterface" (self:getImageComparisonWorker))) (rawequal genericProfileDataWorkerType GenericProfileDataWorkerType.MOTION)
      (do
        (: (self:getImageComparisonWorker) "addListenerInterface" (self:getMotionRectanglesWorker)))))
  self)
(fn GenericInputAutomationWorker.new [...]
  (var self (setmetatable {} GenericInputAutomationWorker))
  (GenericInputAutomationWorker._jinit self ...)
  self)
(fn GenericInputAutomationWorker.processDataWorkerResults [self]
  (self.logUtil:putF self.commonStrings.START self self.PROCESS_DATA_WORKER_RESULTS)
  (self:waitForDataWorkers)
  (var cacheInterface (CapturedBufferedImagesCacheSingleton.getInstance))
  (var keyArray (: (cacheInterface:keySet) "toArray"))
  (if (> (or keyArray.n (length keyArray)) 0)
    (do
      (self.logUtil:putF "Image Available" self self.PROCESS_DATA_WORKER_RESULTS)
      (self:setFrame (. keyArray (+ (- (or keyArray.n (length keyArray)) 1) 1)))
      (if (> (self:getFrame) self.lastFrame)
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Processing new frame: ") ((. (require "allbinary_java") "to_string") (self:getFrame))) self self.PROCESS_DATA_WORKER_RESULTS)
          (var hashMap (: (: (self:getGenericProfile) "getGenericProfileActions") "getHashMap"))
          (var set_jf (hashMap:keySet))
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Processing ") ((. (require "allbinary_java") "to_string") (set_jf:size)))) ((. (require "allbinary_java") "to_string") "Actions")) self self.PROCESS_DATA_WORKER_RESULTS)
          (var actionNameArray (set_jf:toArray))
          (var size (or actionNameArray.n (length actionNameArray)))
          (for [index 0 (- size 1)]
            (var actionNameString (. actionNameArray (+ index 1)))
            (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Processing Action: ") ((. (require "allbinary_java") "to_string") actionNameString)) self self.PROCESS_DATA_WORKER_RESULTS)
            (var genericProfileAction (hashMap:get actionNameString))
            (var genericProfileActionScript (genericProfileAction:getGenericProfileActionScript))
            (var vector (genericProfileActionScript:getProfileActionConditionInterfaceVector))
            (CaptureWorkerUtil.processProfileActionConditions vector (self:getFrame)))
          (set self.lastFrame (self:getFrame)))))
    (do
      (self.logUtil:putF "Image Not Available" self self.PROCESS_DATA_WORKER_RESULTS))))
(java_overload GenericInputAutomationWorker "processDataWorkerResults" 0)
(fn GenericInputAutomationWorker.process [self]
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.PROCESS)
  (self:startDataWorkers)
  (self:processDataWorkerResults)
  (values))
(java_overload GenericInputAutomationWorker "process" 0)
(fn GenericInputAutomationWorker.getGenericProfile [self]
  self.genericProfile)
(java_overload GenericInputAutomationWorker "getGenericProfile" 0)
(fn GenericInputAutomationWorker.setGenericProfile [self genericProfile]
  (set self.genericProfile genericProfile))
(do
  (java_overload GenericInputAutomationWorker "setGenericProfile" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GenericProfile"))))))
(fn GenericInputAutomationWorker.getFrame [self]
  self.frame)
(java_overload GenericInputAutomationWorker "getFrame" 0)
(fn GenericInputAutomationWorker.setFrame [self frame]
  (set self.frame frame))
(do
  (java_overload GenericInputAutomationWorker "setFrame" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer"))))))
GenericInputAutomationWorker

