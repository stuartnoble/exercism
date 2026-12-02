HighScores :: {}.{
	latest : List(U64) -> Try(U64, _)
	latest = |scores| {
        List.last(scores)
    }

	personal_best : List(U64) -> Try(U64, _)
	personal_best = |scores| {
        scores
            |> List.sort_reversed
            |> List.first
	}

	personal_top_three : List(U64) -> List(U64)
	personal_top_three = |scores| {
        scores
            |> List.sort_reversed
            |> List.sublist({start: 0, len: 3})
	}
}
