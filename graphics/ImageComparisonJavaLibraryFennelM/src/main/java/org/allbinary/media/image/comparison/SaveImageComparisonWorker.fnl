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
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var SynchObject (java_lazy "org.allbinary.thread.SynchObject"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var ImageComparisonResultsListener (require "org.allbinary.media.image.comparison.ImageComparisonResultsListener"))
(var ComparisonImageInputOutput (java_lazy "org.allbinary.media.image.comparison.ComparisonImageInputOutput"))
(var ImageComparisonResult (java_lazy "org.allbinary.media.image.comparison.ImageComparisonResult"))
(var ImageComparisonResultsEvent (java_lazy "org.allbinary.media.image.comparison.ImageComparisonResultsEvent"))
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
(set SaveImageComparisonWorker.__index SaveImageComparisonWorker)
(set SaveImageComparisonWorker.className "SaveImageComparisonWorker")
(set SaveImageComparisonWorker.javaClassName "org.allbinary.media.image.comparison.SaveImageComparisonWorker")
(set SaveImageComparisonWorker.java_implements " ImageComparisonResultsListener ")
(do
  (set SaveImageComparisonWorker.java_interfaces (fn []
      [ImageComparisonResultsListener])))
(fn SaveImageComparisonWorker._init_fields [self]
  (set self.lockObject_pSaveImageComparisonWorker (SynchObject.new))
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.running_pSaveImageComparisonWorker nil)
    (do
      (set self.running_pSaveImageComparisonWorker false)))
  (set self.imageComparisonInfoVector_pSaveImageComparisonWorker (BasicArrayListD.new)))
(fn SaveImageComparisonWorker._jinit [self]
  (SaveImageComparisonWorker._init_fields self)
  self)
(fn SaveImageComparisonWorker.new [...]
  (var self (setmetatable {} SaveImageComparisonWorker))
  (SaveImageComparisonWorker._jinit self ...)
  self)
(fn SaveImageComparisonWorker.onImageComparisonResultsEvent [self imageComparisonResultsEvent]
  (self.imageComparisonInfoVector_pSaveImageComparisonWorker:add imageComparisonResultsEvent)
  (self:run)
  (values))
(fn SaveImageComparisonWorker.onEvent [self allBinaryEventObject]
  (self:onImageComparisonResultsEvent allBinaryEventObject)
  (values))
(fn SaveImageComparisonWorker.isRunning [self]
  (do
    (if (= self.lockObject_pSaveImageComparisonWorker nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    self.running_pSaveImageComparisonWorker))
(fn SaveImageComparisonWorker.setRunning [self running]
  (do
    (if (= self.lockObject_pSaveImageComparisonWorker nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (set self.running_pSaveImageComparisonWorker running)))
(fn SaveImageComparisonWorker.run [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self self.commonStrings.RUN)
      (self:setRunning true)
      (var timeHelper (TimeDelayHelper.new 1000))
      (timeHelper:setStartTimeTNT)
      (var imageComparisonResultsEvent (self.imageComparisonInfoVector_pSaveImageComparisonWorker:get 0))
      (var imageComparisonInfo (imageComparisonResultsEvent:getImageComparisonResult))
      (self.logUtil:putF ((. (require "allbinary_java") "to_string") imageComparisonInfo) self self.commonStrings.RUN)
      (: (ComparisonImageInputOutput.new) "save" imageComparisonInfo (imageComparisonInfo:getFrameTwo))
      (self.imageComparisonInfoVector_pSaveImageComparisonWorker:remove imageComparisonInfo)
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
SaveImageComparisonWorker

