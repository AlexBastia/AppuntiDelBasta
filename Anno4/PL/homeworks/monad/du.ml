(* Guided Exercise 12: du, with monads and with effect handlers (starter code).
   Needs OCaml 5.3.

   Replace each  todo ()  with your code, then run
     dune exec ./du.exe
   The output for Questions 1 and 2 is at the end of this file. *)

open Effect
open Effect.Deep

(* A file system: files with their sizes, directories, and directories that we
   are not allowed to read. *)
type fs = File of string * int | Dir of string * fs list | Locked of string

let todo () = failwith "TODO"

let join parent name = if parent = "" then name else parent ^ "/" ^ name
let line n path = Printf.sprintf "%d  %s" n path
let warning path = Printf.sprintf "du: cannot read %s: Permission denied" path

let home =
  Dir ("home", [
      Dir ("alice", [File ("notes.txt", 3); File ("photo.jpg", 40)]);
      Locked "bob";
      Dir ("carol", [File ("thesis.pdf", 25); Dir ("drafts", [File ("v1.tex", 2)])])])

(* ---------- Part 1: two monads ---------- *)

module Error = struct
  type 'a t = ('a, string) result
  let return x = Ok x
  let ( >>= ) m f = match m with Error p -> Error p | Ok x -> f x
  let ( let* ) = ( >>= )
  let fail p = Error p
end

(* Question 1. The total size of t, or the path of the first locked directory.
   parent is the path of the directory that contains t. *)
let rec du_error (parent : string) (t : fs) : int Error.t = let open Error in
  match t with
  | File (_, n) -> return n
  | Locked name -> fail name
  | Dir (name, children) ->
    let path = join parent name in
    todo ()

module Writer = struct
  type 'a t = 'a * string list
  let return x = (x, [])
  let ( >>= ) (x, l1) f = let y, l2 = f x in (y, l1 @ l2)
  let ( let* ) = ( >>= )
  let output s = ((), [s])
end

(* Question 2. The total size of t, and a log with  line n path  for each
   directory, after the lines of its subdirectories. A locked directory counts
   as 0, for now. *)
let rec du_writer (parent : string) (t : fs) : int Writer.t = let open Writer in
  match t with
  | File (_, n) -> return n
  | Locked _ -> return 0
  | Dir (name, children) -> todo ()
    (*let path = join parent name in*)
    (* Call du_writer recursively on children, and sum *)
    (*let rec sum ds = (match ds with
      | [] -> 0
      | c::cs -> todo ()

        (*let* size = du_writer c path in
        let* size_cs = sum cs
        return (size + size_cs)) in
    let* size = sum children in
    let* () = output (string_of_int size ^ " lksjfl") in
    return size*)*)

(* ---------- Part 2: combining them ---------- *)

(* du, for any monad with the two operations. *)
module type DU_MONAD = sig
  type 'a t
  val return : 'a -> 'a t
  val ( >>= ) : 'a t -> ('a -> 'b t) -> 'b t
  val output : string -> unit t
  val denied : string -> int t
end

module Du (M : DU_MONAD) = struct
  open M
  let ( let* ) = ( >>= )
  let rec du parent t = match t with
    | File (_, n) -> return n
    | Locked name -> denied (join parent name)
    | Dir (name, children) ->
      let path = join parent name in
      let rec sum cs = match cs with
        | [] -> return 0
        | c :: cs -> let* a = du path c in let* b = sum cs in return (a + b) in
      let* n = sum children in
      let* () = output (line n path) in
      return n
end

