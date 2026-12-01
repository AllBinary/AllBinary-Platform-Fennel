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
;; package org.allbinary.media.graphics.geography.map.racetrack
(var RaceTracksPathPrinter {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.racetrack.RaceTracksPathPrinter" RaceTracksPathPrinter)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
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
(set RaceTracksPathPrinter.__index RaceTracksPathPrinter)
(set RaceTracksPathPrinter.className "RaceTracksPathPrinter")
(set RaceTracksPathPrinter.javaClassName "org.allbinary.media.graphics.geography.map.racetrack.RaceTracksPathPrinter")
(fn RaceTracksPathPrinter._jinit [self]
  self)
(fn RaceTracksPathPrinter.new []
  (RaceTracksPathPrinter._jinit (setmetatable {} RaceTracksPathPrinter)))
(fn RaceTracksPathPrinter.printPath [self list_jf]
  (var size (list_jf:size))
  (for [index 0 (- size 1)]
    (var anyType (list_jf:get index))
    (PreLogUtil.put (tostring (: (: (: (StringMaker.new) "append" "pathList.add(cellPositionFactory.getInstance") "append" (tostring anyType)) "append" ");")) self "printPath")))
(fn RaceTracksPathPrinter.printPaths [self list_jf]
  (var size (list_jf:size))
  (for [index 0 (- size 1)]
    (print (tostring (: (: (: (StringMaker.new) "append" " Path ") "appendint" index) "append" (. (CommonLabels.getInstance) "COLON_SEP"))))
    (self:printPath (list_jf:get index))))
RaceTracksPathPrinter

