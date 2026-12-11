# JamesDSPManager audio app (cloned once)
if [ ! -d packages/apps/JamesDSPManager ]; then
    git clone -q -b 15-QPR2 https://github.com/mondrian-x/packages_apps_JamesDSPManager.git packages/apps/JamesDSPManager
fi

# libssl-v32 / libcrypto-v32 compat prebuilts (Halcyon patch, applied once)
if [ -d hardware/lineage/compat ]; then
    (
        cd hardware/lineage/compat || exit 0
        if ! git log -1 --format=%s | grep -q 'libcrypto.*libssl.*v32'; then
            git fetch -q https://github.com/halcyonproject/hardware_halcyon_compat.git || exit 0
            git cherry-pick 1cdc460268c0f967144da4b69eabbabbffec7195 >/dev/null 2>&1 || git cherry-pick --abort >/dev/null 2>&1
        fi
    )
fi
