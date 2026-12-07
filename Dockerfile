# Compiled on Ubuntu 24.04: the oldest suite whose libadwaita (1.5) can run
# it. trixie, forky, sid and every newer Ubuntu take the same binary.
FROM ubuntu:24.04 AS build

ARG DEBIAN_FRONTEND=noninteractive
RUN apt-get update \
    && apt-get install -y --no-install-recommends build-essential meson ninja-build pkg-config gettext \
       libglib2.0-dev-bin libgtk-4-bin libgtk-4-dev libadwaita-1-dev libinput-dev libevdev-dev libudev-dev \
       libjson-glib-dev libxkbcommon-dev libxkbregistry-dev libx11-dev \
    && rm -rf /var/lib/apt/lists/*

ARG SHOWMETHEKEY_SRC
COPY ${SHOWMETHEKEY_SRC} /src
WORKDIR /src
# DESTDIR makes meson skip its schema/icon-cache steps: dpkg triggers do that
RUN meson setup --prefix=/usr --buildtype=release -Dpkexec_path=/usr/bin/pkexec build . \
    && meson compile -C build \
    && DESTDIR=/install meson install -C build --strip \
    && rm -rf /install/usr/share/licenses \
    && test -x /install/usr/bin/showmethekey-gtk && test -x /install/usr/bin/showmethekey-cli \
    && test -f /install/usr/share/applications/one.alynx.showmethekey.desktop

FROM ubuntu:24.04

ARG showmethekey_VERSION
ARG BUILD_VERSION
ARG FULL_VERSION
ARG ARCH
ARG SHOWMETHEKEY_DEPENDS

COPY --from=build /install /output
RUN mkdir -p /output/DEBIAN /output/usr/share/doc/showmethekey

COPY output/DEBIAN/control /output/DEBIAN/
COPY output/DEBIAN/postinst /output/DEBIAN/
COPY output/copyright /output/usr/share/doc/showmethekey/
COPY output/changelog.Debian /output/usr/share/doc/showmethekey/
COPY output/README.md /output/usr/share/doc/showmethekey/

RUN sed -i "s/FULL_VERSION/$FULL_VERSION/" /output/usr/share/doc/showmethekey/changelog.Debian
RUN sed -i "s/showmethekey_VERSION/$showmethekey_VERSION/" /output/DEBIAN/control
RUN sed -i "s/BUILD_VERSION/$BUILD_VERSION/" /output/DEBIAN/control
RUN sed -i "s/SUPPORTED_ARCHITECTURES/$ARCH/" /output/DEBIAN/control
RUN sed -i "s/SHOWMETHEKEY_DEPENDS/$SHOWMETHEKEY_DEPENDS/" /output/DEBIAN/control

# Normalise modes: COPY keeps the build host's (a 002 umask makes files group-writable)
RUN chmod -R u=rwX,go=rX /output \
    && chmod 755 /output/usr/bin/showmethekey-cli /output/usr/bin/showmethekey-gtk /output/DEBIAN/postinst

RUN dpkg-deb -Zxz --build /output /showmethekey_${FULL_VERSION}.deb
