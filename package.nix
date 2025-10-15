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
      name = "specify-poetry-output-script.patch";
      url = "https://github.com/Humbedooh/heyaml/commit/485aec1096b476c162609c2fba9779bbaaca4a97.patch";
      hash = "sha256-tnFPGe+SHHxkKmtlwKztASfvaANyvzRDqRi4pWQbIRw=";
    })
    (fetchpatch {
      # https://github.com/Humbedooh/heyaml/pull/2
      name = "fix-create.patch";
      url = "https://github.com/Humbedooh/heyaml/commit/65d464e420c59a25c8458793e18b80e1470093d7.patch";
      hash = "sha256-imkKzMhnRK2TeOfiqrejm8fSVsPnXITvNzCX6QdyCqA=";
    })
    (fetchpatch {
      # https://github.com/Humbedooh/heyaml/pull/3
      name = "preserve-trace.patch";
      url = "https://github.com/Humbedooh/heyaml/commit/2452d4178ad54852ccb82a2de7829911a286b853.patch";
      hash = "sha256-/A0dUPgaoG1i12jt8SqXEl6rXOrayAGyQ35mNamwP+4=";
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
