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
(var CaptureWorkerInterface (java_lazy "org.allbinary.input.media.image.capture.CaptureWorkerInterface"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var ImageComparisonWorker (java_lazy "org.allbinary.media.image.comparison.ImageComparisonWorker"))
(var MotionRectanglesWorker (java_lazy "org.allbinary.media.image.comparison.motion.MotionRectanglesWorker"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var RunnableInterface (java_lazy "org.allbinary.thread.RunnableInterface"))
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
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.index nil)
    (do
      (set self.index 0)))
  (if (= self.running nil)
    (do
      (set self.running false)))
  (if (= self.inputAutomationActionInterface nil)
    (do
      (set self.inputAutomationActionInterface nil)))
  (if (= self.captureWorkerInterface nil)
    (do
      (set self.captureWorkerInterface nil)))
  (if (= self.imageComparisonWorker nil)
    (do
      (set self.imageComparisonWorker nil)))
  (if (= self.motionRectanglesWorker nil)
    (do
      (set self.motionRectanglesWorker nil)))
  (if (= self.captureThread nil)
    (do
      (set self.captureThread nil))))
(fn AbstractInputAutomationWorker._jinit [self inputAutomationActionInterface]
  (AbstractInputAutomationWorker._init_fields self)
  self)
(fn AbstractInputAutomationWorker.new [...]
  (var self (setmetatable {} AbstractInputAutomationWorker))
  (AbstractInputAutomationWorker._jinit self ...)
  self)
(fn AbstractInputAutomationWorker.setThread [self thread] nil)
(fn AbstractInputAutomationWorker.isRunning [self]
  self.running)
(fn AbstractInputAutomationWorker.setRunning [self running]
  (set self.running running))
(fn AbstractInputAutomationWorker.isAnyDataWorkerRunning [self]
  (if (and (not (rawequal self.captureThread nil)) (or (or (or (self.captureThread:isAlive) (: (self:getCaptureWorker) "isRunning")) (: (self:getMotionRectanglesWorker) "isRunning")) (: (self:getImageComparisonWorker) "isRunning")))
    (do
      true)
    (do
      false)))
(fn AbstractInputAutomationWorker.startDataWorkers [self]
  (if (not (pick-values 1 (self:isAnyDataWorkerRunning)))
    (do
      (set self.captureThread ((. (require "java.lang.Thread") "new") (self:getCaptureWorker)))
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Starting CaptureWorkers - Need more images - Thread State: ") ((. (require "allbinary_java") "to_string") (tostring (self.captureThread:getState)))) self "startCaptureWorkers")
      (self.captureThread:start))))
(fn AbstractInputAutomationWorker.waitForDataWorkers [self]
  (while (self:isAnyDataWorkerRunning)
    (self.logUtil:putF "Waiting" self self.commonStrings.RUN)
    ((. (require "java.lang.Thread") "sleep") 250)))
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
        (set self.index (+ self.index 1))
        (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (+ (. (CommonLabels.getInstance) "ELAPSED") (timeHelper:getElapsedTNT))) ((. (require "allbinary_java") "to_string") " Index: "))) ((. (require "allbinary_java") "to_string") self.index)) self self.commonStrings.RUN))
      (self:stopDataWorkers)
      (self:waitForDataWorkers)
      (self.logUtil:putF self.commonStrings.END self self.commonStrings.RUN)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.RUN e))))
(fn AbstractInputAutomationWorker.getInputAutomationActionInterface [self]
  self.inputAutomationActionInterface)
(fn AbstractInputAutomationWorker.setInputAutomationActionInterface [self inputAutomationActionInterface]
  (set self.inputAutomationActionInterface inputAutomationActionInterface))
(fn AbstractInputAutomationWorker.getCaptureWorker [self]
  self.captureWorkerInterface)
(fn AbstractInputAutomationWorker.setCaptureWorker [self captureWorkerInterface]
  (set self.captureWorkerInterface captureWorkerInterface))
(fn AbstractInputAutomationWorker.getImageComparisonWorker [self]
  self.imageComparisonWorker)
(fn AbstractInputAutomationWorker.setImageComparisonWorker [self imageComparisonWorker]
  (set self.imageComparisonWorker imageComparisonWorker))
(fn AbstractInputAutomationWorker.getMotionRectanglesWorker [self]
  self.motionRectanglesWorker)
(fn AbstractInputAutomationWorker.setMotionRectanglesWorker [self motionRectanglesWorker]
  (set self.motionRectanglesWorker motionRectanglesWorker))
AbstractInputAutomationWorker

