import std.mem;

struct Ptr<T, P> {
    //if (std::mem::read_unsigned($, sizeof(P)) != 0)
        T* ptr: P;
    /*else
        P ptr;*/
};