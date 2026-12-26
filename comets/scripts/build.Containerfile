FROM git.pika-os.com/repo-tools/docker-images/pika-base:cockatiel AS base

# Bootstrap Nushell
COPY comets/scripts/base/bootstrap/nushell.sh /tmp/scripts/base/bootstrap/nushell.sh
RUN  bash /tmp/scripts/base/bootstrap/nushell.sh

COPY comets/scripts/common/live.nu /tmp/scripts/common/live.nu
COPY comets/scripts/common/package.nu /tmp/scripts/common/package.nu

COPY comets/scripts/base/files.nu /tmp/scripts/base/files.nu
RUN --mount=type=bind,from=ctx,source=/comets,target=/ctx/comets \
    nu /tmp/scripts/base/files.nu

COPY comets/scripts/base/repos.nu /tmp/scripts/base/repos.nu
RUN nu /tmp/scripts/base/repos.nu

COPY comets/scripts/base/bootstrap/bootc.nu /tmp/scripts/base/bootstrap/bootc.nu
RUN nu /tmp/scripts/base/bootstrap/bootc.nu

COPY comets/scripts/base/boot/kernel.nu /tmp/scripts/base/boot/kernel.nu
RUN nu /tmp/scripts/base/boot/kernel.nu

COPY comets/scripts/base/drivers/nvidia.nu /tmp/scripts/base/drivers/nvidia.nu
RUN nu /tmp/scripts/base/drivers/nvidia.nu

COPY comets/scripts/base/packages.nu /tmp/scripts/base/packages.nu
RUN nu /tmp/scripts/base/packages.nu

COPY comets/system_files/ /
COPY comets/scripts/base/services.nu /tmp/scripts/base/services.nu
RUN nu /tmp/scripts/base/services.nu

COPY comets/scripts/desktop/core.nu /tmp/scripts/desktop/core.nu
RUN nu /tmp/scripts/desktop/core.nu

FROM base AS klassy-build
COPY comets/scripts/desktop/klassy.nu /tmp/scripts/desktop/klassy.nu
RUN nu /tmp/scripts/desktop/klassy.nu

FROM base AS final
COPY --from=klassy-build /out/ /

COPY comets/scripts/desktop/fonts.nu /tmp/scripts/desktop/fonts.nu
RUN nu /tmp/scripts/desktop/fonts.nu

COPY comets/scripts/common/apps/cli.nu /tmp/scripts/common/apps/cli.nu
RUN nu /tmp/scripts/common/apps/cli.nu

COPY comets/scripts/common/apps/apps.nu /tmp/scripts/common/apps/apps.nu
RUN nu /tmp/scripts/common/apps/apps.nu

COPY comets/scripts/base/boot/initramfs.nu /tmp/scripts/base/boot/initramfs.nu
RUN nu /tmp/scripts/base/boot/initramfs.nu

COPY comets/scripts/final/rootfs.nu /tmp/scripts/final/rootfs.nu
RUN nu /tmp/scripts/final/rootfs.nu

COPY comets/scripts/final/clean.nu /tmp/scripts/final/clean.nu
RUN nu /tmp/scripts/final/clean.nu

COPY comets/scripts/final/userconv /tmp/scripts/final/userconv
RUN python3 /tmp/scripts/final/userconv
