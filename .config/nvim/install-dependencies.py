from dataclasses import dataclass
from enum import Enum
import logging
from pathlib import Path
from plistlib import InvalidFileException
import tomllib
import weakref


class PlatformId(Enum):
    """Classifier for selecting correct install method."""

    ARCH = "arch"
    CARGO = "cargo"
    FEDORA = "fedora"
    MACOS = "macos"
    NPM = "npm"
    PIPX = "pipx"
    RHEL = "rhel"
    RUSTUP = "rustup"


class FeatureType(Enum):
    """Classifier for filtering dependencies by features."""

    BUILD = "build"
    CORE = "core"
    FORMAT = "format"
    JAVASCRIPT = "javascript"
    LINT = "lint"
    LSP = "lsp"


@dataclass
class Platform:
    name: PlatformId
    command: str


@dataclass
class Repository:
    name: str
    used_by: PlatformId


@dataclass
class Target:
    platform: PlatformId
    package: str
    repository: weakref.ref[Repository] | None = None


@dataclass
class Dependency:
    name: str
    feature: FeatureType


@dataclass
class Configuration:
    platform: list[Platform] = []
    repositories: list[Repository] = []
    dependencies: list[Dependency] = []


def _read_platform_tables(


def _load_configuration(path: Path) -> Configuration:
    if not path.is_file():
        raise InvalidFileException

    with open(path.absolute(), "rb") as f:
        data = tomllib.load(f)

    has_required_tables = all(
        k in data.keys() for k in ["platform", "repositories", "dependency"]
    )
    if not has_required_tables:
        raise InvalidFileException(
            'File does not contain "platform", "repositories", or "dependency"'
        )

    configuration = Configuration()

    for table in data.keys():
        if table == "platform":
            pass
        elif table == "repositories":
            pass
        elif table == "dependency":
            pass
        else
            logging.warning(f"Warning! Found unknown table {table} in configuration!")

    return configuration


def _handle_install(dependency: Dependency) -> bool:
    raise NotImplementedError()


def main():
    # TODO: Like all of this.
    pass


if __name__ == "__name__":
    main()
