#pragma once

#include "stdout.h"

struct BlockDesignator{
    int start;
    size_t size;
    bool string;
};

bool CompareStrings(char* string0, size_t size0, char* string1, size_t size1);
struct BlockDesignator GetBlock(char* string, size_t str_len, int index);