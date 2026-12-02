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
;; package org.allbinary.media.image.search
(var ImageComparisonSearchWorker {})
(tset package.loaded "org.allbinary.media.image.search.ImageComparisonSearchWorker" ImageComparisonSearchWorker)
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
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var BasicEventHandler (require "org.allbinary.logic.util.event.handler.BasicEventHandler"))
(var ImageComparisonResult (java_lazy "org.allbinary.media.image.comparison.ImageComparisonResult"))
(var ImageComparisonResultsEvent (java_lazy "org.allbinary.media.image.comparison.ImageComparisonResultsEvent"))
(var ImageComparisonResultsListener (java_lazy "org.allbinary.media.image.comparison.ImageComparisonResultsListener"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var ImageComparisonSearchConstraintsInterface (java_lazy "org.allbinary.media.image.search.ImageComparisonSearchConstraintsInterface"))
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
(set ImageComparisonSearchWorker.__index ImageComparisonSearchWorker)
(set ImageComparisonSearchWorker.className "ImageComparisonSearchWorker")
(set ImageComparisonSearchWorker.javaClassName "org.allbinary.media.image.search.ImageComparisonSearchWorker")
(setmetatable ImageComparisonSearchWorker {"__index" BasicEventHandler})
(set ImageComparisonSearchWorker.java_implements " ImageComparisonResultsListener ")
(do
  (set ImageComparisonSearchWorker.java_interfaces (fn []
      [ImageComparisonResultsListener])))
(fn ImageComparisonSearchWorker._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.imageComparisonInfoVector nil)
    (do
      (set self.imageComparisonInfoVector nil)))
  (if (= self.index nil)
    (do
      (set self.index 0)))
  (if (= self.running nil)
    (do
      (set self.running false)))
  (if (= self.imageSearchConstraintsInterface nil)
    (do
      (set self.imageSearchConstraintsInterface nil))))
(fn ImageComparisonSearchWorker._jinit [self imageSearchConstraintsInterface]
  (java_super_init BasicEventHandler self)
  (ImageComparisonSearchWorker._init_fields self)
  (set self.imageComparisonInfoVector (BasicArrayListD.new))
  (set self.imageSearchConstraintsInterface imageSearchConstraintsInterface)
  self)
(fn ImageComparisonSearchWorker.new [...]
  (var self (setmetatable {} ImageComparisonSearchWorker))
  (ImageComparisonSearchWorker._jinit self ...)
  self)
(fn ImageComparisonSearchWorker.onImageComparisonResultsEvent [self imageComparisonResultsEvent]
  (self.imageComparisonInfoVector:add (imageComparisonResultsEvent:getImageComparisonResult))
  (self:run)
  (values))
(do
  (java_overload ImageComparisonSearchWorker "onImageComparisonResultsEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ImageComparisonResultsEvent"))))))
(fn ImageComparisonSearchWorker.onEvent [self allBinaryEventObject]
  (self:onImageComparisonResultsEvent allBinaryEventObject)
  (values))
(do
  (java_overload ImageComparisonSearchWorker "onEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryEventObject"))))))
(fn ImageComparisonSearchWorker.isRunning [self]
  self.running)
(java_overload ImageComparisonSearchWorker "isRunning" 0)
(fn ImageComparisonSearchWorker.setRunning [self running]
  (set self.running running))
(do
  (java_overload ImageComparisonSearchWorker "setRunning" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean")))))
(fn ImageComparisonSearchWorker.run [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self self.commonStrings.RUN)
      (self:setRunning true)
      (var timeHelper (TimeDelayHelper.new 1000))
      (timeHelper:setStartTimeTNT)
      (var imageComparisonInfo (self.imageComparisonInfoVector:get 0))
      (self.logUtil:putF (tostring imageComparisonInfo) self self.commonStrings.RUN)
      (var latestBufferedImage (. (imageComparisonInfo:getBufferedImages) 2))
      (self.imageComparisonInfoVector:remove imageComparisonInfo)
      (set self.index (+ self.index 1))
      (self.logUtil:putF (+ (. (CommonLabels.getInstance) "ELAPSED") (timeHelper:getElapsedTNT)) self self.commonStrings.RUN)
      (self:setRunning false)
      (self.logUtil:putF self.commonStrings.END self self.commonStrings.RUN)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.RUN e))))
(java_overload ImageComparisonSearchWorker "run" 0)
ImageComparisonSearchWorker

