{
  fetchpatch,
  fetchFromGitHub,
  python3Packages,
}:

python3Packages.buildPythonPackage {
  name = "heyaml";
  src = fetchFromGitHub {
    owner = "Humbedooh";
    repo = "heyaml";
    rev = "9d44bdeb10767d277dc9a8e0d41fa7d3724e60c1";
    hash = "sha256-4Sc4XA8KiOriEFAgxsJSndBGqAh6qseDHYj2O1pi1DE=";
  };
  patches = [
    (fetchpatch {
      # https://github.com/Humbedooh/heyaml/pull/1
      name = "specify-poetry-output-script";
      url = "https://github.com/Humbedooh/heyaml/commit/485aec1096b476c162609c2fba9779bbaaca4a97.patch";
      hash = "sha256-tnFPGe+SHHxkKmtlwKztASfvaANyvzRDqRi4pWQbIRw=";
    })
  ];
  pyproject = true;
  build-system = [ python3Packages.poetry-core ];
  dependencies = with python3Packages; [
    python-gnupg
    requests
    ruamel-yaml
  ];
}
