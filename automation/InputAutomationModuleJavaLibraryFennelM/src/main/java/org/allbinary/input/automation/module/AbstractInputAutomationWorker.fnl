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
(var AbstractInputAutomationWorker {})
(tset package.loaded "org.allbinary.input.automation.module.AbstractInputAutomationWorker" AbstractInputAutomationWorker)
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
(var CaptureWorkerInterface (java_lazy "org.allbinary.input.media.image.capture.CaptureWorkerInterface"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var ImageComparisonWorker (java_lazy "org.allbinary.media.image.comparison.ImageComparisonWorker"))
(var MotionRectanglesWorker (java_lazy "org.allbinary.media.image.comparison.motion.MotionRectanglesWorker"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var RunnableInterface (java_lazy "org.allbinary.thread.RunnableInterface"))
(var SynchObject (java_lazy "org.allbinary.thread.SynchObject"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var InputAutomationActionInterface (java_lazy "org.allbinary.input.automation.module.InputAutomationActionInterface"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(fn java_sleep [milliseconds]
  (var finish (+ (os.clock) (/ milliseconds 1000)))
  (while (< (os.clock) finish) nil))
(set AbstractInputAutomationWorker.__index AbstractInputAutomationWorker)
(set AbstractInputAutomationWorker.className "AbstractInputAutomationWorker")
(set AbstractInputAutomationWorker.javaClassName "org.allbinary.input.automation.module.AbstractInputAutomationWorker")
(set AbstractInputAutomationWorker.java_implements " RunnableInterface ")
(do
  (set AbstractInputAutomationWorker.java_interfaces (fn []
      [RunnableInterface])))
(fn AbstractInputAutomationWorker._init_fields [self]
  (set self.lockObject_pAbstractInputAutomationWorker (SynchObject.new))
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.index_pAbstractInputAutomationWorker nil)
    (do
      (set self.index_pAbstractInputAutomationWorker 0)))
  (if (= self.running_pAbstractInputAutomationWorker nil)
    (do
      (set self.running_pAbstractInputAutomationWorker false)))
  (if (= self.inputAutomationActionInterface_pAbstractInputAutomationWorker nil)
    (do
      (set self.inputAutomationActionInterface_pAbstractInputAutomationWorker nil)))
  (if (= self.captureWorkerInterface_pAbstractInputAutomationWorker nil)
    (do
      (set self.captureWorkerInterface_pAbstractInputAutomationWorker nil)))
  (if (= self.imageComparisonWorker_pAbstractInputAutomationWorker nil)
    (do
      (set self.imageComparisonWorker_pAbstractInputAutomationWorker nil)))
  (if (= self.motionRectanglesWorker_pAbstractInputAutomationWorker nil)
    (do
      (set self.motionRectanglesWorker_pAbstractInputAutomationWorker nil)))
  (if (= self.captureThread_pAbstractInputAutomationWorker nil)
    (do
      (set self.captureThread_pAbstractInputAutomationWorker nil))))
(fn AbstractInputAutomationWorker._jinit [self inputAutomationActionInterface]
  (AbstractInputAutomationWorker._init_fields self)
  self)
(fn AbstractInputAutomationWorker.new [...]
  (var self (setmetatable {} AbstractInputAutomationWorker))
  (AbstractInputAutomationWorker._jinit self ...)
  self)
(fn AbstractInputAutomationWorker.setThread [self thread] nil)
(fn AbstractInputAutomationWorker.isRunning [self]
  (do
    (if (= self.lockObject_pAbstractInputAutomationWorker nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    self.running_pAbstractInputAutomationWorker))
(fn AbstractInputAutomationWorker.setRunning [self running]
  (do
    (if (= self.lockObject_pAbstractInputAutomationWorker nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (set self.running_pAbstractInputAutomationWorker running)))
(fn AbstractInputAutomationWorker.isAnyDataWorkerRunning [self]
  (do
    (if (= self.lockObject_pAbstractInputAutomationWorker nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (if (and (not (rawequal self.captureThread_pAbstractInputAutomationWorker nil)) (or (or (or (self.captureThread_pAbstractInputAutomationWorker:isAlive) (: (self:getCaptureWorker) "isRunning")) (: (self:getMotionRectanglesWorker) "isRunning")) (: (self:getImageComparisonWorker) "isRunning")))
      (do
        true)
      (do
        false))))
(fn AbstractInputAutomationWorker.startDataWorkers [self]
  (do
    (if (= self.lockObject_pAbstractInputAutomationWorker nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (if (not (pick-values 1 (self:isAnyDataWorkerRunning)))
      (do
        (set self.captureThread_pAbstractInputAutomationWorker ((. (require "java.lang.Thread") "new") (self:getCaptureWorker)))
        (self.logUtil:putF (.. "Starting CaptureWorkers - Need more images - Thread State: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") (self.captureThread_pAbstractInputAutomationWorker:getState)))) self "startCaptureWorkers")
        (self.captureThread_pAbstractInputAutomationWorker:start)))))
(fn AbstractInputAutomationWorker.waitForDataWorkers [self]
  (do
    (if (= self.lockObject_pAbstractInputAutomationWorker nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (while (self:isAnyDataWorkerRunning)
      (self.logUtil:putF "Waiting" self self.commonStrings.RUN)
      ((. (require "java.lang.Thread") "sleep") 250))))
(fn AbstractInputAutomationWorker.stopDataWorkers [self]
  (: (self:getCaptureWorker) "setRunning" false)
  (values))
(fn AbstractInputAutomationWorker.process [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn AbstractInputAutomationWorker.run [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self self.commonStrings.RUN)
      (self:setRunning true)
      (var timeHelper (TimeDelayHelper.new 1000))
      (while (self:isRunning)
        (timeHelper:setStartTimeTNT)
        (self:process)
        (set self.index_pAbstractInputAutomationWorker (+ self.index_pAbstractInputAutomationWorker 1))
        (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (. (CommonLabels.getInstance) "ELAPSED")) (.. ((. (require "allbinary_java") "to_string") (timeHelper:getElapsedTNT)) (.. " Index: " ((. (require "allbinary_java") "to_string") self.index_pAbstractInputAutomationWorker)))) self self.commonStrings.RUN))
      (self:stopDataWorkers)
      (self:waitForDataWorkers)
      (self.logUtil:putF self.commonStrings.END self self.commonStrings.RUN)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.RUN e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn AbstractInputAutomationWorker.getInputAutomationActionInterface [self]
  self.inputAutomationActionInterface_pAbstractInputAutomationWorker)
(fn AbstractInputAutomationWorker.setInputAutomationActionInterface [self inputAutomationActionInterface]
  (set self.inputAutomationActionInterface_pAbstractInputAutomationWorker inputAutomationActionInterface))
(fn AbstractInputAutomationWorker.getCaptureWorker [self]
  self.captureWorkerInterface_pAbstractInputAutomationWorker)
(fn AbstractInputAutomationWorker.setCaptureWorker [self captureWorkerInterface]
  (set self.captureWorkerInterface_pAbstractInputAutomationWorker captureWorkerInterface))
(fn AbstractInputAutomationWorker.getImageComparisonWorker [self]
  self.imageComparisonWorker_pAbstractInputAutomationWorker)
(fn AbstractInputAutomationWorker.setImageComparisonWorker [self imageComparisonWorker]
  (set self.imageComparisonWorker_pAbstractInputAutomationWorker imageComparisonWorker))
(fn AbstractInputAutomationWorker.getMotionRectanglesWorker [self]
  self.motionRectanglesWorker_pAbstractInputAutomationWorker)
(fn AbstractInputAutomationWorker.setMotionRectanglesWorker [self motionRectanglesWorker]
  (set self.motionRectanglesWorker_pAbstractInputAutomationWorker motionRectanglesWorker))
AbstractInputAutomationWorker