(* Question 3 *)
module Error_of_writer = struct
  type 'a t = ('a * string list, string) result
  let return x = Ok (x, [])
  let ( >>= ) (m : 'a t) (f : 'a -> 'b t) : 'b t = match m with Error p -> Error p | Ok(v, l) -> match f v with 
    let output (s : string) : unit t = Ok ((), [s]) 
  let denied (p : string) : int t = Error p
end

(* Question 3 *)
module Writer_of_error = struct
  type 'a t = ('a, string) result * string list
  let return x = (Ok x, [])
  let ( >>= ) (m : 'a t) (f : 'a -> 'b t) : 'b t = todo ()
  let output (s : string) : unit t = todo ()
  let denied (p : string) : int t = todo ()
end

module Du1 = Du (Error_of_writer)
module Du2 = Du (Writer_of_error)

(* ---------- Part 3: handlers ---------- *)

type _ Effect.t += Output : string -> unit Effect.t
type _ Effect.t += Denied : string -> int Effect.t

let rec du parent t = match t with
  | File (_, n) -> n
  | Locked name -> perform (Denied (join parent name))
  | Dir (name, children) ->
    let path = join parent name in
    let n = List.fold_left (fun acc c -> acc + du path c) 0 children in
    perform (Output (line n path));
    n

(* Question 5 *)
let collect (f : unit -> 'a) : 'a * string list =
  match f () with
  | v -> (v, [])
  | effect (Output s), k -> 
      (* k : unit ...*)
      (* the continue runns until we leave the match statement? Not sure what this means. Otherwise it would never return... *)
      let v , w = continue k () in
      (v, s :: w)

let abort (f : unit -> 'a) : ('a, string) result =
  match f () with
  | v -> Ok v
  | effect (Denied p), k -> Error p

(* Question 6: what du really does. Returns the result and the exit status. *)
let skip (f : unit -> 'a) : 'a * int =
  let status = ref 0 in
  match f () with
  | v -> (v, !status)
  | effect (Denied p), k -> 
      (*perform (Output p); continue k 0*)
      status := 1;
      let () = perform (Output (warning p)) in
      continue k 0

(* Question 7: du -s prints only the line for the top directory, which is
   the last one. *)
let summarize (f : unit -> 'a) : 'a =
  let last = ref "" in
  match f () with
  | v -> todo ()
  | effect (Output s), k -> todo ()

(* ---------- Tests ---------- *)

let section s = Printf.printf "\n== %s ==\n" s
let attempt f = try f () with Failure _ -> print_endline "(not done yet)"
let show_log l = String.concat "" (List.map (fun s -> "\n    " ^ s) l)
let show_result show = function Ok v -> "Ok " ^ show v | Error p -> "Error " ^ p
let show_int_log (n, l) = Printf.sprintf "(%d, [%s])" n (show_log l)

let () =
  section "Question 1: error";
  attempt (fun () -> print_endline (show_result string_of_int (du_error "" home)));
  section "Question 2: writer";
  attempt (fun () -> let n, l = du_writer "" home in Printf.printf "%d%s\n" n (show_log l));
  section "Question 3: error of writer";
  attempt (fun () -> print_endline (show_result show_int_log (Du1.du "" home)));
  section "Question 3: writer of error";
  attempt (fun () ->
      let r, l = Du2.du "" home in
      Printf.printf "%s, log:%s\n" (show_result string_of_int r) (show_log l));
  section "Question 5: collect (abort du)";
  attempt (fun () ->
      let r, l = collect (fun () -> abort (fun () -> du "" home)) in
      Printf.printf "%s, log:%s\n" (show_result string_of_int r) (show_log l));
  section "Question 5: abort (collect du)";
  attempt (fun () ->
      print_endline (show_result show_int_log (abort (fun () -> collect (fun () -> du "" home)))));
  section "Question 6: collect (skip du)";
  attempt (fun () ->
      let (n, status), l = collect (fun () -> skip (fun () -> du "" home)) in
      Printf.printf "%d, exit status %d, log:%s\n" n status (show_log l));
  section "Question 6: skip (collect du)";
  attempt (fun () ->
      try ignore (skip (fun () -> collect (fun () -> du "" home)))
      with Effect.Unhandled _ -> print_endline "Effect.Unhandled");
  section "Question 7: collect (skip (summarize du))";
  attempt (fun () ->
      let (n, status), l = collect (fun () -> skip (fun () -> summarize (fun () -> du "" home))) in
      Printf.printf "%d, exit status %d, log:%s\n" n status (show_log l))

(* Output of the solutions for Questions 1 and 2. The other questions ask you
   to predict the output first, so it is not shown here.

   == Question 1: error ==
   Error home/bob

   == Question 2: writer ==
   70
       43  home/alice
       2  home/carol/drafts
       27  home/carol
       70  home
*)
