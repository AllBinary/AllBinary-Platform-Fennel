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
;; package org.allbinary.ag.game.vector
(var HealthVectorData {})
(tset package.loaded "org.allbinary.ag.game.vector.HealthVectorData" HealthVectorData)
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
(set HealthVectorData.__index HealthVectorData)
(set HealthVectorData.className "HealthVectorData")
(set HealthVectorData.javaClassName "org.allbinary.ag.game.vector.HealthVectorData")
(fn HealthVectorData._jinit [self]
  self)
(fn HealthVectorData.new []
  (HealthVectorData._jinit (setmetatable {} HealthVectorData)))
(set HealthVectorData.points [[{"jt" "I" 1 2 2 1} {"jt" "I" 1 3 2 2} {"jt" "I" 1 3 2 2} {"jt" "I" 1 4 2 1} {"jt" "I" 1 4 2 1} {"jt" "I" 1 5 2 1} {"jt" "I" 1 5 2 1} {"jt" "I" 1 6 2 2} {"jt" "I" 1 6 2 2} {"jt" "I" 1 6 2 3} {"jt" "I" 1 6 2 3} {"jt" "I" 1 3 2 6} {"jt" "I" 1 3 2 6} {"jt" "I" 1 0 2 3} {"jt" "I" 1 0 2 3} {"jt" "I" 1 0 2 2} {"jt" "I" 1 0 2 2} {"jt" "I" 1 1 2 1} {"jt" "I" 1 1 2 1} {"jt" "I" 1 2 2 1} {"jt" "I" 1 1000 2 1000}]])
HealthVectorData

