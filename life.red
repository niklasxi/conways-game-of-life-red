Red [Title: "Conway's Game of Life"]

width: 40
height: 20
density: 28

make-board: func [chance [integer!] /local result row x y roll] [
    result: copy []
    repeat y height [
        row: copy []
        repeat x width [
            roll: random 100
            append row (roll <= chance)
        ]
        append/only result row
    ]
    result
]

count-neighbors: func [cells [block!] x [integer!] y [integer!] /local total dx dy nx ny row] [
    total: 0
    for dy -1 1 1 [
        for dx -1 1 1 [
            nx: x + dx
            ny: y + dy
            if all [
                any [dx <> 0 dy <> 0]
                nx >= 1
                nx <= width
                ny >= 1
                ny <= height
            ] [
                row: pick cells ny
                if (pick row nx) [
                    total: total + 1
                ]
            ]
        ]
    ]
    total
]

next-generation: func [current [block!] /local result row x y alive? neighbors cell] [
    result: copy []
    repeat y height [
        row: copy []
        repeat x width [
            alive?: pick (pick current y) x
            neighbors: count-neighbors current x y
            either alive? [
                cell: any [neighbors = 2 neighbors = 3]
            ] [
                cell: neighbors = 3
            ]
            append row cell
        ]
        append/only result row
    ]
    result
]

show-board: func [cells [block!] /local border line row x y] [
    border: copy "+"
    repeat x width [append border "--"]
    append border "+"
    print border

    repeat y height [
        row: pick cells y
        line: copy "|"
        repeat x width [
            either (pick row x) [
                append line "[]"
            ] [
                append line "  "
            ]
        ]
        append line "|"
        print line
    ]

    print border
]

board: make-board density
generation: 0
running?: yes

print "Conway's Game of Life"
print "A living cell is shown as []. The board edges are treated as dead."

while [running?] [
    show-board board
    print rejoin ["Generation: " generation]
    print "Enter = advance, r = random board, q = quit"
    answer: ask "> "

    if answer = "q" [
        running?: no
    ]

    if answer = "r" [
        board: make-board density
        generation: 0
    ]

    if not any [answer = "q" answer = "r"] [
        board: next-generation board
        generation: generation + 1
    ]
]

print "Goodbye."
