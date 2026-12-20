#include <fmt/core.h>
#include <spdlog/spdlog.h>
#include<ftxui/component/component.hpp>
#include<ftxui/component/screen_interactive.hpp>

int main() {
  // spdlog::info("Application started");
  // fmt::print("Hello, World!\n");
  auto screen = ftxui::ScreenInteractive::Fullscreen();

  auto button = ftxui::Button("Quit hyperfile", screen.ExitLoopClosure());
  screen.Loop(button);

  return 0;
}
