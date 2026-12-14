# 1

On veut modéliser deux processus : 
- le processus 1 créé le processus 2 puis le processus mThread.
- le processus 2 déréférence le processus mThread pour lire son état.

La création du processus 2 par le processus 1 est modélisée par le booléen P1InitializedP2. Ainsi, la ligne "wait" fait en sorte que le processus 2 attende son initialisation.