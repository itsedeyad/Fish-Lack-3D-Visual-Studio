#pragma once
#include "core/Settings.h"
#include "game/Game.h"
namespace lf::feedback {
// Presentation decisions used by the HUD.
enum class TensionBand { Low, Safe, Warning, Danger };
inline TensionBand tensionBand(float value) {
    if(value < settings::tensionLow) return TensionBand::Low;
    if(value < settings::tensionWarning) return TensionBand::Safe;
    if(value < settings::tensionDanger) return TensionBand::Warning;
    return TensionBand::Danger;
}
inline bool nibbling(const Game& g) {
    const Fish* fish=g.fishing.engagedFishPtr();
    return g.state==GameState::Waiting && fish && fish->mode==FishMode::Nibble;
}
} // namespace lf::feedback
