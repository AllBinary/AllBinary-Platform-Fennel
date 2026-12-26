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
(var ScreenCaptureImagesWorker (java_lazy "org.allbinary.input.media.image.capture.ScreenCaptureImagesWorker"))
(var ImageComparisonWorker (java_lazy "org.allbinary.media.image.comparison.ImageComparisonWorker"))
(var SaveImageComparisonWorker (java_lazy "org.allbinary.media.image.comparison.SaveImageComparisonWorker"))
(var MotionRectanglesWorker (java_lazy "org.allbinary.media.image.comparison.motion.MotionRectanglesWorker"))
(var SaveMotionRectanglesResultsWorker (java_lazy "org.allbinary.media.image.comparison.motion.SaveMotionRectanglesResultsWorker"))
(var TestInputForMotionRectanglesResultsWorker (java_lazy "org.allbinary.media.image.comparison.motion.TestInputForMotionRectanglesResultsWorker"))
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
(set TestInputAutomationWorker.__index TestInputAutomationWorker)
(set TestInputAutomationWorker.className "TestInputAutomationWorker")
(set TestInputAutomationWorker.javaClassName "org.allbinary.input.automation.module.TestInputAutomationWorker")
(fn TestInputAutomationWorker._init_fields [self]
  (if (= self.captureWorker_pTestInputAutomationWorker nil)
    (do
      (set self.captureWorker_pTestInputAutomationWorker nil)))
  (if (= self.imageComparisonWorker_pTestInputAutomationWorker nil)
    (do
      (set self.imageComparisonWorker_pTestInputAutomationWorker nil)))
  (if (= self.motionRectanglesWorker_pTestInputAutomationWorker nil)
    (do
      (set self.motionRectanglesWorker_pTestInputAutomationWorker nil)))
  (if (= self.changedPixelsImageComparisonResultsWorker_pTestInputAutomationWorker nil)
    (do
      (set self.changedPixelsImageComparisonResultsWorker_pTestInputAutomationWorker nil)))
  (if (= self.saveMotionRectanglesAsImagesWorker_pTestInputAutomationWorker nil)
    (do
      (set self.saveMotionRectanglesAsImagesWorker_pTestInputAutomationWorker nil)))
  (if (= self.moveMouseToFirstMotionRectanglesResultsWorker_pTestInputAutomationWorker nil)
    (do
      (set self.moveMouseToFirstMotionRectanglesResultsWorker_pTestInputAutomationWorker nil))))
(fn TestInputAutomationWorker._jinit [self]
  (TestInputAutomationWorker._init_fields self)
  (set self.captureWorker_pTestInputAutomationWorker (ScreenCaptureImagesWorker.new))
  (set self.changedPixelsImageComparisonResultsWorker_pTestInputAutomationWorker (SaveImageComparisonWorker.new))
  (set self.saveMotionRectanglesAsImagesWorker_pTestInputAutomationWorker (SaveMotionRectanglesResultsWorker.new))
  (set self.moveMouseToFirstMotionRectanglesResultsWorker_pTestInputAutomationWorker (TestInputForMotionRectanglesResultsWorker.new))
  (self.motionRectanglesWorker_pTestInputAutomationWorker:addListenerInterface self.saveMotionRectanglesAsImagesWorker_pTestInputAutomationWorker)
  (self.motionRectanglesWorker_pTestInputAutomationWorker:addListenerInterface self.moveMouseToFirstMotionRectanglesResultsWorker_pTestInputAutomationWorker)
  (self.imageComparisonWorker_pTestInputAutomationWorker:addListenerInterface self.changedPixelsImageComparisonResultsWorker_pTestInputAutomationWorker)
  (self.imageComparisonWorker_pTestInputAutomationWorker:addListenerInterface self.motionRectanglesWorker_pTestInputAutomationWorker)
  (self.captureWorker_pTestInputAutomationWorker:addListenerInterface self.imageComparisonWorker_pTestInputAutomationWorker)
  self)
(fn TestInputAutomationWorker.new [...]
  (var self (setmetatable {} TestInputAutomationWorker))
  (TestInputAutomationWorker._jinit self ...)
  self)
TestInputAutomationWorker

