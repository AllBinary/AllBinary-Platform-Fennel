;; Generated Code Do Not Modify
;; package org.allbinary.logic.visual.media
(var ImageIOUtil {})
(tset package.loaded "org.allbinary.logic.visual.media.ImageIOUtil" ImageIOUtil)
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
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var RenderedImage (java_lazy "java.awt.image.RenderedImage"))
(var ImageIO (java_lazy "javax.imageio.ImageIO"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var AbFileNativeUtil (java_lazy "org.allbinary.logic.io.file.AbFileNativeUtil"))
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
(set ImageIOUtil.__index ImageIOUtil)
(set ImageIOUtil.className "ImageIOUtil")
(set ImageIOUtil.javaClassName "org.allbinary.logic.visual.media.ImageIOUtil")
(fn ImageIOUtil._jinit [self]
  self)
(fn ImageIOUtil.new []
  (ImageIOUtil._jinit (setmetatable {} ImageIOUtil)))
(fn ImageIOUtil.read [file]
  (ImageIO.read (AbFileNativeUtil.get file)))
(fn ImageIOUtil.write [renderedImage name file]
  (ImageIO.write renderedImage name (AbFileNativeUtil.get file)))
ImageIOUtil

