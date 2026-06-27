#ifndef COMPAT_OPTIONAL_H
#define COMPAT_OPTIONAL_H

#if defined(__has_include)
#  if __has_include(<optional>) && (!defined(__GNUC__) || __GNUC__ >= 7)
#    include <optional>
#  else
#    include <experimental/optional>
namespace std {
using experimental::make_optional;
using experimental::nullopt;
using experimental::nullopt_t;
using experimental::optional;
}
#  endif
#else
#  include <experimental/optional>
namespace std {
using experimental::make_optional;
using experimental::nullopt;
using experimental::nullopt_t;
using experimental::optional;
}
#endif

#endif
