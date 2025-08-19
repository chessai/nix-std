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
}
