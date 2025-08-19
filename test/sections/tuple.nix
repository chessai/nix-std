with { std = import ./../../default.nix; };
with std;

with (import ./../framework.nix);

section "std.tuple" {
  toAttrset = string.unlines [
    (assertEqual { x = 10; y = 20; } (tuple.toAttrset ["x" "y"] (tuple.tuple2 10 20)))
    (assertEqual { a = 1; b = 2; c = 3; } (tuple.toAttrset ["a" "b" "c"] (tuple.tuple3 1 2 3)))
    (assertEqual { foo = "hello"; } (tuple.toAttrset ["foo"] (tuple.tuple1 "hello")))
    (assertEqual { } (tuple.toAttrset [ ] (tuple.tuple0)))
    (assertEqual false (builtins.tryEval (tuple.toAttrset ["x" "y" "z"] (tuple.tuple2 10 20))).success)
    (assertEqual false (builtins.tryEval (tuple.toAttrset ["x"] (tuple.tuple2 10 20))).success)
  ];

  toPair = string.unlines [
    (assertEqual { name = "x"; value = 10; } (tuple.toPair (tuple.tuple2 "x" 10)))
    (assertEqual { name = "foo"; value = "bar"; } (tuple.toPair (tuple.tuple2 "foo" "bar")))
  ];

  toList = string.unlines [
    (assertEqual [] (tuple.toList tuple.tuple0))
    (assertEqual [1] (tuple.toList (tuple.tuple1 1)))
    (assertEqual [1 2] (tuple.toList (tuple.tuple2 1 2)))
    (assertEqual [1 2 3] (tuple.toList (tuple.tuple3 1 2 3)))
    (assertEqual ["a" "b" "c" "d"] (tuple.toList (tuple.tuple4 "a" "b" "c" "d")))
    (assertEqual false (builtins.tryEval (tuple.toList { _0 = 1; _1 = 2; _2 = 3; _3 = 4; _4 = 5; _5 = 6; _6 = 7; _7 = 8; _8 = 9; _9 = 10; _10 = 11; })).success)
  ];
}
