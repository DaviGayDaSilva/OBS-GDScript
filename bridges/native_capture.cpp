// Bridge C++ para captura nativa de janela/tela (stub).
#include <cstdint>
#include <vector>

struct CaptureFrame {
    std::vector<std::uint8_t> rgba;
    std::uint32_t width;
    std::uint32_t height;
};

CaptureFrame capture_screen_lightweight() {
    return {{}, 0, 0};
}
