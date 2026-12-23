#ifdef HAVE_CONFIG_H
#include "config.h"
#endif

#include "php.h"
#include "ext/standard/info.h"
#include "php_libxls.h"
#include "libxls/include/xls.h"

PHP_MINFO_FUNCTION(libxls)
{
    php_info_print_table_start();
    php_info_print_table_header(2, "libxls support", "enabled");
    php_info_print_table_row(2, "libxls version", xls_getVersion());
    php_info_print_table_row(2, "Binding mode", "PHP FFI (shared library in extension_dir)");
    php_info_print_table_end();
}

zend_module_entry libxls_module_entry = {
    STANDARD_MODULE_HEADER,
    "libxls",
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    PHP_MINFO(libxls),
    PHP_LIBXLS_VERSION,
    STANDARD_MODULE_PROPERTIES
};

#ifdef COMPILE_DL_LIBXLS
ZEND_GET_MODULE(libxls)
#endif
