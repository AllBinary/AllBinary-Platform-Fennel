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
;; package org.allbinary.opengles
(var GLUtil {})
(tset package.loaded "org.allbinary.opengles.GLUtil" GLUtil)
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
(var Buffer (java_lazy "java.nio.Buffer"))
(var ByteBuffer (java_lazy "java.nio.ByteBuffer"))
(var ByteOrder (java_lazy "java.nio.ByteOrder"))
(var FloatBuffer (java_lazy "java.nio.FloatBuffer"))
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
(set GLUtil.__index GLUtil)
(set GLUtil.className "GLUtil")
(set GLUtil.javaClassName "org.allbinary.opengles.GLUtil")
(fn GLUtil._init_fields [self]
  (set self.BYTES_PER_FLOAT 4)
  (set self.NULL_FLOAT_BUFFER (: (ByteBuffer.allocateDirect 0) "asFloatBuffer")))
(fn GLUtil._jinit [self]
  (GLUtil._init_fields self)
  self)
(fn GLUtil.new []
  (GLUtil._jinit (setmetatable {} GLUtil)))
(fn GLUtil.getInstance []
  GLUtil.instance_f)
(fn GLUtil.makeFloatBuffer3 [self p_a p_b p_c]
  (var b (ByteBuffer.allocateDirect (* 3 self.BYTES_PER_FLOAT)))
  (b:order (ByteOrder.nativeOrder))
  (var buffer (b:asFloatBuffer))
  (buffer:put p_a)
  (buffer:put p_b)
  (buffer:put p_c)
  (self:position buffer 0)
  buffer)
(fn GLUtil.makeFloatBuffer4 [self p_a p_b p_c p_d]
  (var b (ByteBuffer.allocateDirect (* 4 self.BYTES_PER_FLOAT)))
  (b:order (ByteOrder.nativeOrder))
  (var buffer (b:asFloatBuffer))
  (buffer:put p_a)
  (buffer:put p_b)
  (buffer:put p_c)
  (buffer:put p_d)
  (self:position buffer 0)
  buffer)
(fn GLUtil.makeFloatBuffer [self byteBuffer]
  (var b (ByteBuffer.allocateDirect (* (byteBuffer:limit) self.BYTES_PER_FLOAT)))
  (b:order (ByteOrder.nativeOrder))
  (var buffer (b:asFloatBuffer))
  (var unsigned 0)
  (var v 0.0)
  (while (byteBuffer:hasRemaining)
    (set unsigned (band (pick-values 1 (java_int (byteBuffer:get))) 0xFF))
    (set v (/ (+ unsigned 0.0) 255.0))
    (buffer:put v))
  (self:position buffer 0)
  buffer)
(fn GLUtil.position [self buffer newPosition]
  (buffer:position newPosition))
(fn GLUtil.rotateUVs [self uvs angleDegrees pivotU pivotV]
  (var angleRad (math.rad angleDegrees))
  (var cosA (math.cos angleRad))
  (var sinA (math.sin angleRad))
  (for [i 0 (- (or uvs.n (length uvs)) 1) 2]
    (var u (. uvs (+ i 1)))
    (var v (. uvs (+ (+ i 1) 1)))
    (var du (- u pivotU))
    (var dv (- v pivotV))
    (var ru (+ (- (* du cosA) (* dv sinA)) pivotU))
    (var rv (+ (+ (* du sinA) (* dv cosA)) pivotV))
    (tset uvs (+ i 1) ru)
    (tset uvs (+ (+ i 1) 1) rv)))
(set GLUtil.instance_f (GLUtil.new))
GLUtil

