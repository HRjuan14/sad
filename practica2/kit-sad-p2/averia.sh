#!/usr/bin/env bash
# Defensa de la P2 de SAD (2/12): mete en tu laboratorio la avería de tu PDF.
# Se usa dentro de tu carpeta kit-sad-p2 (la que tiene lab.sh):   bash averia.sh <palabra de tu PDF>
cd "$(dirname "$0")"
[ -f lab.sh ] && [ -f fw/nftables.conf ] || { echo "✘ Copia averia.sh en tu carpeta kit-sad-p2 (la que tiene lab.sh) y ejecútalo allí."; exit 1; }
case "${1:-}" in
  corcho)    p='c2VkIC1pICcvaG9vayBmb3J3YXJkLywvZXN0YWJsaXNoZWQvey9lc3RhYmxpc2hlZC9hXAogICAgICAgIGlpZm5hbWUgImRteiIgb2lmbmFtZSAibGFuIiBkcm9wCn0nIGZ3L25mdGFibGVzLmNvbmYgJiYgLi9sYWIuc2ggYXBsaWNhcgo=' ;;
  cuba)      p='c2VkIC1pICcvaG9vayBmb3J3YXJkLywvZXN0YWJsaXNoZWQvey9lc3RhYmxpc2hlZC9hXAogICAgICAgIGlpZm5hbWUgImxhbiIgb2lmbmFtZSAiZG16IiBkcm9wCn0nIGZ3L25mdGFibGVzLmNvbmYgJiYgLi9sYWIuc2ggYXBsaWNhcgo=' ;;
  lagar)     p='c2VkIC1pICcvaG9vayBmb3J3YXJkLywvZXN0YWJsaXNoZWQvey9lc3RhYmxpc2hlZC9hXAogICAgICAgIGlpZm5hbWUgIndhbiIgb2lmbmFtZSAiZG16IiBkcm9wCn0nIGZ3L25mdGFibGVzLmNvbmYgJiYgLi9sYWIuc2ggYXBsaWNhcgo=' ;;
  sarmiento) p='c2VkIC1pICcvaG9vayBmb3J3YXJkLywvZXN0YWJsaXNoZWQvey9lc3RhYmxpc2hlZC9hXAogICAgICAgIGlpZm5hbWUgImxhbiIgb2lmbmFtZSAid2FuIiBkcm9wCn0nIGZ3L25mdGFibGVzLmNvbmYgJiYgLi9sYWIuc2ggYXBsaWNhcgo=' ;;
  *) echo "Uso: bash averia.sh <palabra>   (la palabra está en tu PDF)"; exit 1 ;;
esac
echo "$p" | base64 -d | bash >/dev/null 2>&1
echo "✔ Avería puesta. Ahora: ./lab.sh comprobar a  y  ./lab.sh comprobar b"
