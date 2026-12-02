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
(var SaveMotionRectanglesResultsWorker {})
(tset package.loaded "org.allbinary.media.image.comparison.motion.SaveMotionRectanglesResultsWorker" SaveMotionRectanglesResultsWorker)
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
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var MotionRectanglesResultsListener (require "org.allbinary.media.image.comparison.motion.MotionRectanglesResultsListener"))
(var MotionRectangles (java_lazy "org.allbinary.media.image.comparison.motion.MotionRectangles"))
(var MotionRectanglesImageInputOutput (java_lazy "org.allbinary.media.image.comparison.motion.MotionRectanglesImageInputOutput"))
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
(set SaveMotionRectanglesResultsWorker.__index SaveMotionRectanglesResultsWorker)
(set SaveMotionRectanglesResultsWorker.className "SaveMotionRectanglesResultsWorker")
(set SaveMotionRectanglesResultsWorker.javaClassName "org.allbinary.media.image.comparison.motion.SaveMotionRectanglesResultsWorker")
(set SaveMotionRectanglesResultsWorker.java_implements " MotionRectanglesResultsListener ")
(do
  (set SaveMotionRectanglesResultsWorker.java_interfaces (fn []
      [MotionRectanglesResultsListener])))
(fn SaveMotionRectanglesResultsWorker._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.running nil)
    (do
      (set self.running false)))
  (if (= self.motionRectanglesVector nil)
    (do
      (set self.motionRectanglesVector nil))))
(fn SaveMotionRectanglesResultsWorker._jinit [self]
  (SaveMotionRectanglesResultsWorker._init_fields self)
  (set self.motionRectanglesVector (BasicArrayListD.new))
  self)
(fn SaveMotionRectanglesResultsWorker.new [...]
  (var self (setmetatable {} SaveMotionRectanglesResultsWorker))
  (SaveMotionRectanglesResultsWorker._jinit self ...)
  self)
(fn SaveMotionRectanglesResultsWorker.getMotionRectanglesVector [self]
  self.motionRectanglesVector)
(fn SaveMotionRectanglesResultsWorker.onMotionRectanglesImageComparisonResultsEvent [self motionRectanglesResultsEvent]
  (: (self:getMotionRectanglesVector) "add" motionRectanglesResultsEvent)
  (self:run)
  (values))
(fn SaveMotionRectanglesResultsWorker.onEvent [self allBinaryEventObject]
  (self:onMotionRectanglesImageComparisonResultsEvent allBinaryEventObject)
  (values))
(fn SaveMotionRectanglesResultsWorker.isRunning [self]
  self.running)
(fn SaveMotionRectanglesResultsWorker.setRunning [self running]
  (set self.running running))
(fn SaveMotionRectanglesResultsWorker.run [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self self.commonStrings.RUN)
      (self:setRunning true)
      (var timeHelper (TimeDelayHelper.new 1000))
      (timeHelper:setStartTimeTNT)
      (var motionRectanglesResultsEvent (: (self:getMotionRectanglesVector) "get" 0))
      (var motionRectangles (motionRectanglesResultsEvent:getMotionRectangles))
      (: (MotionRectanglesImageInputOutput.new) "save" motionRectangles (motionRectanglesResultsEvent:getFrame))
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
SaveMotionRectanglesResultsWorker

