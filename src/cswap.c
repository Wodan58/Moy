/*
    module  : cswap.c
    version : 1.11
    date    : 09/20/26
*/
#ifndef CSWAP_C
#define CSWAP_C

/**
Q0  OK  3330  #cswap  :  DA  ->
Pop the location of an element from the code stack.
Swap that element with the top of the data stack.
*/
void cswap_(pEnv env)
{
    Node node, jump, elem;

    PARM(1, ANYTYPE);
    node = vec_pop(env->stck);
    jump = vec_pop(env->prog);
    elem = vec_at(env->prog, jump.u.num);
    vec_at(env->prog, jump.u.num) = node;	/* write node */
    vec_push(env->stck, elem);
}
#endif
