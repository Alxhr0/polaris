FROM git.pika-os.com/repo-tools/docker-images/pika-base:cockatiel AS base

# Bootstrap Nushell
COPY comets/scripts/bootstrap/00-nushell.sh /tmp/scripts/bootstrap/00-nushell.sh
RUN  bash /tmp/scripts/bootstrap/00-nushell.sh

COPY comets/scripts/assets/live.nu /tmp/scripts/assets/live.nu
COPY comets/scripts/assets/package.nu /tmp/scripts/assets/package.nu

COPY comets/scripts/base/00-files.nu /tmp/scripts/base/00-files.nu
RUN --mount=type=bind,from=ctx,source=/comets,target=/ctx/comets \
    nu /tmp/scripts/base/00-files.nu

COPY comets/scripts/base/00-repos.nu /tmp/scripts/base/00-repos.nu
RUN nu /tmp/scripts/base/00-repos.nu

COPY comets/scripts/bootstrap/00-bootc.nu /tmp/scripts/bootstrap/00-bootc.nu
RUN nu /tmp/scripts/bootstrap/00-bootc.nu


COPY comets/scripts/base/boot/00-kernel.nu /tmp/scripts/base/boot/00-kernel.nu
RUN nu /tmp/scripts/base/boot/00-kernel.nu

COPY comets/scripts/base/drivers/nvidia.nu /tmp/scripts/base/drivers/nvidia.nu
RUN nu /tmp/scripts/base/drivers/nvidia.nu

COPY comets/scripts/base/drivers/external.nu /tmp/scripts/base/drivers/external.nu
RUN nu /tmp/scripts/base/drivers/external.nu

COPY comets/scripts/base/10-packages.nu /tmp/scripts/base/10-packages.nu
RUN nu /tmp/scripts/base/10-packages.nu

COPY comets/system_files/ /
COPY comets/scripts/base/20-services.nu /tmp/scripts/base/20-services.nu
RUN nu /tmp/scripts/base/20-services.nu

COPY comets/scripts/desktop/00-core.nu /tmp/scripts/desktop/00-core.nu
RUN nu /tmp/scripts/desktop/00-core.nu

COPY comets/scripts/desktop/10-packages.nu /tmp/scripts/desktop/10-packages.nu
RUN nu /tmp/scripts/desktop/10-packages.nu

FROM base AS klassy-build
COPY comets/scripts/desktop/20-klassy.nu /tmp/scripts/desktop/20-klassy.nu
RUN nu /tmp/scripts/desktop/20-klassy.nu

FROM base AS final
COPY --from=klassy-build /out/ /

COPY comets/scripts/desktop/20-fonts.nu /tmp/scripts/desktop/20-fonts.nu
RUN nu /tmp/scripts/desktop/20-fonts.nu

COPY comets/scripts/base/boot/10-initramfs.nu /tmp/scripts/base/boot/10-initramfs.nu
RUN nu /tmp/scripts/base/boot/10-initramfs.nu

COPY comets/scripts/final/00-rootfs.nu /tmp/scripts/final/00-rootfs.nu
RUN nu /tmp/scripts/final/00-rootfs.nu

COPY comets/scripts/final/clean.nu /tmp/scripts/final/clean.nu
RUN nu /tmp/scripts/final/clean.nu

COPY comets/scripts/final/userconv /tmp/scripts/final/userconv
RUN python3 /tmp/scripts/final/userconv
