# Node.js/TypeScript development tools
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # LSP - TypeScript
    nodePackages.typescript-language-server

    # LSP - Frontend frameworks
    svelte-language-server
    nodePackages."@astrojs/language-server"
    tailwindcss-language-server
    vscode-langservers-extracted # HTML, CSS, JSON, ESLint

    # Testing
    playwright-driver
  ];

  # Set Playwright browsers path
  home.sessionVariables = {
    PLAYWRIGHT_BROWSERS_PATH = "${pkgs.playwright-driver.browsers}";
  };
}
