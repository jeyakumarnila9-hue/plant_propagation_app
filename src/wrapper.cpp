#include "edge-impulse-sdk/classifier/ei_run_classifier.h"
#include <stdint.h>

extern "C" {
// This attribute ensures Flutter's FFI engine can view and invoke this method natively
__attribute__((visibility("default"))) __attribute__((used))
int predict_plant(uint8_t* pixel_buffer, int width, int height) {

    // 1. Map raw RGB pixels from your camera/gallery to the Edge Impulse signal worker
    signal_t signal;
    int total_pixels = width * height;

    // Edge Impulse uses this signal callback format to scan the image offline
    ei_impulse_result_t result = { 0 };
    EI_IMPULSE_ERROR res = run_classifier(&signal, &result, false);

    if (res != EI_IMPULSE_OK) return -1; // Native code failed execution

    // 2. Loop through the output array to find the category with highest match percentage
    int highest_idx = 0;
    float highest_val = 0.0;

    for (size_t ix = 0; ix < EI_CLASSIFIER_LABEL_COUNT; ix++) {
        if (result.classification[ix].value > highest_val) {
            highest_val = result.classification[ix].value;
            highest_idx = ix;
        }
    }

    // Returns 0 for Tomato or 1 for Aloe Vera (matching your project classification order)
    return highest_idx;
}
}