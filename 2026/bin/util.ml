let read_lines file =
  let ic = open_in file in
  let rec collect acc =
    try collect (input_line ic :: acc)
    with End_of_file ->
      close_in ic;
      List.rev acc
  in
  collect []
