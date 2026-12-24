
#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
INSTALL_DIR="${PREFIX:-$HOME/.local}/bin"

if [[ ! -f "$SCRIPT_DIR/bin/gift" ]]; then
    echo "Error: bin/gift not found."
    exit 1
fi

mkdir -p "$INSTALL_DIR"
install -m 755 "$SCRIPT_DIR/bin/gift" "$INSTALL_DIR/gift"

echo "🍊 gift installed successfully!"
echo "Location: $INSTALL_DIR/gift"

case ":$PATH:" in
    *":$INSTALL_DIR:"*)
        echo "You can run: gift cpu"
        ;;
    *)
        echo "Add this to your shell configuration:"
        echo "export PATH=\"$INSTALL_DIR:\$PATH\""
        ;;
esac