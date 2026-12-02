LineUp :: {}.{
    format : Str, U64 -> Str
    format = |name, rank| {
        "${name}, you are the ${to_ordinal(rank)} customer we serve today. Thank you!"
    }

    to_ordinal : U64 -> Str
    to_ordinal = |number| {
        suffix = match number % 100 {
            11 | 12 | 13 => "th"
            other => match other % 10 {
                1 => "st"
                2 => "nd"
                3 => "rd"
                _ => "th"
            }
        }

        "${U64.to_str(number)}${suffix}"
    }
}