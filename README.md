# chaungoclong/php-ext-libxls

Native [`libxls`](https://github.com/libxls/libxls) (v1.6.4) packaged as a PHP extension for [PIE](https://github.com/php/pie) so PHP applications can call `libxls` via **PHP FFI** without separate system library setup.

## Installation via PIE

```bash
pie install chaungoclong/php-ext-libxls
```

Or from a local checkout:

```bash
pie repository:add path /path/to/php-ext-libxls
pie install chaungoclong/php-ext-libxls:@dev
```

## Verify

```bash
php -m | grep -i libxls
php -r 'echo ini_get("extension_dir") . DIRECTORY_SEPARATOR . "libxls." . PHP_SHLIB_SUFFIX, PHP_EOL;'
php --ri libxls
```

## Standalone Build (without PHP headers)

For quick local FFI testing without `phpize`/`pie`:

```bash
make -f Makefile.standalone
# Produces build/libxls.so
```

## Requirements

- PHP `^8.3`
- `ext-ffi`
- C compiler + `autoconf` / `phpize` (when building from source via PIE)
