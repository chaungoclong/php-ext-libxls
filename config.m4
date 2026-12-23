PHP_ARG_ENABLE([libxls],
  [whether to enable libxls shared library extension],
  [AS_HELP_STRING([--enable-libxls],
    [Enable libxls shared library extension (for PHP FFI)])],
  [yes])

if test "$PHP_LIBXLS" != "no"; then
  LIBXLS_CFLAGS="-DHAVE_ICONV=1 -DICONV_CONST= -DPACKAGE_VERSION=\\\"1.6.4\\\" -I@ext_srcdir@/libxls/include"

  AC_CHECK_HEADERS([xlocale.h])
  AC_CHECK_FUNCS([wcstombs_l])

  AC_CHECK_FUNC([iconv_open], [], [
    AC_CHECK_LIB([iconv], [iconv_open], [
      PHP_ADD_LIBRARY([iconv], [1], [LIBXLS_SHARED_LIBADD])
    ], [
      AC_CHECK_LIB([iconv], [libiconv_open], [
        PHP_ADD_LIBRARY([iconv], [1], [LIBXLS_SHARED_LIBADD])
      ])
    ])
  ])

  PHP_SUBST([LIBXLS_SHARED_LIBADD])

  PHP_NEW_EXTENSION([libxls],
    [php_libxls.c libxls/src/xlstool.c libxls/src/endian.c libxls/src/ole.c libxls/src/xls.c libxls/src/locale.c],
    [$ext_shared],
    [],
    [$LIBXLS_CFLAGS])
fi
