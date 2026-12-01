;; Generated Code Do Not Modify
;; package org.allbinary.media.image
(var BufferedImageUtil2 {})
(tset package.loaded "org.allbinary.media.image.BufferedImageUtil2" BufferedImageUtil2)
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
(var Graphics2D (java_lazy "java.awt.Graphics2D"))
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var ImageUtil (java_lazy "org.allbinary.media.image.ImageUtil"))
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
(set BufferedImageUtil2.__index BufferedImageUtil2)
(set BufferedImageUtil2.className "BufferedImageUtil2")
(set BufferedImageUtil2.javaClassName "org.allbinary.media.image.BufferedImageUtil2")
(fn BufferedImageUtil2._init_fields [self]
  (set self.imageUtil (ImageUtil.getInstance)))
(fn BufferedImageUtil2._jinit [self]
  (BufferedImageUtil2._init_fields self)
  self)
(fn BufferedImageUtil2.new []
  (BufferedImageUtil2._jinit (setmetatable {} BufferedImageUtil2)))
(fn BufferedImageUtil2.getInstance []
  BufferedImageUtil2.instance_f)
(fn BufferedImageUtil2.createSpriteImage [self bufferedImageArray]
  (var columns (or bufferedImageArray.n (length bufferedImageArray)))
  (var max columns)
  (var rows 0)
  (if (< (or bufferedImageArray.n (length bufferedImageArray)) columns)
    (do
      (set columns (or bufferedImageArray.n (length bufferedImageArray)))))
  (set rows (pick-values 1 (java_idiv (or bufferedImageArray.n (length bufferedImageArray)) columns)))
  (if (not (rawequal (math.fmod (or bufferedImageArray.n (length bufferedImageArray)) columns) 0))
    (do
      (set rows (+ rows 1))))
  (var bufferedImage (self.imageUtil:create (* (: (. bufferedImageArray 1) "getWidth" nil) columns) (* (: (. bufferedImageArray 1) "getHeight" nil) rows)))
  (var g (bufferedImage:createGraphics))
  (var columnIndex 0)
  (var rowIndex 0)
  (for [index 0 (- (or bufferedImageArray.n (length bufferedImageArray)) 1)]
    (if (and (not (rawequal (java_idiv index max) 0)) (rawequal (math.fmod index max) 0))
      (do
        (set rowIndex (+ rowIndex 1))
        (set columnIndex 0)))
    (g:drawImage (. bufferedImageArray (+ index 1)) (* (: (. bufferedImageArray (+ index 1)) "getWidth" nil) columnIndex) (* (: (. bufferedImageArray (+ index 1)) "getHeight" nil) rowIndex) (: (. bufferedImageArray (+ index 1)) "getWidth" nil) (: (. bufferedImageArray (+ index 1)) "getHeight" nil) nil)
    (set columnIndex (+ columnIndex 1)))
  (g:dispose)
  bufferedImage)
(set BufferedImageUtil2.instance_f (BufferedImageUtil2.new))
BufferedImageUtil2

