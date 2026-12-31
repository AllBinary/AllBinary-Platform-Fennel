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
(var SynchObject (java_lazy "org.allbinary.thread.SynchObject"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var MotionRectanglesResultsListener (require "org.allbinary.media.image.comparison.motion.MotionRectanglesResultsListener"))
(var MotionRectangles (java_lazy "org.allbinary.media.image.comparison.motion.MotionRectangles"))
(var MotionRectanglesResultsEvent (java_lazy "org.allbinary.media.image.comparison.motion.MotionRectanglesResultsEvent"))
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
(set TestInputForMotionRectanglesResultsWorker.__index TestInputForMotionRectanglesResultsWorker)
(set TestInputForMotionRectanglesResultsWorker.className "TestInputForMotionRectanglesResultsWorker")
(set TestInputForMotionRectanglesResultsWorker.javaClassName "org.allbinary.media.image.comparison.motion.TestInputForMotionRectanglesResultsWorker")
(set TestInputForMotionRectanglesResultsWorker.java_implements " MotionRectanglesResultsListener ")
(do
  (set TestInputForMotionRectanglesResultsWorker.java_interfaces (fn []
      [MotionRectanglesResultsListener])))
(fn TestInputForMotionRectanglesResultsWorker._init_fields [self]
  (set self.lockObject_pTestInputForMotionRectanglesResultsWorker (SynchObject.new))
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.index_pTestInputForMotionRectanglesResultsWorker nil)
    (do
      (set self.index_pTestInputForMotionRectanglesResultsWorker 0)))
  (if (= self.running_pTestInputForMotionRectanglesResultsWorker nil)
    (do
      (set self.running_pTestInputForMotionRectanglesResultsWorker false)))
  (if (= self.motionRectanglesVector_pTestInputForMotionRectanglesResultsWorker nil)
    (do
      (set self.motionRectanglesVector_pTestInputForMotionRectanglesResultsWorker nil))))
(fn TestInputForMotionRectanglesResultsWorker._jinit [self]
  (TestInputForMotionRectanglesResultsWorker._init_fields self)
  (set self.motionRectanglesVector_pTestInputForMotionRectanglesResultsWorker (BasicArrayListD.new))
  self)
(fn TestInputForMotionRectanglesResultsWorker.new [...]
  (var self (setmetatable {} TestInputForMotionRectanglesResultsWorker))
  (TestInputForMotionRectanglesResultsWorker._jinit self ...)
  self)
(fn TestInputForMotionRectanglesResultsWorker.getMotionRectanglesVector [self]
  self.motionRectanglesVector_pTestInputForMotionRectanglesResultsWorker)
(fn TestInputForMotionRectanglesResultsWorker.onMotionRectanglesImageComparisonResultsEvent [self motionRectanglesImageComparisonResultsEvent]
  (: (self:getMotionRectanglesVector) "add" (motionRectanglesImageComparisonResultsEvent:getMotionRectangles))
  (self:run)
  (values))
(fn TestInputForMotionRectanglesResultsWorker.onEvent [self allBinaryEventObject]
  (self:onMotionRectanglesImageComparisonResultsEvent allBinaryEventObject)
  (values))
(fn TestInputForMotionRectanglesResultsWorker.isRunning [self]
  (do
    (if (= self.lockObject_pTestInputForMotionRectanglesResultsWorker nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    self.running_pTestInputForMotionRectanglesResultsWorker))
(fn TestInputForMotionRectanglesResultsWorker.setRunning [self running]
  (do
    (if (= self.lockObject_pTestInputForMotionRectanglesResultsWorker nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (set self.running_pTestInputForMotionRectanglesResultsWorker running)))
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
            (if (rawequal (or (or (and (< (inputRobotInterface:getName) TempInputRobotNames.DX_NAME) (- 1)) (and (> (inputRobotInterface:getName) TempInputRobotNames.DX_NAME) 1)) 0) 0)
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
      (set self.index_pTestInputForMotionRectanglesResultsWorker (+ self.index_pTestInputForMotionRectanglesResultsWorker 1))
      (: (self:getMotionRectanglesVector) "remove" motionRectangles)
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (. (CommonLabels.getInstance) "ELAPSED")) ((. (require "allbinary_java") "to_string") (timeHelper:getElapsedTNT))) self self.commonStrings.RUN)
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
TestInputForMotionRectanglesResultsWorker

