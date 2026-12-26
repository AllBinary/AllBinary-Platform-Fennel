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
;; package org.allbinary.input.automation.log
(var FrameLog {})
(tset package.loaded "org.allbinary.input.automation.log.FrameLog" FrameLog)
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
(var File (java_lazy "java.io.File"))
(var FileOutputStream (java_lazy "java.io.FileOutputStream"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var ImageOutputData (java_lazy "org.allbinary.input.automation.ImageOutputData"))
(var LongUtil (java_lazy "org.allbinary.logic.java.number.LongUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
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
(set FrameLog.__index FrameLog)
(set FrameLog.className "FrameLog")
(set FrameLog.javaClassName "org.allbinary.input.automation.log.FrameLog")
(fn FrameLog._init_fields [self]
  (if (= self.frame_pFrameLog nil)
    (do
      (set self.frame_pFrameLog nil)))
  (set self.infoStringBuffer_pFrameLog (StringMaker.new))
  (set self.actionsStringBuffer_pFrameLog (StringMaker.new)))
(fn FrameLog._jinit [self frame]
  (FrameLog._init_fields self)
  (set self.frame_pFrameLog frame)
  self)
(fn FrameLog.new [...]
  (var self (setmetatable {} FrameLog))
  (FrameLog._jinit self ...)
  self)
(fn FrameLog.addInfo [self infoString]
  (self.infoStringBuffer_pFrameLog:append infoString)
  (values))
(fn FrameLog.addActions [self vectorOfStrings]
  (var size (vectorOfStrings:size))
  (for [index 0 (- size 1)]
    (self:addAction (vectorOfStrings:get index))))
(fn FrameLog.addAction [self action]
  (self.actionsStringBuffer_pFrameLog:append action)
  (self.actionsStringBuffer_pFrameLog:append (. (CommonSeps.getInstance) "NEW_LINE"))
  (values))
(fn FrameLog.write [self]
  (var filePathStringBuffer (StringMaker.new))
  (filePathStringBuffer:append ImageOutputData.SAVE_PATH)
  (filePathStringBuffer:append (LongUtil.fillIn ((. (require "allbinary_java") "to_string") self.frame_pFrameLog)))
  (filePathStringBuffer:append ".txt")
  (var filePath ((. (require "allbinary_java") "to_string") filePathStringBuffer))
  (var fileOutputStream (FileOutputStream.new (File.new filePath)))
  (fileOutputStream:write FrameLog.frameBytes)
  (fileOutputStream:write [(string.byte ((. (require "allbinary_java") "to_string") (self:getFrame)) 1 (- 1))])
  (fileOutputStream:write "\n")
  (fileOutputStream:write FrameLog.info)
  (fileOutputStream:write [(string.byte ((. (require "allbinary_java") "to_string") self.infoStringBuffer_pFrameLog) 1 (- 1))])
  (fileOutputStream:write "\n")
  (fileOutputStream:write FrameLog.actions)
  (fileOutputStream:write [(string.byte ((. (require "allbinary_java") "to_string") self.actionsStringBuffer_pFrameLog) 1 (- 1))])
  (fileOutputStream:close)
  (values))
(fn FrameLog.getFrame [self]
  self.frame_pFrameLog)
(set FrameLog.frameBytes [(string.byte (tostring "Frame: ") 1 (- 1))])
(set FrameLog.info [(string.byte (tostring "Info: \n") 1 (- 1))])
(set FrameLog.actions [(string.byte (tostring "Actions: \n") 1 (- 1))])
FrameLog

