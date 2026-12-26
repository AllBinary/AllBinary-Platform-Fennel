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
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_10 false)
  (var jf_val_10 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_10]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_10 true) (set jf_val_10 true))))))
          (if jf_ret_10 jf_val_10
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var class class)
  (while (and (not jf_ret_12) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_12 true) (set jf_val_12 true)))
    (when (not jf_ret_12)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_12 true) (set jf_val_12 true)))
      (when (not jf_ret_12)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_12]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_12 true) (set jf_val_12 true))))))
        (when (not jf_ret_12)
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
  (if jf_ret_12 jf_val_12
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
        (var jf_ret_19 false)
        (var jf_val_19 nil)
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
                (var jf_brk_20 false)
                (while (and (not (or jf_brk_20 jf_ret_19)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_19 true) (set jf_val_19 false)))
                      (when (not jf_ret_19)
                        (set jf_brk_20 true))))
                  (when (not (or jf_brk_20 jf_ret_19))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_19 jf_val_19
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
  (set self.commonStrings_pImageComparisonWorker (CommonStrings.getInstance))
  (set self.bufferedImageVector_pImageComparisonWorker (BasicArrayListD.new))
  (if (= self.imageComparatorConstraintsInterface_pImageComparisonWorker nil)
    (do
      (set self.imageComparatorConstraintsInterface_pImageComparisonWorker nil)))
  (if (= self.imageComparator_pImageComparisonWorker nil)
    (do
      (set self.imageComparator_pImageComparisonWorker nil)))
  (if (= self.running_pImageComparisonWorker nil)
    (do
      (set self.running_pImageComparisonWorker false)))
  (if (= self.index2_pImageComparisonWorker nil)
    (do
      (set self.index2_pImageComparisonWorker 0))))
(fn ImageComparisonWorker._jinit [self imageComparatorConstraintsInterface]
  (java_super_init BasicEventHandler self)
  (ImageComparisonWorker._init_fields self)
  (set self.imageComparatorConstraintsInterface_pImageComparisonWorker imageComparatorConstraintsInterface)
  (set self.imageComparator_pImageComparisonWorker (ImageComparator.new imageComparatorConstraintsInterface))
  self)
(fn ImageComparisonWorker.new [...]
  (var self (setmetatable {} ImageComparisonWorker))
  (ImageComparisonWorker._jinit self ...)
  self)
(fn ImageComparisonWorker.isRunning [self]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    self.running_pImageComparisonWorker))
(java_overload ImageComparisonWorker "isRunning" 0 nil "")
(fn ImageComparisonWorker.setRunning [self running]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (set self.running_pImageComparisonWorker running)))
(do
  (java_overload ImageComparisonWorker "setRunning" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean"))) "BOOLEAN:"))
(fn ImageComparisonWorker.onCaptureEvent [self capturedImageWorkerResultsEvent]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (self.bufferedImageVector_pImageComparisonWorker:add capturedImageWorkerResultsEvent)
    (if (> (self.bufferedImageVector_pImageComparisonWorker:size) 1)
      (do
        (self:run)))))
(do
  (java_overload ImageComparisonWorker "onCaptureEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "CapturedImageWorkerResultsEvent")))) "ClassOrInterfaceType:CapturedImageWorkerResultsEvent"))
(fn ImageComparisonWorker.onEvent [self allBinaryEventObject]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (self:onCaptureEvent allBinaryEventObject)))
(do
  (java_overload ImageComparisonWorker "onEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryEventObject")))) "ClassOrInterfaceType:AllBinaryEventObject"))
(fn ImageComparisonWorker.run [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings_pImageComparisonWorker.START self self.commonStrings_pImageComparisonWorker.RUN)
      (self:setRunning true)
      (var timeHelper (TimeDelayHelper.new 1000))
      (timeHelper:setStartTimeTNT)
      (if (self.imageComparatorConstraintsInterface_pImageComparisonWorker:isFrameAllowed self.index2_pImageComparisonWorker)
        (do
          (var capturedImageWorkerResultsEvent (java_new_array nil 2))
          (tset capturedImageWorkerResultsEvent 1 (self.bufferedImageVector_pImageComparisonWorker:get 0))
          (tset capturedImageWorkerResultsEvent 2 (self.bufferedImageVector_pImageComparisonWorker:get 1))
          (if (and (self.imageComparatorConstraintsInterface_pImageComparisonWorker:isImageValid (: (. capturedImageWorkerResultsEvent 1) "getBufferedImage")) (self.imageComparatorConstraintsInterface_pImageComparisonWorker:isImageValid (: (. capturedImageWorkerResultsEvent 2) "getBufferedImage")))
            (do
              (var imageComparisonResult (self.imageComparator_pImageComparisonWorker:compare (: (. capturedImageWorkerResultsEvent 1) "getBufferedImage") (: (. capturedImageWorkerResultsEvent 2) "getBufferedImage") (: (. capturedImageWorkerResultsEvent 1) "getFrame") (: (. capturedImageWorkerResultsEvent 2) "getFrame") 0))
              (var frame (: (. capturedImageWorkerResultsEvent 2) "getFrame"))
              (var imageComparisonResultFrameCacheable (ImageComparisonResultFrameCacheable.new imageComparisonResult frame))
              (: (ImageComparisonResultCacheSingleton.getInstance) "add" imageComparisonResultFrameCacheable)
              (self:fireEvent (ImageComparisonResultsEvent.new self imageComparisonResult))
              (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" "Image Comparison Result: ") "append" ((. (require "allbinary_java") "to_string") imageComparisonResult)) "append" " for frame: ") "appendlong" frame)) self self.commonStrings_pImageComparisonWorker.RUN))
            (do
              (self.logUtil:putF "An Image Was Not Valid: Image Worker Event Processing terminated" self self.commonStrings_pImageComparisonWorker.RUN)))))
      (self.bufferedImageVector_pImageComparisonWorker:remove 0)
      (set self.index2_pImageComparisonWorker (- (band (+ (+ self.index2_pImageComparisonWorker 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (var message ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" "Frame: ") "appendint" self.index2_pImageComparisonWorker) "append" (. (CommonLabels.getInstance) "ELAPSED")) "appendlong" (timeHelper:getElapsedTNT))))
      (self.logUtil:putF message self self.commonStrings_pImageComparisonWorker.RUN)
      (self:setRunning false)
      (self.logUtil:putF self.commonStrings_pImageComparisonWorker.END self self.commonStrings_pImageComparisonWorker.RUN)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pImageComparisonWorker.EXCEPTION self self.commonStrings_pImageComparisonWorker.RUN e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(java_overload ImageComparisonWorker "run" 0 nil "")
ImageComparisonWorker

