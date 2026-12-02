let input = Util.read_lines "input/day01.txt"

let common_fn input pair_compare =
  let rec santize = function
    | [] -> []
    | h :: t -> int_of_string h :: santize t
  in
  let santizied = santize input in
  let rec count ls tbl =
    match ls with
    | [] -> tbl
    | h :: t ->
        let new_count =
          match Hashtbl.find_opt tbl h with Some c -> c + 1 | None -> 1
        in
        Hashtbl.replace tbl h new_count;
        count t tbl
  in
  let table = count santizied (Hashtbl.create 0) in
  let make_pair key value acc = (key, value) :: acc in
  let pairs = Hashtbl.fold make_pair table [] in
  let sorted = List.sort pair_compare pairs in
  let some_common n pairs = List.take n pairs in
  let some_common_three_pairs = some_common 3 sorted in
  let some_common_three = List.map (fun x -> fst x) some_common_three_pairs in
  let rec mul = function [] -> 1 | h :: t -> h * mul t in
  mul some_common_three

let part1 input =
  let pair_compare (_, v1) (_, v2) = compare v2 v1 in
  common_fn input pair_compare

let part2 input =
  let pair_compare (_, v1) (_, v2) = compare v1 v2 in
  common_fn input pair_compare

let () =
  print_int (part1 input);
  print_newline ();
  print_int (part2 input);
  print_newline ()
