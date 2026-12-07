# REQ-196: the image lib/sandbox-runner.ts runs Python verification programs
# in. Built by the workflows WITH network (pip), then every program runs in it
# with --network none, read-only, as nobody. Standard library + SymPy only,
# pinned, so a program cannot pull anything at run time.
FROM python:3.13-slim@sha256:168d3a5d10f2152f8e8d77b6843ac82c22a846cfefeef7afdf9aa630404e82a7
RUN pip install --no-cache-dir --disable-pip-version-check sympy==1.14.0 mpmath==1.3.0 \
 && python3 -c "import sympy; print(sympy.__version__)"
USER 65534:65534
WORKDIR /scratch
