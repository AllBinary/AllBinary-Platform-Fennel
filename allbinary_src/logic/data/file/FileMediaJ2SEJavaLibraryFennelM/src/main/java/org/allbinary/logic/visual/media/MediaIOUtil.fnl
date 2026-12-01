;; Generated Code Do Not Modify
;; package org.allbinary.logic.visual.media
(var MediaIOUtil {})
(tset package.loaded "org.allbinary.logic.visual.media.MediaIOUtil" MediaIOUtil)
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
(var ImageIO (java_lazy "javax.imageio.ImageIO"))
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
(set MediaIOUtil.__index MediaIOUtil)
(set MediaIOUtil.className "MediaIOUtil")
(set MediaIOUtil.javaClassName "org.allbinary.logic.visual.media.MediaIOUtil")
(fn MediaIOUtil._jinit [self]
  self)
(fn MediaIOUtil.new []
  (MediaIOUtil._jinit (setmetatable {} MediaIOUtil)))
(fn MediaIOUtil.getInstance []
  MediaIOUtil.instance_f)
(fn MediaIOUtil.getReaderFormatNames [self]
  (ImageIO.getReaderFormatNames))
(fn MediaIOUtil.getWriterFormatNames [self]
  (ImageIO.getWriterFormatNames))
(set MediaIOUtil.instance_f (MediaIOUtil.new))
MediaIOUtil

