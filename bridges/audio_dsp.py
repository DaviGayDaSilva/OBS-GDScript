"""LightOBS bridge em Python para DSP opcional (não obrigatório para rodar no Godot)."""

from dataclasses import dataclass


@dataclass
class DspFrame:
    samples: list[float]
    sample_rate: int


def noise_gate(frame: DspFrame, threshold: float = 0.02) -> DspFrame:
    cleaned = [s if abs(s) >= threshold else 0.0 for s in frame.samples]
    return DspFrame(samples=cleaned, sample_rate=frame.sample_rate)
