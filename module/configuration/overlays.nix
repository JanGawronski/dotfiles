# Temporary fixes for packages broken in nixos-unstable, remove once fixed upstream
{
  nixpkgs.overlays = [
    (final: prev: {
      pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
        (pyfinal: pyprev: {
          # trezorctl dependency, pins flit_core<4 but nixpkgs has 4.x
          construct-classes = pyprev.construct-classes.overridePythonAttrs (old: {
            postPatch = (old.postPatch or "") + ''
              substituteInPlace pyproject.toml \
                --replace-fail 'flit_core>=3.4,<4' 'flit_core>=3.4'
            '';
          });

          # trezorctl dependency, pins pycryptodome<4 but nixpkgs has 4.x
          eth-keyfile = pyprev.eth-keyfile.overridePythonAttrs (old: {
            pythonRelaxDeps = (old.pythonRelaxDeps or [ ]) ++ [ "pycryptodome" ];
          });
        })
      ];

      # Python project is named "nitrokeyapp", which fails the pname metadata check
      nitrokey-app2 = prev.nitrokey-app2.overridePythonAttrs { dontCheckPythonMetadata = true; };
    })
  ];
}
