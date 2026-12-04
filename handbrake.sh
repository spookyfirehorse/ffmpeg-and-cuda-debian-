git clone https://github.com/HandBrake/HandBrake.git && cd HandBrake && ./configure --enable-gtk --enable-fdk-aac --enable-nvenc --enable-nvdec    --launch-jobs=$(nproc) --launch && sudo make --directory=build install

apt source handbrake
rm -rf build
quilt push -a
export PKG_CONFIG_PATH="/usr/local/lib/pkgconfig:$PKG_CONFIG_PATH"
./configure --enable-gtk --enable-nvenc --enable-nvdec --launch-jobs=$(nproc) --launch && sudo make --directory=build install


