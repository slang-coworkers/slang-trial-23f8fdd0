// struct-post-keyword-attribute.slang

//DIAGNOSTIC_TEST:SIMPLE(diag=CHECK):

// Bracket attributes may not follow the `struct` keyword; they belong in the
// modifier list before `struct` (e.g. `[raypayload] struct P { ... }`).

    struct [raypayload] InvalidPayload
//CHECK:   ^ unexpected token
//CHECK:   ^ unexpected '[', expected '{'
    {
        float4 color : read(caller, anyhit) : write(caller);
    };
