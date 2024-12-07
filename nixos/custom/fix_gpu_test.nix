{ pkgs, ... }:

{
  boot.kernelParams = [
    "amdgpu.gpu_recovery=1"
    "amdgpu.lockup_timeout=3000"
    "amdgpu.ppfeaturemask=0xffffffff"
  ];
  environment.systemPackages = with pkgs; [ linux-firmware ];
}
