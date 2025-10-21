import macros

import strutils
export strutils

import sequtils
export sequtils

import options
export options

import tables
export tables

import colors
export colors


import pkg/colors/highlighter
export highlighter


# JSONY+
import json
export json
import pkg/jsony_plus
export jsony_plus
import pkg/jsony_plus/serialized_node
export serialized_node


import pkg/web
export web
import pkg/web/util
export util

import pkg/html
export html

import pkg/css
export css

# when defined(js):
import pkg/dom
export dom


# import transport/transport
# import transport/transport_types
# import transport/transport_client
# export transport
# export transport_types
# export transport_client

import pkg/jsony_plus/displayable
export displayable


import essentials
export essentials


import hashes
export hashes

# proc myProc(a: int, b: int): string =
#   "Hello world! " & $a & " " & $b
# let cb = newCallback[string](myProc)
# # echo cb(1, 2)



when defined(js):
  import jsffi
  export jsffi




type ThingError* = object of ValueError
macro error*(msg: typed): untyped =
  result = quote do:
    raise newException(ThingError, `msg`)

const running* = defined(isMainModule) and isMainModule

macro has*(ident: untyped): untyped =
  result = quote do:
    some(`ident`)

macro main*(body: untyped): untyped =
  quote do:
    when isMainModule:
      `body`



# int - float
# and float - int

# echo $(1 - 2.5)


import pkg/colors
export colors

proc header*(str: string): string = (" " & str & " ").blue.bold.underline 
const seperator*: string = "══════════════════════════════════════════════════".bold

when defined(log):
  const DO_LOG = true
else:
  const DO_LOG = false

proc log*(msgs: varargs[string]) {.inline} =
  if not DO_LOG:
    return
  echo "[LOG] ", msgs.join(" | ")
proc logOn*(condition: bool, msgs: varargs[string]) =
  if not DO_LOG:
    return
  if condition:
    echo "[LOGGED ON] ", seperator
    echo "[LOGGED ON] " & msgs.join("\n")
proc PrettyField*[T](name: string, value: T): string =
  var str = $value
  
  # Handle Option types
  when T is Option:
    if value.isSome:
      str = &"some({$value.get})".yellow
    else:
      str = "none()".red & styleBright
  # Handle basic types
  elif T is string:
    str = ("\"" & str & "\"").green
  elif T is SomeInteger or T is SomeFloat:
    str = str.yellow
  elif T is bool:
    str = str.magenta
  # Handle sequence types
  elif T is seq:
    str = &"[{$value.len}]".cyan
  result = name.cyan & ": ".grey & str
proc prettyField*[T](value: T, name: string): string =
  return PrettyField(name, value)
# let cb = newCallback[void](proc() = echo "Hello world!")

# cb(2)



proc toKeyEvent*(ev: Event): KeyboardEvent =
  # if not (ev of KeyboardEvent):
    # builtin.error "Expected a KeyboardEvent, got: " & $ev.`type`
  return cast[KeyboardEvent](ev)
proc toMouseEvent*(ev: Event): MouseEvent =
  return cast[MouseEvent](ev)



# import transport/transport_types
# import transport/transport_client
# export transport_types
# export transport_client
# const URL = "ws://127.0.0.1:8002/transport"
# const URL_TIMEOUT = 1000
# let tc*: TransportClient = newTransportClient(URL, URL_TIMEOUT)