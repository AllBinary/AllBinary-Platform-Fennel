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
(var SaveImageComparisonWorker {})
(tset package.loaded "org.allbinary.media.image.comparison.SaveImageComparisonWorker" SaveImageComparisonWorker)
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
(var ImageComparisonResultsListener (require "org.allbinary.media.image.comparison.ImageComparisonResultsListener"))
(var ComparisonImageInputOutput (java_lazy "org.allbinary.media.image.comparison.ComparisonImageInputOutput"))
(var ImageComparisonResult (java_lazy "org.allbinary.media.image.comparison.ImageComparisonResult"))
(var ImageComparisonResultsEvent (java_lazy "org.allbinary.media.image.comparison.ImageComparisonResultsEvent"))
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
(set SaveImageComparisonWorker.__index SaveImageComparisonWorker)
(set SaveImageComparisonWorker.className "SaveImageComparisonWorker")
(set SaveImageComparisonWorker.javaClassName "org.allbinary.media.image.comparison.SaveImageComparisonWorker")
(set SaveImageComparisonWorker.java_implements " ImageComparisonResultsListener ")
(do
  (set SaveImageComparisonWorker.java_interfaces (fn []
      [ImageComparisonResultsListener])))
(fn SaveImageComparisonWorker._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.running nil)
    (do
      (set self.running false)))
  (set self.imageComparisonInfoVector (BasicArrayListD.new)))
(fn SaveImageComparisonWorker._jinit [self]
  (SaveImageComparisonWorker._init_fields self)
  self)
(fn SaveImageComparisonWorker.new [...]
  (var self (setmetatable {} SaveImageComparisonWorker))
  (SaveImageComparisonWorker._jinit self ...)
  self)
(fn SaveImageComparisonWorker.onImageComparisonResultsEvent [self imageComparisonResultsEvent]
  (self.imageComparisonInfoVector:add imageComparisonResultsEvent)
  (self:run)
  (values))
(fn SaveImageComparisonWorker.onEvent [self allBinaryEventObject]
  (self:onImageComparisonResultsEvent allBinaryEventObject)
  (values))
(fn SaveImageComparisonWorker.isRunning [self]
  self.running)
(fn SaveImageComparisonWorker.setRunning [self running]
  (set self.running running))
(fn SaveImageComparisonWorker.run [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self self.commonStrings.RUN)
      (self:setRunning true)
      (var timeHelper (TimeDelayHelper.new 1000))
      (timeHelper:setStartTimeTNT)
      (var imageComparisonResultsEvent (self.imageComparisonInfoVector:get 0))
      (var imageComparisonInfo (imageComparisonResultsEvent:getImageComparisonResult))
      (self.logUtil:putF (tostring imageComparisonInfo) self self.commonStrings.RUN)
      (: (ComparisonImageInputOutput.new) "save" imageComparisonInfo (imageComparisonInfo:getFrameTwo))
      (self.imageComparisonInfoVector:remove imageComparisonInfo)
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
SaveImageComparisonWorker

