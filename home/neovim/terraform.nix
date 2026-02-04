# Terraform development tools
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # LSP
    terraform-ls

    # Linter
    tflint

    # Terraform itself (for formatting via terraform fmt)
    terraform
  ];
}
