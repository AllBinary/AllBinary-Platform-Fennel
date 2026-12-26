;; Generated Code Do Not Modify
;; package org.allbinary.graphics.opengles
(var BaseAdaptiveQuality {})
(tset package.loaded "org.allbinary.graphics.opengles.BaseAdaptiveQuality" BaseAdaptiveQuality)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var BaseRenderQualitySource (java_lazy "org.allbinary.graphics.opengles.BaseRenderQualitySource"))
(var FrameQuality (java_lazy "org.allbinary.graphics.opengles.FrameQuality"))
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
(fn java_fmax [a b]
  (if (not= a a)
    (do
      a)
    (do
      (if (not= b b)
        (do
          b)
        (do
          (if (and (= a 0) (= b 0))
            (do
              (if (< (/ 1 a) 0)
                (do
                  b)
                (do
                  a)))
            (do
              (if (>= a b)
                (do
                  a)
                (do
                  b)))))))))
(fn java_fmin [a b]
  (if (not= a a)
    (do
      a)
    (do
      (if (not= b b)
        (do
          b)
        (do
          (if (and (= a 0) (= b 0))
            (do
              (if (< (/ 1 b) 0)
                (do
                  b)
                (do
                  a)))
            (do
              (if (<= a b)
                (do
                  a)
                (do
                  b)))))))))
(set BaseAdaptiveQuality.__index BaseAdaptiveQuality)
(set BaseAdaptiveQuality.className "BaseAdaptiveQuality")
(set BaseAdaptiveQuality.javaClassName "org.allbinary.graphics.opengles.BaseAdaptiveQuality")
(fn BaseAdaptiveQuality._init_fields [self]
  (set self.QUALITY_pBaseAdaptiveQuality " quality=")
  (set self.CACHED_pBaseAdaptiveQuality " cached=")
  (set self.START_METHOD_pBaseAdaptiveQuality "start")
  (set self.MEASURED_pBaseAdaptiveQuality " measured=")
  (set self.SCENE_pBaseAdaptiveQuality " scene=")
  (set self.DEMO_pBaseAdaptiveQuality "demo")
  (set self.AVERAGE_MS_pBaseAdaptiveQuality " averageMs=")
  (set self.TARGET_MS_pBaseAdaptiveQuality " targetMs=")
  (set self.LATE_PERCENT_pBaseAdaptiveQuality " latePercent=")
  (set self.STABLE_pBaseAdaptiveQuality " stable=")
  (set self.NEXT_LAUNCH_pBaseAdaptiveQuality " nextLaunch=")
  (set self.MEASURE_METHOD_pBaseAdaptiveQuality "measure")
  (set self.sampler_pBaseAdaptiveQuality (FrameQuality.new))
  (if (= self.source_pBaseAdaptiveQuality nil)
    (do
      (set self.source_pBaseAdaptiveQuality nil)))
  (if (= self.tag_pBaseAdaptiveQuality nil)
    (do
      (set self.tag_pBaseAdaptiveQuality nil)))
  (if (= self.saved_pBaseAdaptiveQuality nil)
    (do
      (set self.saved_pBaseAdaptiveQuality 0)))
  (if (= self.qualityLevel_f_pBaseAdaptiveQuality nil)
    (do
      (set self.qualityLevel_f_pBaseAdaptiveQuality 0)))
  (if (= self.reportedStable_pBaseAdaptiveQuality nil)
    (do
      (set self.reportedStable_pBaseAdaptiveQuality false)))
  (if (= self.lastScene_pBaseAdaptiveQuality nil)
    (do
      (set self.lastScene_pBaseAdaptiveQuality 0)))
  (if (= self.pendingLegacy_pBaseAdaptiveQuality nil)
    (do
      (set self.pendingLegacy_pBaseAdaptiveQuality false))))
(fn BaseAdaptiveQuality._jinit [self source tag]
  (BaseAdaptiveQuality._init_fields self)
  (set self.source_pBaseAdaptiveQuality source)
  (set self.tag_pBaseAdaptiveQuality tag)
  self)
(fn BaseAdaptiveQuality.new [...]
  (var self (setmetatable {} BaseAdaptiveQuality))
  (BaseAdaptiveQuality._jinit self ...)
  self)
(fn BaseAdaptiveQuality.restore [self saved]
  (set self.saved_pBaseAdaptiveQuality saved)
  (set self.qualityLevel_f_pBaseAdaptiveQuality ((fn []
      (if (and (>= saved FrameQuality.LEGACY) (<= saved FrameQuality.ULTRA))
        (do
          saved)
        (do
          FrameQuality.ULTRA))))))
(fn BaseAdaptiveQuality.save [self level] nil)
(fn BaseAdaptiveQuality.qualityLevel [self]
  self.qualityLevel_f_pBaseAdaptiveQuality)
(fn BaseAdaptiveQuality.legacy [self]
  (rawequal self.qualityLevel_f_pBaseAdaptiveQuality FrameQuality.LEGACY))
