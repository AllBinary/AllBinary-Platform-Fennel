;; Generated Code Do Not Modify
;; package org.allbinary.logic.communication.sql
(var SqlStrings {})
(tset package.loaded "org.allbinary.logic.communication.sql.SqlStrings" SqlStrings)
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
(set SqlStrings.__index SqlStrings)
(set SqlStrings.className "SqlStrings")
(set SqlStrings.javaClassName "org.allbinary.logic.communication.sql.SqlStrings")
(fn SqlStrings._init_fields [self]
  (set self.CREATE_DATABASE "CREATE DATABASE ")
  (set self.DROP_TABLE "DROP TABLE ")
  (set self.CREATE_TABLE "CREATE TABLE ")
  (set self.START " (")
  (set self.SELECT "SELECT ")
  (set self.FROM " FROM ")
  (set self.SELECT_ALL "SELECT *")
  (set self.WHERE " WHERE ")
  (set self.AND " AND ")
  (set self.UPDATE "UPDATE ")
  (set self.SET " SET ")
  (set self.SELECT_ALL_FROM (.. ((. (require "allbinary_java") "to_string") self.SELECT_ALL) ((. (require "allbinary_java") "to_string") self.FROM)))
  (set self.DELETE "DELETE")
  (set self.LIKE_QUOTE " LIKE \"")
  (set self.INSERT_INTO "INSERT INTO ")
  (set self.VALUES " VALUES ('")
  (set self.ORDER_BY "ORDER BY")
  (set self.COUNT "COUNT(")
  (set self.ASC "ASC")
  (set self.DESC "DESC")
  (set self.PRIMARY_KEY "PRIMARY KEY(")
  (set self.END ") )")
  (set self.EQUAL_QUOTE " = \"")
  (set self.CLOSE_QUOTE (. (CommonSeps.getInstance) "QUOTE"))
  (set self.EQUAL_QUOTE_NO_SPACE "=\"")
  (set self.ESCAPE "\\")
  (set self.DOUBLE_ESCAPE "\\\\")
  (set self.MORE_THAN_QUOTE " > \"")
  (set self.LESS_THAN_QUOTE " < \"")
  (set self.SINGLE_QUOTE_COMMA_SEP "','")
  (set self.ID "ID")
  (set self.SQL_STATEMENT_LABEL "SQL Statement: ")
  (set self.COLUMN_VALUE "\nColumn Value: ")
  (set self.CREATE_RETURN " Created Successfully")
  (set self.FIELD_VALUE "\nField Value: "))
(fn SqlStrings._jinit [self]
  (SqlStrings._init_fields self)
  self)
(fn SqlStrings.new []
  (SqlStrings._jinit (setmetatable {} SqlStrings)))
(fn SqlStrings.getInstance []
  SqlStrings.instance_f)
(set SqlStrings.instance_f (SqlStrings.new))
SqlStrings

