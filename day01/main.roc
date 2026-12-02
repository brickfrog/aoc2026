# Day 1 — Dusty Shed

app [main!] {
    cli: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst",
}

import cli.File
import cli.Stdout

read_ids! = || {
    reader = match File.open_reader!("day01/input.csv") {
        Err(PathErr(NotFound, _)) => File.open_reader!("input.csv")
        result => result
    }?
    var $ids = []

    for! row in reader.lines() {
        line = row?
        id = U64.from_str(line.trim())?
        $ids = $ids.append(id)
    }

    Ok($ids)
}

count_id = |ids, target| ids.keep_if(|id| id == target).len()

main! = |_args| {
    ids = read_ids!()?
    distinct_ids = Set.from_list(ids).to_list()
    tallies = distinct_ids.map(|target| { id: target, count: count_id(ids, target) })

    ranked = tallies.sort_by_reversed(|tally| tally.count)
    most_common = ranked.take_first(3)
    least_common = ranked.take_last(3)

    part1 = most_common.fold(1, |product, tally| product * tally.id)
    part2 = least_common.fold(1, |product, tally| product * tally.id)

    Stdout.line!("Part 1: ${part1.to_str()}")?
    Stdout.line!("Part 2: ${part2.to_str()}")?
    Ok({})
}
