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
;; package org.allbinary.input.automation.module
(var TestInputAutomationWorker {})
(tset package.loaded "org.allbinary.input.automation.module.TestInputAutomationWorker" TestInputAutomationWorker)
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
(var ScreenCaptureImagesWorker (java_lazy "org.allbinary.input.media.image.capture.ScreenCaptureImagesWorker"))
(var ImageComparisonWorker (java_lazy "org.allbinary.media.image.comparison.ImageComparisonWorker"))
(var SaveImageComparisonWorker (java_lazy "org.allbinary.media.image.comparison.SaveImageComparisonWorker"))
(var MotionRectanglesWorker (java_lazy "org.allbinary.media.image.comparison.motion.MotionRectanglesWorker"))
(var SaveMotionRectanglesResultsWorker (java_lazy "org.allbinary.media.image.comparison.motion.SaveMotionRectanglesResultsWorker"))
(var TestInputForMotionRectanglesResultsWorker (java_lazy "org.allbinary.media.image.comparison.motion.TestInputForMotionRectanglesResultsWorker"))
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
(set TestInputAutomationWorker.__index TestInputAutomationWorker)
(set TestInputAutomationWorker.className "TestInputAutomationWorker")
(set TestInputAutomationWorker.javaClassName "org.allbinary.input.automation.module.TestInputAutomationWorker")
(fn TestInputAutomationWorker._init_fields [self]
  (if (= self.captureWorker nil)
    (do
      (set self.captureWorker nil)))
  (if (= self.imageComparisonWorker nil)
    (do
      (set self.imageComparisonWorker nil)))
  (if (= self.motionRectanglesWorker nil)
    (do
      (set self.motionRectanglesWorker nil)))
  (if (= self.changedPixelsImageComparisonResultsWorker nil)
    (do
      (set self.changedPixelsImageComparisonResultsWorker nil)))
  (if (= self.saveMotionRectanglesAsImagesWorker nil)
    (do
      (set self.saveMotionRectanglesAsImagesWorker nil)))
  (if (= self.moveMouseToFirstMotionRectanglesResultsWorker nil)
    (do
      (set self.moveMouseToFirstMotionRectanglesResultsWorker nil))))
(fn TestInputAutomationWorker._jinit [self]
  (TestInputAutomationWorker._init_fields self)
  (set self.captureWorker (ScreenCaptureImagesWorker.new))
  (set self.changedPixelsImageComparisonResultsWorker (SaveImageComparisonWorker.new))
  (set self.saveMotionRectanglesAsImagesWorker (SaveMotionRectanglesResultsWorker.new))
  (set self.moveMouseToFirstMotionRectanglesResultsWorker (TestInputForMotionRectanglesResultsWorker.new))
  (self.motionRectanglesWorker:addListenerInterface self.saveMotionRectanglesAsImagesWorker)
  (self.motionRectanglesWorker:addListenerInterface self.moveMouseToFirstMotionRectanglesResultsWorker)
  (self.imageComparisonWorker:addListenerInterface self.changedPixelsImageComparisonResultsWorker)
  (self.imageComparisonWorker:addListenerInterface self.motionRectanglesWorker)
  (self.captureWorker:addListenerInterface self.imageComparisonWorker)
  self)
(fn TestInputAutomationWorker.new [...]
  (var self (setmetatable {} TestInputAutomationWorker))
  (TestInputAutomationWorker._jinit self ...)
  self)
TestInputAutomationWorker

