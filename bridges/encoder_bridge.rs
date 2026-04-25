//! Bridge Rust para encoder leve (esqueleto).

#[derive(Clone, Debug)]
pub struct EncodeConfig {
    pub bitrate_kbps: u32,
    pub keyint: u32,
}

pub fn encode_frame(_rgba: &[u8], _width: u32, _height: u32, _cfg: &EncodeConfig) -> Vec<u8> {
    // Stub: substituir por backend real (x264, SVT-AV1, etc.)
    Vec::new()
}
