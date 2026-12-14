------------------------------- MODULE 2figure -------------------------------
EXTENDS Naturals, TLC

(*
(* PlusCal options (-sf) *)
--algorithm PetersonN {
variables 
    mThread = 0;
    P1InitializedP2 = FALSE;

process (P1 = 1)
{
initP2: P1InitializedP2 := TRUE;
init:   mThread := 1;
}
process (P2 = 2)
{
wait:   await(P1InitializedP2 = TRUE);
deref:  assert(mThread = 1);
}
}
*)

\* BEGIN TRANSLATION
VARIABLES pc, mThread, isP2Init

vars == << pc, mThread, isP2Init >>

ProcSet == {1} \cup {2}

Init == (* Global variables *)
        /\ mThread = 1
        /\ isP2Init = FALSE
        /\ pc = [self \in ProcSet |-> CASE self = 1 -> "initP2"
                                        [] self = 2 -> "wait"]

initP2 == /\ pc[1] = "initP2"
          /\ isP2Init' = TRUE
          /\ pc' = [pc EXCEPT ![1] = "init"]
          /\ UNCHANGED mThread

init == /\ pc[1] = "init"
        /\ mThread' = 0
        /\ pc' = [pc EXCEPT ![1] = "Done"]
        /\ UNCHANGED isP2Init

P1 == initP2 \/ init

wait == /\ pc[2] = "wait"
        /\ (isP2Init = TRUE)
        /\ pc' = [pc EXCEPT ![2] = "deref"]
        /\ UNCHANGED << mThread, isP2Init >>

deref == /\ pc[2] = "deref"
         /\ Assert((mThread = 0), 
                   "Failure of assertion at line 19, column 9.")
         /\ pc' = [pc EXCEPT ![2] = "Done"]
         /\ UNCHANGED << mThread, isP2Init >>

P2 == wait \/ deref

(* Allow infinite stuttering to prevent deadlock on termination. *)
Terminating == /\ \A self \in ProcSet: pc[self] = "Done"
               /\ UNCHANGED vars

Next == P1 \/ P2
           \/ Terminating

Spec == /\ Init /\ [][Next]_vars
        /\ SF_vars(P1)
        /\ SF_vars(P2)

Termination == <>(\A self \in ProcSet: pc[self] = "Done")

\* END TRANSLATION

(* Propositional variables *)

=============================================================================