(fn BaseAdaptiveQuality.start [self maximum]
  (set self.qualityLevel_f_pBaseAdaptiveQuality (math.min maximum self.qualityLevel_f_pBaseAdaptiveQuality))
  (self.sampler_pBaseAdaptiveQuality:reset)
  (set self.lastScene_pBaseAdaptiveQuality FrameQuality.NONE)
  (set self.reportedStable_pBaseAdaptiveQuality false)
  (: (LogUtil.getInstance) "putF" ((. (require "allbinary_java") "to_string") (: (: (: (: (: (StringMaker.new) "append" self.tag_pBaseAdaptiveQuality) "append" self.QUALITY_pBaseAdaptiveQuality) "append" (FrameQuality.name self.qualityLevel_f_pBaseAdaptiveQuality)) "append" self.CACHED_pBaseAdaptiveQuality) "appendboolean" (rawequal self.saved_pBaseAdaptiveQuality self.qualityLevel_f_pBaseAdaptiveQuality))) self self.START_METHOD_pBaseAdaptiveQuality)
  (values))
(fn BaseAdaptiveQuality.samplingDemo [self]
  (if (rawequal (self.source_pBaseAdaptiveQuality:scene) FrameQuality.DEMO)
    (do
      true)
    (do
      (if (not (rawequal self.lastScene_pBaseAdaptiveQuality FrameQuality.NONE))
        (do
          (set self.lastScene_pBaseAdaptiveQuality FrameQuality.NONE)
          (self.sampler_pBaseAdaptiveQuality:reset)
          (set self.reportedStable_pBaseAdaptiveQuality false)))
      false)))
(fn BaseAdaptiveQuality.measure [self now drewScene canRestartDemo]
  (if (or (self:legacy) self.pendingLegacy_pBaseAdaptiveQuality)
    (do
      false)
    (do
      (var scene ((fn []
      (if drewScene
        (do
          (self.source_pBaseAdaptiveQuality:scene))
        (do
          FrameQuality.NONE)))))
      (if (not (rawequal scene self.lastScene_pBaseAdaptiveQuality))
        (do
          (set self.lastScene_pBaseAdaptiveQuality scene)
          (set self.reportedStable_pBaseAdaptiveQuality false)
          (self.sampler_pBaseAdaptiveQuality:reset)))
      (if (not (rawequal scene FrameQuality.DEMO))
        (do
          false)
        (do
          (var target (self.source_pBaseAdaptiveQuality:targetMs))
          (var result (self.sampler_pBaseAdaptiveQuality:sample now scene target self.qualityLevel_f_pBaseAdaptiveQuality))
          (if (< result 0)
            (do
              false)
            (do
              (var stable (rawequal result self.qualityLevel_f_pBaseAdaptiveQuality))
              (if (and stable self.reportedStable_pBaseAdaptiveQuality)
                (do
                  false)
                (do
                  (set self.reportedStable_pBaseAdaptiveQuality stable)
                  (set self.pendingLegacy_pBaseAdaptiveQuality (and (rawequal result FrameQuality.LEGACY) (not canRestartDemo)))
                  (: (LogUtil.getInstance) "putF" ((. (require "allbinary_java") "to_string") (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (StringMaker.new) "append" self.tag_pBaseAdaptiveQuality) "append" self.MEASURED_pBaseAdaptiveQuality) "append" (FrameQuality.name self.qualityLevel_f_pBaseAdaptiveQuality)) "append" self.SCENE_pBaseAdaptiveQuality) "append" self.DEMO_pBaseAdaptiveQuality) "append" self.AVERAGE_MS_pBaseAdaptiveQuality) "appendint" (self.sampler_pBaseAdaptiveQuality:averageMs)) "append" self.TARGET_MS_pBaseAdaptiveQuality) "appendint" target) "append" self.LATE_PERCENT_pBaseAdaptiveQuality) "appendint" (self.sampler_pBaseAdaptiveQuality:latePercent)) "append" self.QUALITY_pBaseAdaptiveQuality) "append" (FrameQuality.name result)) "append" self.STABLE_pBaseAdaptiveQuality) "appendboolean" stable) "append" self.NEXT_LAUNCH_pBaseAdaptiveQuality) "appendboolean" self.pendingLegacy_pBaseAdaptiveQuality)) self self.MEASURE_METHOD_pBaseAdaptiveQuality)
                  (if (not (rawequal result self.saved_pBaseAdaptiveQuality))
                    (do
                      (self:save result)
                      (set self.saved_pBaseAdaptiveQuality result)))
                  (if (or stable self.pendingLegacy_pBaseAdaptiveQuality)
                    (do
                      false)
                    (do
                      (set self.qualityLevel_f_pBaseAdaptiveQuality result)
                      true)))))))))))
(fn BaseAdaptiveQuality.scaledSize [size level]
  (if (or (rawequal level FrameQuality.LOW) (rawequal level FrameQuality.MEDIUM))
    (do
      (math.max 1 (java_idiv (- (band (+ (* size (pick-values 1 ((fn []
      (if (rawequal level FrameQuality.MEDIUM)
        (do
          3)
        (do
          2)))))) 0x80000000) 0xFFFFFFFF) 0x80000000) 4)))
    (do
      size)))
BaseAdaptiveQuality

