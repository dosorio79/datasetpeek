from importlib.metadata import PackageNotFoundError, version
from importlib.util import find_spec

import meteorjson
import pytest
from robyn.jsonify import jsonify


def test_robyn_uses_patched_json_backend():
    with pytest.raises(PackageNotFoundError):
        version("orjson")

    assert find_spec("orjson").origin == meteorjson.__file__
    assert meteorjson.loads(jsonify({"status": "ok"})) == {"status": "ok"}
