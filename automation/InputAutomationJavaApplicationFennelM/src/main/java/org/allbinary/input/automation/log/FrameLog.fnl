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
(var File (java_lazy "java.io.File"))
(var FileOutputStream (java_lazy "java.io.FileOutputStream"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var ImageOutputData (java_lazy "org.allbinary.input.automation.ImageOutputData"))
(var LongUtil (java_lazy "org.allbinary.logic.java.number.LongUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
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
(set FrameLog.__index FrameLog)
(set FrameLog.className "FrameLog")
(set FrameLog.javaClassName "org.allbinary.input.automation.log.FrameLog")
(fn FrameLog._init_fields [self]
  (if (= self.frame nil)
    (do
      (set self.frame nil)))
  (set self.infoStringBuffer (StringMaker.new))
  (set self.actionsStringBuffer (StringMaker.new)))
(fn FrameLog._jinit [self frame]
  (FrameLog._init_fields self)
  (set self.frame frame)
  self)
(fn FrameLog.new [...]
  (var self (setmetatable {} FrameLog))
  (FrameLog._jinit self ...)
  self)
(fn FrameLog.addInfo [self infoString]
  (self.infoStringBuffer:append infoString)
  (values))
(fn FrameLog.addActions [self vectorOfStrings]
  (var size (vectorOfStrings:size))
  (for [index 0 (- size 1)]
    (self:addAction (vectorOfStrings:get index))))
(fn FrameLog.addAction [self action]
  (self.actionsStringBuffer:append action)
  (self.actionsStringBuffer:append (. (CommonSeps.getInstance) "NEW_LINE"))
  (values))
(fn FrameLog.write [self]
  (var filePathStringBuffer (StringMaker.new))
  (filePathStringBuffer:append ImageOutputData.SAVE_PATH)
  (filePathStringBuffer:append (LongUtil.fillIn (tostring self.frame)))
  (filePathStringBuffer:append ".txt")
  (var filePath (tostring filePathStringBuffer))
  (var fileOutputStream (FileOutputStream.new (File.new filePath)))
  (fileOutputStream:write FrameLog.frameBytes)
  (fileOutputStream:write [(string.byte (tostring (self:getFrame)) 1 (- 1))])
  (fileOutputStream:write "\n")
  (fileOutputStream:write FrameLog.info)
  (fileOutputStream:write [(string.byte (tostring self.infoStringBuffer) 1 (- 1))])
  (fileOutputStream:write "\n")
  (fileOutputStream:write FrameLog.actions)
  (fileOutputStream:write [(string.byte (tostring self.actionsStringBuffer) 1 (- 1))])
  (fileOutputStream:close)
  (values))
(fn FrameLog.getFrame [self]
  self.frame)
(set FrameLog.frameBytes (: (tostring "Frame: ") "getBytes"))
(set FrameLog.info (: (tostring "Info: \n") "getBytes"))
(set FrameLog.actions (: (tostring "Actions: \n") "getBytes"))
FrameLog

