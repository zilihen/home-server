# Immich Notes
- Currently running normal hardware acceleration. If you machine learning hardware acceleration as well go to
[Immich Github](https://github.com/immich-app/immich/tree/main/docker) and download it from there.
  - Do note that machine learning hardware acceleration can take up a lot of spaces depending on which driver you use.
  - Then open the `compose.yaml` file and find the comment for ML hardware acceleration and follow the instruction on there.
  - Make sure you enabled correct driver for your system. AMD, Intel, and Nvidia all use different drivers.
- Some Drivers Options: 
  - AMD: vaapi (hardware accel), rocm (ML hardware accel)
  - Intel: quicksync (hardware accel), openvino (ML hardware accel)
  - Nvidia: nvenc (hardware accel), cuda (ML hardware accel)
I do not recognize the other one. 


