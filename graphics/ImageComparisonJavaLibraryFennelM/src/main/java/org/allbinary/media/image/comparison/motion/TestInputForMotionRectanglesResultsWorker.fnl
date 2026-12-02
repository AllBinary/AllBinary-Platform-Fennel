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
;; package org.allbinary.media.image.comparison.motion
(var TestInputForMotionRectanglesResultsWorker {})
(tset package.loaded "org.allbinary.media.image.comparison.motion.TestInputForMotionRectanglesResultsWorker" TestInputForMotionRectanglesResultsWorker)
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
(var Rectangle (java_lazy "java.awt.Rectangle"))
(var InputEvent (java_lazy "java.awt.event.InputEvent"))
(var KeyEvent (java_lazy "java.awt.event.KeyEvent"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var InputRobotFactory (java_lazy "org.allbinary.input.automation.robot.InputRobotFactory"))
(var InputRobotInterface (java_lazy "org.allbinary.input.automation.robot.InputRobotInterface"))
(var TempInputRobotNames (java_lazy "org.allbinary.input.automation.robot.TempInputRobotNames"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var MotionRectanglesResultsListener (require "org.allbinary.media.image.comparison.motion.MotionRectanglesResultsListener"))
(var MotionRectangles (java_lazy "org.allbinary.media.image.comparison.motion.MotionRectangles"))
(var MotionRectanglesResultsEvent (java_lazy "org.allbinary.media.image.comparison.motion.MotionRectanglesResultsEvent"))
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
(set TestInputForMotionRectanglesResultsWorker.__index TestInputForMotionRectanglesResultsWorker)
(set TestInputForMotionRectanglesResultsWorker.className "TestInputForMotionRectanglesResultsWorker")
(set TestInputForMotionRectanglesResultsWorker.javaClassName "org.allbinary.media.image.comparison.motion.TestInputForMotionRectanglesResultsWorker")
(set TestInputForMotionRectanglesResultsWorker.java_implements " MotionRectanglesResultsListener ")
(do
  (set TestInputForMotionRectanglesResultsWorker.java_interfaces (fn []
      [MotionRectanglesResultsListener])))
(fn TestInputForMotionRectanglesResultsWorker._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.index nil)
    (do
      (set self.index 0)))
  (if (= self.running nil)
    (do
      (set self.running false)))
  (if (= self.motionRectanglesVector nil)
    (do
      (set self.motionRectanglesVector nil))))
(fn TestInputForMotionRectanglesResultsWorker._jinit [self]
  (TestInputForMotionRectanglesResultsWorker._init_fields self)
  (set self.motionRectanglesVector (BasicArrayListD.new))
  self)
(fn TestInputForMotionRectanglesResultsWorker.new [...]
  (var self (setmetatable {} TestInputForMotionRectanglesResultsWorker))
  (TestInputForMotionRectanglesResultsWorker._jinit self ...)
  self)
(fn TestInputForMotionRectanglesResultsWorker.getMotionRectanglesVector [self]
  self.motionRectanglesVector)
(fn TestInputForMotionRectanglesResultsWorker.onMotionRectanglesImageComparisonResultsEvent [self motionRectanglesImageComparisonResultsEvent]
  (: (self:getMotionRectanglesVector) "add" (motionRectanglesImageComparisonResultsEvent:getMotionRectangles))
  (self:run)
  (values))
(fn TestInputForMotionRectanglesResultsWorker.onEvent [self allBinaryEventObject]
  (self:onMotionRectanglesImageComparisonResultsEvent allBinaryEventObject)
  (values))
(fn TestInputForMotionRectanglesResultsWorker.isRunning [self]
  self.running)
(fn TestInputForMotionRectanglesResultsWorker.setRunning [self running]
  (set self.running running))
(fn TestInputForMotionRectanglesResultsWorker.run [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self self.commonStrings.RUN)
      (self:setRunning true)
      (var timeHelper (TimeDelayHelper.new 1000))
      (timeHelper:setStartTimeTNT)
      (var motionRectangles (: (self:getMotionRectanglesVector) "get" 0))
      (var motionRectangleVector (motionRectangles:getVector))
      (if (> (motionRectangleVector:size) 0)
        (do
          (var rectangle (motionRectangleVector:get 0))
          (var robotHashtable (: (InputRobotFactory.getInstance) "get"))
          (var inputTypeNameArray (: (robotHashtable:keySet) "toArray"))
          (var size (or inputTypeNameArray.n (length inputTypeNameArray)))
          (for [index 0 (- size 1)]
            (var inputTypeNameString (. inputTypeNameArray (+ index 1)))
            (var inputRobotInterface (robotHashtable:get inputTypeNameString))
            (inputRobotInterface:mouseMoveToTarget rectangle)
            (if (rawequal (: (inputRobotInterface:getName) "compareTo" TempInputRobotNames.DX_NAME) 0)
              (do
                (inputRobotInterface:mousePress InputEvent.BUTTON1_MASK)
                ((. (require "java.lang.Thread") "sleep") 300)
                (inputRobotInterface:mouseRelease InputEvent.BUTTON1_MASK)
                (inputRobotInterface:mousePress InputEvent.BUTTON2_MASK)
                ((. (require "java.lang.Thread") "sleep") 300)
                (inputRobotInterface:mouseRelease InputEvent.BUTTON2_MASK)
                (inputRobotInterface:mousePress InputEvent.BUTTON3_MASK)
                ((. (require "java.lang.Thread") "sleep") 300)
                (inputRobotInterface:mouseRelease InputEvent.BUTTON3_MASK)
                (inputRobotInterface:keyPress 49)
                ((. (require "java.lang.Thread") "sleep") 300)
                (inputRobotInterface:keyRelease 49)
                (inputRobotInterface:keyPress 50)
                ((. (require "java.lang.Thread") "sleep") 300)
                (inputRobotInterface:keyRelease 50)
                (inputRobotInterface:keyPress 51)
                ((. (require "java.lang.Thread") "sleep") 300)
                (inputRobotInterface:keyRelease 51)
                (inputRobotInterface:keyPress 52)
                ((. (require "java.lang.Thread") "sleep") 300)
                (inputRobotInterface:keyRelease 52)
                (inputRobotInterface:keyPress 112)
                ((. (require "java.lang.Thread") "sleep") 300)
                (inputRobotInterface:keyRelease 112))))))
      (set self.index (+ self.index 1))
      (: (self:getMotionRectanglesVector) "remove" motionRectangles)
      (self.logUtil:putF (+ (. (CommonLabels.getInstance) "ELAPSED") (timeHelper:getElapsedTNT)) self self.commonStrings.RUN)
      (self.logUtil:putF self.commonStrings.END self self.commonStrings.RUN)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.RUN e))))
TestInputForMotionRectanglesResultsWorker

