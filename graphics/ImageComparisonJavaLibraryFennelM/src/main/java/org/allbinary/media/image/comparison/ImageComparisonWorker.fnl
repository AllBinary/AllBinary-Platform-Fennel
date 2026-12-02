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
;; package org.allbinary.media.image.comparison
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ImageComparisonWorker {})
(tset package.loaded "org.allbinary.media.image.comparison.ImageComparisonWorker" ImageComparisonWorker)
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
(var CapturedImageWorkerResultsEvent (java_lazy "org.allbinary.input.media.image.capture.CapturedImageWorkerResultsEvent"))
(var CapturedImageWorkerResultsListener (java_lazy "org.allbinary.input.media.image.capture.CapturedImageWorkerResultsListener"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var BasicEventHandler (require "org.allbinary.logic.util.event.handler.BasicEventHandler"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var ImageComparator (java_lazy "org.allbinary.media.image.comparison.ImageComparator"))
(var ImageComparatorConstraintsInterface (java_lazy "org.allbinary.media.image.comparison.ImageComparatorConstraintsInterface"))
(var ImageComparisonResult (java_lazy "org.allbinary.media.image.comparison.ImageComparisonResult"))
(var ImageComparisonResultCacheSingleton (java_lazy "org.allbinary.media.image.comparison.ImageComparisonResultCacheSingleton"))
(var ImageComparisonResultFrameCacheable (java_lazy "org.allbinary.media.image.comparison.ImageComparisonResultFrameCacheable"))
(var ImageComparisonResultsEvent (java_lazy "org.allbinary.media.image.comparison.ImageComparisonResultsEvent"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_9 false)
  (var jf_val_9 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_9]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_9 true) (set jf_val_9 true))))))
          (if jf_ret_9 jf_val_9
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (while (and (not jf_ret_11) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_11 true) (set jf_val_11 true)))
      (when (not jf_ret_11)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_11 true) (set jf_val_11 true))))))
        (when (not jf_ret_11)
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
  (if jf_ret_11 jf_val_11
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
(set ImageComparisonWorker.__index ImageComparisonWorker)
(set ImageComparisonWorker.className "ImageComparisonWorker")
(set ImageComparisonWorker.javaClassName "org.allbinary.media.image.comparison.ImageComparisonWorker")
(setmetatable ImageComparisonWorker {"__index" BasicEventHandler})
(set ImageComparisonWorker.java_implements " CapturedImageWorkerResultsListener ")
(do
  (set ImageComparisonWorker.java_interfaces (fn []
      [CapturedImageWorkerResultsListener])))
(fn ImageComparisonWorker._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.bufferedImageVector (BasicArrayListD.new))
  (if (= self.imageComparatorConstraintsInterface nil)
    (do
      (set self.imageComparatorConstraintsInterface nil)))
  (if (= self.imageComparator nil)
    (do
      (set self.imageComparator nil)))
  (if (= self.running nil)
    (do
      (set self.running false)))
  (if (= self.index2 nil)
    (do
      (set self.index2 0))))
(fn ImageComparisonWorker._jinit [self imageComparatorConstraintsInterface]
  (java_super_init BasicEventHandler self)
  (ImageComparisonWorker._init_fields self)
  (set self.imageComparatorConstraintsInterface imageComparatorConstraintsInterface)
  (set self.imageComparator (ImageComparator.new imageComparatorConstraintsInterface))
  self)
(fn ImageComparisonWorker.new [...]
  (var self (setmetatable {} ImageComparisonWorker))
  (ImageComparisonWorker._jinit self ...)
  self)
(fn ImageComparisonWorker.isRunning [self]
  self.running)
(java_overload ImageComparisonWorker "isRunning" 0)
(fn ImageComparisonWorker.setRunning [self running]
  (set self.running running))
(do
  (java_overload ImageComparisonWorker "setRunning" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean")))))
(fn ImageComparisonWorker.onCaptureEvent [self capturedImageWorkerResultsEvent]
  (self.bufferedImageVector:add capturedImageWorkerResultsEvent)
  (if (> (self.bufferedImageVector:size) 1)
    (do
      (self:run))))
(do
  (java_overload ImageComparisonWorker "onCaptureEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "CapturedImageWorkerResultsEvent"))))))
(fn ImageComparisonWorker.onEvent [self allBinaryEventObject]
  (self:onCaptureEvent allBinaryEventObject)
  (values))
(do
  (java_overload ImageComparisonWorker "onEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryEventObject"))))))
(fn ImageComparisonWorker.run [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self self.commonStrings.RUN)
      (self:setRunning true)
      (var timeHelper (TimeDelayHelper.new 1000))
      (timeHelper:setStartTimeTNT)
      (if (self.imageComparatorConstraintsInterface:isFrameAllowed self.index2)
        (do
          (var capturedImageWorkerResultsEvent (java_new_array nil 2))
          (tset capturedImageWorkerResultsEvent 1 (self.bufferedImageVector:get 0))
          (tset capturedImageWorkerResultsEvent 2 (self.bufferedImageVector:get 1))
          (if (and (self.imageComparatorConstraintsInterface:isImageValid (: (. capturedImageWorkerResultsEvent 1) "getBufferedImage")) (self.imageComparatorConstraintsInterface:isImageValid (: (. capturedImageWorkerResultsEvent 2) "getBufferedImage")))
            (do
              (var imageComparisonResult (self.imageComparator:compare (: (. capturedImageWorkerResultsEvent 1) "getBufferedImage") (: (. capturedImageWorkerResultsEvent 2) "getBufferedImage") (: (. capturedImageWorkerResultsEvent 1) "getFrame") (: (. capturedImageWorkerResultsEvent 2) "getFrame") 0))
              (var frame (: (. capturedImageWorkerResultsEvent 2) "getFrame"))
              (var imageComparisonResultFrameCacheable (ImageComparisonResultFrameCacheable.new imageComparisonResult frame))
              (: (ImageComparisonResultCacheSingleton.getInstance) "add" imageComparisonResultFrameCacheable)
              (self:fireEvent (ImageComparisonResultsEvent.new self imageComparisonResult))
              (self.logUtil:putF (tostring (: (: (: (: (StringMaker.new) "append" "Image Comparison Result: ") "append" (tostring imageComparisonResult)) "append" " for frame: ") "appendlong" frame)) self self.commonStrings.RUN))
            (do
              (self.logUtil:putF "An Image Was Not Valid: Image Worker Event Processing terminated" self self.commonStrings.RUN)))))
      (self.bufferedImageVector:remove 0)
      (set self.index2 (+ self.index2 1))
      (var message (tostring (: (: (: (: (StringMaker.new) "append" "Frame: ") "appendint" self.index2) "append" (. (CommonLabels.getInstance) "ELAPSED")) "appendlong" (java_int (timeHelper:getElapsedTNT)))))
      (self.logUtil:putF message self self.commonStrings.RUN)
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
(java_overload ImageComparisonWorker "run" 0)
ImageComparisonWorker

