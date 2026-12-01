let input = Util.read_lines "input/day01.txt"

let part1 input =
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
  let pair_compare (_, v1) (_, v2) = compare v2 v1 in
  let sorted = List.sort pair_compare pairs in
  let most_common n pairs = List.take n pairs in
  let most_common_three_pairs = most_common 3 sorted in
  let most_common_three = List.map (fun x -> fst x) most_common_three_pairs in
  let rec mul = function [] -> 1 | h :: t -> h * mul t in
  mul most_common_three

let part2 _ = 0

let () =
  print_int (part1 input);
  print_newline ();
  print_int (part2 input)
