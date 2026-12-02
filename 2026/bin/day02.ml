let input = Util.read_lines "input/day02.txt"

(* hash tables from walmart *)
let correspond = function
  | 'r' -> 0
  | 'o' -> 1
  | 'y' -> 2
  | 'g' -> 3
  | 'b' -> 4
  | 'v' -> 5
  | _ -> -1

let correspond_kun = function
  | 0 -> 'r'
  | 1 -> 'o'
  | 2 -> 'y'
  | 3 -> 'g'
  | 4 -> 'b'
  | 5 -> 'v'
  | _ -> 'e'

let circular_mod i n = ((i mod n) + n) mod n

let dist c s =
  if correspond c = correspond s then 6
  else circular_mod (correspond c - correspond s) 6

(*
  thought process:
  roygbvroygbv
  if I'm at r, the next r is 6 paces. o is 1, y is 2, g is 3, b is 4, v is 5.
  cycles depending on
  for r, o -> r is 1 -> 6
  for o, y -> o is 1 -> 6
  etc.
  so for any x, y is x ^ y we need to define ^ here
  if I'm at 'o' and get 'o' my offset should be what it would've been when I
  got 'r' at 'r'
  similarly:
  'o' get 'b' is 3, i.e. 'r' get 'g'
  'g' get 'o' is 4, i.e. 'r' get 'b'
   o becomes r then b becomes g. g becomes r then o becomes b
   if r is 0, o is 1, ... b is 4, v is 5
   then o to r is 1 to 0, b to g is 4 to 3
   "shifting" o to r and b to g...
   also g to r is 3 to 0, o to b is 1 to -2 i.e. 4
   so let's have a map index = r: 0, o: 1, ..., b: 4, v: 5
   g -> 3, so (index[o] - index[g]) circular mod 6
 *)

let part1 input =
  let rec step acc input i s =
    if i < String.length input then
      let c = String.get input i in
      let increment = dist c s in
      step (acc + increment) input (i + 1)
        (correspond_kun (circular_mod (correspond s + increment) 6))
    else acc
  in
  step 0 input 0 'r'

module CharSet = Set.Make (struct
  type t = char

  let compare a b = compare (correspond a) (correspond b)
end)

(* part2 is just straight math *)

let part2 input =
  let total = String.length input in
  let rec distinct input i set =
    if i < total then
      distinct input (i + 1) (CharSet.add (String.get input i) set)
    else set
  in
  let set = distinct input 0 CharSet.empty in
  let min = CharSet.min_elt set in
  let rem = CharSet.remove min set in
  let rec best now = function
    | [] -> 'e'
    | [ k ] -> k
    | h :: t ->
        let rival = best now t in
        if dist now h > dist now rival then h else rival
  in
  let rec make list rem =
    if CharSet.is_empty rem then list
    else
      let bye =
        best (List.nth list (List.length list - 1)) (CharSet.elements rem)
      in
      make (list @ [ bye ]) (CharSet.remove bye rem)
  in
  let list = make List.[ min ] rem in
  let rec gaps acc = function
    | [] -> acc
    | _ :: [] -> acc
    | c :: s :: t -> gaps (acc + dist c s) (s :: t)
  in
  dist 'r' min + (6 * (total - CharSet.cardinal set)) + gaps 0 list

let () =
  (* grand assumption that input is a one-liner *)
  print_int (part1 (List.hd input));
  print_endline "";
  print_int (part2 (List.hd input));
  print_endline ""
