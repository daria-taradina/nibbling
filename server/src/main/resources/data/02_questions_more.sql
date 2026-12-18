-- More questions: 113 new (45 easy, 46 medium, 22 hard).
-- Together with 01_questions_starter.sql that's 50 easy, 50 medium and 25 hard,
-- enough for 25 days of 2 easy + 2 medium + 1 hard with no repeats.
-- (After that the planner reuses the least recently used questions.)
--
-- Same format as 01_questions_starter.sql: upserts keyed by slug, loaded on
-- startup by DataSeeder. Every CODE_OUTPUT answer was checked by running the
-- code (Python 3, Node, Java), and every FIND_BUG bug was reproduced.

-- ===================== EASY (difficulty 1) =====================

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$array-index-access$q$, $q$Arrays$q$, 1, $q$MCQ$q$, $q$What is the time complexity of reading `arr[i]` from an array?$q$, NULL, $q$Array elements sit next to each other in memory, so the address of element i is computed directly: O(1).$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$O(i)$q$, FALSE),
        ($q$b$q$, 2, $q$O(1)$q$, TRUE),
        ($q$c$q$, 3, $q$O(n)$q$, FALSE),
        ($q$d$q$, 4, $q$O(log n)$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$ll-insert-head$q$, $q$Linked lists$q$, 1, $q$MCQ$q$, $q$What is the time complexity of inserting a new node at the head of a singly linked list?$q$, NULL, $q$Point the new node at the old head and update the head pointer. No traversal is needed, so it's O(1).$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$O(n)$q$, FALSE),
        ($q$b$q$, 2, $q$O(n log n)$q$, FALSE),
        ($q$c$q$, 3, $q$O(1)$q$, TRUE),
        ($q$d$q$, 4, $q$O(log n)$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$queue-fifo$q$, $q$Stacks & queues$q$, 1, $q$MCQ$q$, $q$Which data structure follows first-in, first-out (FIFO) order?$q$, NULL, $q$A queue serves items in the order they arrived, like a line at a coffee shop. A stack is last-in, first-out.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$Queue$q$, TRUE),
        ($q$b$q$, 2, $q$Binary search tree$q$, FALSE),
        ($q$c$q$, 3, $q$Stack$q$, FALSE),
        ($q$d$q$, 4, $q$Hash set$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$py-floor-division$q$, $q$Python basics$q$, 1, $q$CODE_OUTPUT$q$, $q$What does this print?$q$, $q$print(7 // 2)$q$, $q$`//` is floor division: it divides and rounds down to an integer. 7 / 2 is 3.5, so 7 // 2 is 3.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$3$q$, TRUE),
        ($q$b$q$, 2, $q$3.0$q$, FALSE),
        ($q$c$q$, 3, $q$3.5$q$, FALSE),
        ($q$d$q$, 4, $q$4$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$py-negative-index$q$, $q$Python basics$q$, 1, $q$CODE_OUTPUT$q$, $q$What does this print?$q$, $q$print([10, 20, 30][-1])$q$, $q$Negative indexes count from the end: `-1` is the last element, 30.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$10$q$, FALSE),
        ($q$b$q$, 2, $q$30$q$, TRUE),
        ($q$c$q$, 3, $q$20$q$, FALSE),
        ($q$d$q$, 4, $q$It raises an error$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$py-string-upper$q$, $q$Python basics$q$, 1, $q$CODE_OUTPUT$q$, $q$What does this print?$q$, $q$print("nib".upper())$q$, $q$`upper()` returns a new string with every letter in upper case: `NIB`.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$Nib$q$, FALSE),
        ($q$b$q$, 2, $q$NIB$q$, TRUE),
        ($q$c$q$, 3, $q$nib$q$, FALSE),
        ($q$d$q$, 4, $q$It raises an error$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$py-append-nested-list$q$, $q$Python basics$q$, 1, $q$CODE_OUTPUT$q$, $q$What does this print?$q$, $q$a = [1, 2]
a.append([3, 4])
print(len(a))$q$, $q$`append` adds its argument as ONE element, so the list becomes `[1, 2, [3, 4]]` with length 3. `extend` would have added 3 and 4 separately.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$3$q$, TRUE),
        ($q$b$q$, 2, $q$2$q$, FALSE),
        ($q$c$q$, 3, $q$4$q$, FALSE),
        ($q$d$q$, 4, $q$It raises an error$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$py-bool-sum$q$, $q$Python basics$q$, 1, $q$CODE_OUTPUT$q$, $q$What does this print?$q$, $q$print(True + True)$q$, $q$`bool` is a subclass of `int` in Python: True is 1 and False is 0, so True + True is 2.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$2$q$, TRUE),
        ($q$b$q$, 2, $q$1$q$, FALSE),
        ($q$c$q$, 3, $q$True$q$, FALSE),
        ($q$d$q$, 4, $q$It raises an error$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$js-typeof-null$q$, $q$JavaScript basics$q$, 1, $q$CODE_OUTPUT$q$, $q$What does this JavaScript print?$q$, $q$console.log(typeof null);$q$, $q$A long-standing JavaScript quirk: `typeof null` is `"object"`, even though null isn't an object. Check for null with `x === null`.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$number$q$, FALSE),
        ($q$b$q$, 2, $q$null$q$, FALSE),
        ($q$c$q$, 3, $q$undefined$q$, FALSE),
        ($q$d$q$, 4, $q$object$q$, TRUE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$js-strict-equality$q$, $q$JavaScript basics$q$, 1, $q$CODE_OUTPUT$q$, $q$What does this JavaScript print?$q$, $q$console.log(1 === "1");$q$, $q$`===` compares type and value without converting. A number and a string are different types, so it's `false`.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$undefined$q$, FALSE),
        ($q$b$q$, 2, $q$true$q$, FALSE),
        ($q$c$q$, 3, $q$false$q$, TRUE),
        ($q$d$q$, 4, $q$It throws an error$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$js-string-plus-number$q$, $q$JavaScript basics$q$, 1, $q$CODE_OUTPUT$q$, $q$What does this JavaScript print?$q$, $q$console.log("5" + 3);$q$, $q$If either side of `+` is a string, JavaScript converts the other side to a string and joins them: `"53"`.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$8$q$, FALSE),
        ($q$b$q$, 2, $q$NaN$q$, FALSE),
        ($q$c$q$, 3, $q$53$q$, TRUE),
        ($q$d$q$, 4, $q$It throws an error$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$java-int-division$q$, $q$Java basics$q$, 1, $q$CODE_OUTPUT$q$, $q$What does this Java print?$q$, $q$System.out.println(7 / 2);$q$, $q$Both operands are `int`, so Java does integer division and drops the fraction: 3. Write `7 / 2.0` to get 3.5.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$3$q$, TRUE),
        ($q$b$q$, 2, $q$3.0$q$, FALSE),
        ($q$c$q$, 3, $q$3.5$q$, FALSE),
        ($q$d$q$, 4, $q$4$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$bigo-nested-loops$q$, $q$Big-O$q$, 1, $q$MCQ$q$, $q$What is the time complexity of this code?$q$, $q$for i in range(n):
    for j in range(n):
        total += i * j$q$, $q$The inner loop runs n times for each of the n outer iterations: n * n = O(n^2).$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$O(n^2)$q$, TRUE),
        ($q$b$q$, 2, $q$O(2n)$q$, FALSE),
        ($q$c$q$, 3, $q$O(n)$q$, FALSE),
        ($q$d$q$, 4, $q$O(n log n)$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$bigo-drop-constants$q$, $q$Big-O$q$, 1, $q$MCQ$q$, $q$An algorithm does exactly `2n + 5` steps. What is its Big-O complexity?$q$, NULL, $q$Big-O drops constant factors and lower-order terms because they don't change how the cost grows: 2n + 5 is O(n).$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$O(1)$q$, FALSE),
        ($q$b$q$, 2, $q$O(2n + 5)$q$, FALSE),
        ($q$c$q$, 3, $q$O(n)$q$, TRUE),
        ($q$d$q$, 4, $q$O(2n)$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$hashset-seen-before$q$, $q$Hash tables$q$, 1, $q$MCQ$q$, $q$You're scanning a list and need to check "have I seen this value before?" for each item. Which structure gives O(1) average checks?$q$, NULL, $q$A hash set answers membership questions in O(1) on average. Scanning a list or sorted array would be O(n) or O(log n) per check.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$Unsorted list$q$, FALSE),
        ($q$b$q$, 2, $q$Linked list$q$, FALSE),
        ($q$c$q$, 3, $q$Stack$q$, FALSE),
        ($q$d$q$, 4, $q$Hash set$q$, TRUE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$stack-balanced-parens$q$, $q$Stacks & queues$q$, 1, $q$MCQ$q$, $q$Which data structure is the usual tool for checking whether brackets like `([]{})` are balanced?$q$, NULL, $q$Push each opening bracket; on a closing bracket, pop and check it matches. The most recent unmatched opener is always on top, which is exactly what a stack gives you.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$Queue$q$, FALSE),
        ($q$b$q$, 2, $q$Min-heap$q$, FALSE),
        ($q$c$q$, 3, $q$Hash map$q$, FALSE),
        ($q$d$q$, 4, $q$Stack$q$, TRUE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$recursion-no-base-case$q$, $q$Recursion$q$, 1, $q$MCQ$q$, $q$What usually happens when a recursive function has no base case?$q$, NULL, $q$Without a base case the function keeps calling itself until the call stack runs out of space (a stack overflow, or `RecursionError` in Python).$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$It runs once and stops$q$, FALSE),
        ($q$b$q$, 2, $q$It returns 0$q$, FALSE),
        ($q$c$q$, 3, $q$The compiler adds a base case automatically$q$, FALSE),
        ($q$d$q$, 4, $q$It overflows the call stack and crashes$q$, TRUE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$py-factorial-recursion$q$, $q$Recursion$q$, 1, $q$CODE_OUTPUT$q$, $q$What does this print?$q$, $q$def fact(n):
    return 1 if n <= 1 else n * fact(n - 1)

print(fact(5))$q$, $q$fact(5) = 5 * 4 * 3 * 2 * 1 = 120.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$15$q$, FALSE),
        ($q$b$q$, 2, $q$24$q$, FALSE),
        ($q$c$q$, 3, $q$120$q$, TRUE),
        ($q$d$q$, 4, $q$720$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$sort-stable-meaning$q$, $q$Sorting$q$, 1, $q$MCQ$q$, $q$What does it mean for a sorting algorithm to be *stable*?$q$, NULL, $q$A stable sort keeps items with equal keys in their original order. That matters when you sort by one field after another (e.g. by name, then by grade).$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$It always runs in O(n log n)$q$, FALSE),
        ($q$b$q$, 2, $q$It never crashes on empty input$q$, FALSE),
        ($q$c$q$, 3, $q$It uses no extra memory$q$, FALSE),
        ($q$d$q$, 4, $q$Equal elements keep their original relative order$q$, TRUE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$bst-balanced-search$q$, $q$Trees$q$, 1, $q$MCQ$q$, $q$What is the time complexity of searching a *balanced* binary search tree with n nodes?$q$, NULL, $q$Each comparison discards one subtree, and a balanced tree is about log n levels deep, so search is O(log n).$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$O(1)$q$, FALSE),
        ($q$b$q$, 2, $q$O(n)$q$, FALSE),
        ($q$c$q$, 3, $q$O(log n)$q$, TRUE),
        ($q$d$q$, 4, $q$O(n log n)$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$tree-leaf-definition$q$, $q$Trees$q$, 1, $q$MCQ$q$, $q$In a tree, what is a *leaf*?$q$, NULL, $q$A leaf is a node with no children. The root is the top node, and every other node has exactly one parent.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$A node with exactly one child$q$, FALSE),
        ($q$b$q$, 2, $q$The top node of the tree$q$, FALSE),
        ($q$c$q$, 3, $q$Any node at depth 1$q$, FALSE),
        ($q$d$q$, 4, $q$A node with no children$q$, TRUE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$bfs-uses-queue$q$, $q$Graphs$q$, 1, $q$MCQ$q$, $q$Breadth-first search (BFS) usually keeps the nodes it still has to visit in which structure?$q$, NULL, $q$BFS explores level by level: nodes discovered first are visited first, which is FIFO order, so it uses a queue.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$Stack$q$, FALSE),
        ($q$b$q$, 2, $q$Queue$q$, TRUE),
        ($q$c$q$, 3, $q$Priority queue$q$, FALSE),
        ($q$d$q$, 4, $q$Sorted array$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$dfs-iterative-stack$q$, $q$Graphs$q$, 1, $q$MCQ$q$, $q$To write depth-first search (DFS) without recursion, which structure replaces the call stack?$q$, NULL, $q$DFS goes as deep as possible before backtracking, which is LIFO order. An explicit stack does the job the call stack did in the recursive version.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$Min-heap$q$, FALSE),
        ($q$b$q$, 2, $q$Queue$q$, FALSE),
        ($q$c$q$, 3, $q$Hash set$q$, FALSE),
        ($q$d$q$, 4, $q$Stack$q$, TRUE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$sql-where-clause$q$, $q$SQL$q$, 1, $q$MCQ$q$, $q$Which SQL clause filters individual rows *before* any grouping happens?$q$, NULL, $q$`WHERE` filters rows first. `GROUP BY` then groups what's left, and `HAVING` filters the groups.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$ORDER BY$q$, FALSE),
        ($q$b$q$, 2, $q$LIMIT$q$, FALSE),
        ($q$c$q$, 3, $q$WHERE$q$, TRUE),
        ($q$d$q$, 4, $q$HAVING$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$sql-count-star$q$, $q$SQL$q$, 1, $q$MCQ$q$, $q$What does `SELECT COUNT(*) FROM users;` return?$q$, NULL, $q$`COUNT(*)` counts rows, including rows that contain NULLs. `COUNT(column)` is the one that skips NULLs.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$The number of rows in users$q$, TRUE),
        ($q$b$q$, 2, $q$The number of columns in users$q$, FALSE),
        ($q$c$q$, 3, $q$The number of non-NULL rows in the first column$q$, FALSE),
        ($q$d$q$, 4, $q$The largest id in users$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$py-dict-get-default$q$, $q$Python basics$q$, 1, $q$CODE_OUTPUT$q$, $q$What does this print?$q$, $q$d = {"a": 1}
print(d.get("b", 0))$q$, $q$`dict.get(key, default)` returns the default when the key is missing instead of raising `KeyError`. `d["b"]` would have raised.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$1$q$, FALSE),
        ($q$b$q$, 2, $q$0$q$, TRUE),
        ($q$c$q$, 3, $q$None$q$, FALSE),
        ($q$d$q$, 4, $q$It raises a KeyError$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$py-set-dedupe$q$, $q$Python basics$q$, 1, $q$CODE_OUTPUT$q$, $q$What does this print?$q$, $q$print(len(set([1, 1, 2, 3, 3])))$q$, $q$A set keeps only unique values: {1, 2, 3}, so the length is 3.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$2$q$, FALSE),
        ($q$b$q$, 2, $q$3$q$, TRUE),
        ($q$c$q$, 3, $q$4$q$, FALSE),
        ($q$d$q$, 4, $q$5$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$py-sum-range$q$, $q$Python basics$q$, 1, $q$CODE_OUTPUT$q$, $q$What does this print?$q$, $q$print(sum(range(5)))$q$, $q$`range(5)` is 0, 1, 2, 3, 4 (it stops before 5). Their sum is 10.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$4$q$, FALSE),
        ($q$b$q$, 2, $q$5$q$, FALSE),
        ($q$c$q$, 3, $q$10$q$, TRUE),
        ($q$d$q$, 4, $q$15$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$py-string-reverse-slice$q$, $q$Strings$q$, 1, $q$CODE_OUTPUT$q$, $q$What does this print?$q$, $q$print("abc"[::-1])$q$, $q$A slice with step -1 walks the string backwards, so `[::-1]` reverses it: `cba`.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$abc$q$, FALSE),
        ($q$b$q$, 2, $q$c$q$, FALSE),
        ($q$c$q$, 3, $q$cba$q$, TRUE),
        ($q$d$q$, 4, $q$It raises an error$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$py-in-dict-checks-keys$q$, $q$Python basics$q$, 1, $q$CODE_OUTPUT$q$, $q$What does this print?$q$, $q$d = {"x": 10}
print(10 in d)$q$, $q$`in` on a dictionary checks its keys, not its values. 10 is a value here, so the answer is `False`. Use `10 in d.values()` to check values.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$10$q$, FALSE),
        ($q$b$q$, 2, $q$True$q$, FALSE),
        ($q$c$q$, 3, $q$False$q$, TRUE),
        ($q$d$q$, 4, $q$It raises an error$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$bit-and-one-even$q$, $q$Bit manipulation$q$, 1, $q$MCQ$q$, $q$For a non-negative integer n, what does `(n & 1) == 0` tell you?$q$, NULL, $q$The lowest bit of a binary number is 1 for odd numbers and 0 for even ones. `n & 1` keeps only that bit.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$n is zero$q$, FALSE),
        ($q$b$q$, 2, $q$n is even$q$, TRUE),
        ($q$c$q$, 3, $q$n is a power of two$q$, FALSE),
        ($q$d$q$, 4, $q$n is odd$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$two-pointers-sorted-pair-sum$q$, $q$Two pointers$q$, 1, $q$MCQ$q$, $q$The array is sorted. To find two numbers that add up to a target in O(n) time and O(1) extra space, what's the usual approach?$q$, NULL, $q$Start one pointer at each end. If the sum is too small, move the left pointer right; if too big, move the right pointer left. Each step discards one element.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$Check every pair with two nested loops$q$, FALSE),
        ($q$b$q$, 2, $q$Push everything onto a stack$q$, FALSE),
        ($q$c$q$, 3, $q$Sort the array again, then binary search each number$q$, FALSE),
        ($q$d$q$, 4, $q$One pointer at each end, moving inward$q$, TRUE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$py-string-immutable$q$, $q$Strings$q$, 1, $q$CODE_OUTPUT$q$, $q$What happens when this runs?$q$, $q$s = "cat"
s[0] = "b"
print(s)$q$, $q$Python strings are immutable, so assigning to `s[0]` raises `TypeError`. Build a new string instead: `s = "b" + s[1:]`.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$It prints b$q$, FALSE),
        ($q$b$q$, 2, $q$It prints cat$q$, FALSE),
        ($q$c$q$, 3, $q$It prints bat$q$, FALSE),
        ($q$d$q$, 4, $q$It raises a TypeError$q$, TRUE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$heap-peek-min$q$, $q$Heaps$q$, 1, $q$MCQ$q$, $q$What is the time complexity of reading (not removing) the smallest element in a min-heap?$q$, NULL, $q$The minimum is always at the root, index 0 of the array, so peeking is O(1). Removing it is O(log n) because the heap has to be fixed up.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$O(1)$q$, TRUE),
        ($q$b$q$, 2, $q$O(log n)$q$, FALSE),
        ($q$c$q$, 3, $q$O(n log n)$q$, FALSE),
        ($q$d$q$, 4, $q$O(n)$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$ll-access-kth$q$, $q$Linked lists$q$, 1, $q$MCQ$q$, $q$What is the time complexity of getting the k-th element of a singly linked list?$q$, NULL, $q$There's no index arithmetic in a linked list: you follow `next` pointers from the head k times. That's O(k), which is O(n) in the worst case.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$O(k^2)$q$, FALSE),
        ($q$b$q$, 2, $q$O(log k)$q$, FALSE),
        ($q$c$q$, 3, $q$O(1)$q$, FALSE),
        ($q$d$q$, 4, $q$O(k)$q$, TRUE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$js-array-push-length$q$, $q$JavaScript basics$q$, 1, $q$CODE_OUTPUT$q$, $q$What does this JavaScript print?$q$, $q$const a = [1, 2, 3];
a.push(4);
console.log(a.length);$q$, $q$`const` stops you reassigning `a`, but the array itself can still change. After `push(4)` it has 4 elements.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$4$q$, TRUE),
        ($q$b$q$, 2, $q$3$q$, FALSE),
        ($q$c$q$, 3, $q$undefined$q$, FALSE),
        ($q$d$q$, 4, $q$It throws an error because a is const$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$java-string-equals$q$, $q$Java basics$q$, 1, $q$MCQ$q$, $q$In Java, which expression correctly checks whether two `String` variables `a` and `b` contain the same text?$q$, NULL, $q$`==` compares references (is it the same object?), which can be false for equal text. `a.equals(b)` compares the characters.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$a == b$q$, FALSE),
        ($q$b$q$, 2, $q$a = b$q$, FALSE),
        ($q$c$q$, 3, $q$a.compare(b)$q$, FALSE),
        ($q$d$q$, 4, $q$a.equals(b)$q$, TRUE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$py-list-repeat$q$, $q$Python basics$q$, 1, $q$CODE_OUTPUT$q$, $q$What does this print?$q$, $q$print([0] * 3)$q$, $q$Multiplying a list by n repeats its contents n times: `[0, 0, 0]`.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$0$q$, FALSE),
        ($q$b$q$, 2, $q$[0, 0, 0]$q$, TRUE),
        ($q$c$q$, 3, $q$[0]$q$, FALSE),
        ($q$d$q$, 4, $q$[3]$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$bug-loop-skips-first$q$, $q$Loops$q$, 1, $q$FIND_BUG$q$, $q$This should return the sum of all the numbers. What's the bug?$q$, $q$def total(nums):
    s = 0
    for i in range(1, len(nums)):
        s += nums[i]
    return s$q$, $q$`range(1, len(nums))` starts at index 1, so `nums[0]` is never added. `total([1, 2, 3])` returns 5. Use `range(len(nums))` or just `for n in nums`.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$It should return nums[i] instead of s$q$, FALSE),
        ($q$b$q$, 2, $q$s should start at 1$q$, FALSE),
        ($q$c$q$, 3, $q$The loop skips the first element$q$, TRUE),
        ($q$d$q$, 4, $q$The range should end at len(nums) + 1$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$bug-missing-return-false$q$, $q$Python basics$q$, 1, $q$FIND_BUG$q$, $q$This should return `True` or `False`. What's wrong with it?$q$, $q$def is_even(n):
    if n % 2 == 0:
        return True$q$, $q$For odd numbers no `return` runs, so the function returns `None`, not `False`. Add `return False` at the end (or just `return n % 2 == 0`).$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$It crashes on negative numbers$q$, FALSE),
        ($q$b$q$, 2, $q$It returns True for odd numbers$q$, FALSE),
        ($q$c$q$, 3, $q$It returns None for odd numbers$q$, TRUE),
        ($q$d$q$, 4, $q$% should be //$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$dp-memoization-meaning$q$, $q$Dynamic programming$q$, 1, $q$MCQ$q$, $q$What is *memoization*?$q$, NULL, $q$Memoization stores the result of each call (usually in a dictionary) so repeated calls with the same arguments return instantly. It turns naive recursive Fibonacci from exponential to O(n).$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$Converting recursion into a loop automatically$q$, FALSE),
        ($q$b$q$, 2, $q$Freeing memory as soon as a function returns$q$, FALSE),
        ($q$c$q$, 3, $q$Writing notes in code comments$q$, FALSE),
        ($q$d$q$, 4, $q$Caching function results so repeated calls aren't recomputed$q$, TRUE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$bigo-constant-space$q$, $q$Big-O$q$, 1, $q$MCQ$q$, $q$An algorithm uses the same handful of variables no matter how big the input is. What is its extra space complexity?$q$, NULL, $q$A fixed number of variables doesn't grow with n, so the extra space is O(1). (The input itself isn't counted as extra space.)$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$O(1)$q$, TRUE),
        ($q$b$q$, 2, $q$O(n)$q$, FALSE),
        ($q$c$q$, 3, $q$O(log n)$q$, FALSE),
        ($q$d$q$, 4, $q$O(n^2)$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$py-len-with-space$q$, $q$Strings$q$, 1, $q$CODE_OUTPUT$q$, $q$What does this print?$q$, $q$print(len("hello world"))$q$, $q$Spaces are characters too: 5 + 1 + 5 = 11.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$2$q$, FALSE),
        ($q$b$q$, 2, $q$10$q$, FALSE),
        ($q$c$q$, 3, $q$11$q$, TRUE),
        ($q$d$q$, 4, $q$12$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$js-let-block-scope$q$, $q$JavaScript basics$q$, 1, $q$CODE_OUTPUT$q$, $q$What does this JavaScript print?$q$, $q$let x = 1;
{
  let x = 2;
}
console.log(x);$q$, $q$`let` is block-scoped. The inner `x` only exists inside the braces, so the outer `x` is still 1.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$1$q$, TRUE),
        ($q$b$q$, 2, $q$undefined$q$, FALSE),
        ($q$c$q$, 3, $q$2$q$, FALSE),
        ($q$d$q$, 4, $q$It throws an error$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$sql-primary-key$q$, $q$SQL$q$, 1, $q$MCQ$q$, $q$What must be true of the values in a table's primary key column?$q$, NULL, $q$A primary key identifies each row, so its values must be unique and can never be NULL.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$Unique and never NULL$q$, TRUE),
        ($q$b$q$, 2, $q$Always auto-incrementing integers$q$, FALSE),
        ($q$c$q$, 3, $q$Unique, but NULL is allowed$q$, FALSE),
        ($q$d$q$, 4, $q$Sorted in ascending order$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

-- ===================== MEDIUM (difficulty 2) =====================

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$py-list-alias$q$, $q$Python gotchas$q$, 2, $q$CODE_OUTPUT$q$, $q$What does this print?$q$, $q$a = [1, 2, 3]
b = a
b.append(4)
print(a)$q$, $q$`b = a` doesn't copy the list: both names point at the same list object. Appending through `b` changes what `a` sees too.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$[1, 2, 3, 4]$q$, TRUE),
        ($q$b$q$, 2, $q$[1, 2, 3]$q$, FALSE),
        ($q$c$q$, 3, $q$[4]$q$, FALSE),
        ($q$d$q$, 4, $q$It raises an error$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$py-shallow-copy-nested$q$, $q$Python gotchas$q$, 2, $q$CODE_OUTPUT$q$, $q$What does this print?$q$, $q$a = [[1], [2]]
b = a.copy()
b[0].append(9)
print(a)$q$, $q$`copy()` is shallow: `b` is a new outer list, but it holds the same inner lists. Changing `b[0]` changes `a[0]`. Use `copy.deepcopy` for a full copy.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$[[1, 9], [2]]$q$, TRUE),
        ($q$b$q$, 2, $q$[[1], [2], 9]$q$, FALSE),
        ($q$c$q$, 3, $q$[[1], [2]]$q$, FALSE),
        ($q$d$q$, 4, $q$[[9], [2]]$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$py-is-vs-equals$q$, $q$Python gotchas$q$, 2, $q$CODE_OUTPUT$q$, $q$What does this print?$q$, $q$a = [1, 2]
b = [1, 2]
print(a == b, a is b)$q$, $q$`==` compares contents, which are equal. `is` checks whether they're the same object, and these are two separate lists.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$True False$q$, TRUE),
        ($q$b$q$, 2, $q$True True$q$, FALSE),
        ($q$c$q$, 3, $q$False False$q$, FALSE),
        ($q$d$q$, 4, $q$False True$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$py-sorted-key-len$q$, $q$Sorting$q$, 2, $q$CODE_OUTPUT$q$, $q$What does this print?$q$, $q$words = ["bb", "a", "ccc"]
print(sorted(words, key=len))$q$, $q$`key=len` sorts by each word's length (1, 2, 3) instead of alphabetically.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$['ccc', 'bb', 'a']$q$, FALSE),
        ($q$b$q$, 2, $q$['bb', 'a', 'ccc']$q$, FALSE),
        ($q$c$q$, 3, $q$['a', 'bb', 'ccc']$q$, TRUE),
        ($q$d$q$, 4, $q$[1, 2, 3]$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$py-dict-comprehension$q$, $q$Python basics$q$, 2, $q$CODE_OUTPUT$q$, $q$What does this print?$q$, $q$print({x: x * x for x in range(3)})$q$, $q$A dict comprehension builds key: value pairs. `range(3)` is 0, 1, 2, so the squares are 0, 1, 4.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q${0, 1, 4}$q$, FALSE),
        ($q$b$q$, 2, $q$[0, 1, 4]$q$, FALSE),
        ($q$c$q$, 3, $q${0: 0, 1: 1, 2: 4}$q$, TRUE),
        ($q$d$q$, 4, $q${1: 1, 2: 4, 3: 9}$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$py-zip-shortest$q$, $q$Python basics$q$, 2, $q$CODE_OUTPUT$q$, $q$What does this print?$q$, $q$print(list(zip([1, 2, 3], "ab")))$q$, $q$`zip` stops at the shortest input. The string has 2 characters, so only 2 pairs are made and the 3 is dropped.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$[(1, 'a'), (2, 'b'), (3, None)]$q$, FALSE),
        ($q$b$q$, 2, $q$[(1, 2, 3), ('a', 'b')]$q$, FALSE),
        ($q$c$q$, 3, $q$[(1, 'a'), (2, 'b')]$q$, TRUE),
        ($q$d$q$, 4, $q$It raises an error$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$py-enumerate-start$q$, $q$Python basics$q$, 2, $q$CODE_OUTPUT$q$, $q$What does this print?$q$, $q$for i, c in enumerate("ab", start=1):
    print(i, c, end=" ")$q$, $q$`enumerate` pairs each item with a counter, and `start=1` makes the counter begin at 1 instead of 0.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$1 2 a b$q$, FALSE),
        ($q$b$q$, 2, $q$1 a 2 b$q$, TRUE),
        ($q$c$q$, 3, $q$0 a 1 b$q$, FALSE),
        ($q$d$q$, 4, $q$a 1 b 2$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$py-parens-not-tuple$q$, $q$Python gotchas$q$, 2, $q$CODE_OUTPUT$q$, $q$What does this print?$q$, $q$print(type((5)))$q$, $q$Parentheses alone just group an expression, so `(5)` is the int 5. A one-element tuple needs a trailing comma: `(5,)`.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$<class 'tuple'>$q$, FALSE),
        ($q$b$q$, 2, $q$<class 'list'>$q$, FALSE),
        ($q$c$q$, 3, $q$<class 'int'>$q$, TRUE),
        ($q$d$q$, 4, $q$It raises an error$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$js-var-hoisting$q$, $q$JavaScript basics$q$, 2, $q$CODE_OUTPUT$q$, $q$What does this JavaScript print?$q$, $q$console.log(x);
var x = 5;$q$, $q$`var` declarations are hoisted to the top of the function, but the assignment stays where it is. At the `console.log`, `x` exists but is still `undefined`. With `let` this would throw.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$5$q$, FALSE),
        ($q$b$q$, 2, $q$undefined$q$, TRUE),
        ($q$c$q$, 3, $q$null$q$, FALSE),
        ($q$d$q$, 4, $q$It throws a ReferenceError$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$js-sort-default-strings$q$, $q$JavaScript basics$q$, 2, $q$CODE_OUTPUT$q$, $q$What does this JavaScript print?$q$, $q$console.log([10, 9, 1].sort().join(","));$q$, $q$Without a compare function, `sort()` converts items to strings and sorts them alphabetically, so "10" comes before "9". Use `sort((a, b) => a - b)` for numbers.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$9,10,1$q$, FALSE),
        ($q$b$q$, 2, $q$1,9,10$q$, FALSE),
        ($q$c$q$, 3, $q$10,9,1$q$, FALSE),
        ($q$d$q$, 4, $q$1,10,9$q$, TRUE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$js-closure-counter$q$, $q$JavaScript basics$q$, 2, $q$CODE_OUTPUT$q$, $q$What does this JavaScript print?$q$, $q$function counter() {
  let n = 0;
  return () => ++n;
}
const c = counter();
c();
console.log(c());$q$, $q$The returned arrow function closes over `n`, which keeps living between calls. The first call makes it 1, the second makes it 2.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$2$q$, TRUE),
        ($q$b$q$, 2, $q$1$q$, FALSE),
        ($q$c$q$, 3, $q$0$q$, FALSE),
        ($q$d$q$, 4, $q$undefined$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$js-loose-equality$q$, $q$JavaScript basics$q$, 2, $q$CODE_OUTPUT$q$, $q$What does this JavaScript print?$q$, $q$console.log(0 == "");$q$, $q$`==` converts types before comparing. The empty string converts to the number 0, so `0 == ""` is `true`. This is why `===` is preferred.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$true$q$, TRUE),
        ($q$b$q$, 2, $q$undefined$q$, FALSE),
        ($q$c$q$, 3, $q$false$q$, FALSE),
        ($q$d$q$, 4, $q$It throws an error$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$java-string-concat-immutable$q$, $q$Java basics$q$, 2, $q$CODE_OUTPUT$q$, $q$What does this Java print?$q$, $q$String s = "a";
s.concat("b");
System.out.println(s);$q$, $q$Java strings are immutable. `concat` returns a NEW string, and here the result is thrown away. You'd need `s = s.concat("b");`.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$ab$q$, FALSE),
        ($q$b$q$, 2, $q$b$q$, FALSE),
        ($q$c$q$, 3, $q$a$q$, TRUE),
        ($q$d$q$, 4, $q$It doesn't compile$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$java-array-default-zero$q$, $q$Java basics$q$, 2, $q$CODE_OUTPUT$q$, $q$What does this Java print?$q$, $q$int[] a = new int[3];
System.out.println(a[1]);$q$, $q$Java fills new arrays with default values: 0 for numbers, false for booleans, null for objects.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$0$q$, TRUE),
        ($q$b$q$, 2, $q$A random value$q$, FALSE),
        ($q$c$q$, 3, $q$null$q$, FALSE),
        ($q$d$q$, 4, $q$It throws an exception$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$bigo-doubling-loop$q$, $q$Big-O$q$, 2, $q$MCQ$q$, $q$What is the time complexity of this loop?$q$, $q$i = 1
while i < n:
    i *= 2$q$, $q$`i` doubles each time, so it takes about log2(n) steps to reach n: O(log n).$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$O(n / 2)$q$, FALSE),
        ($q$b$q$, 2, $q$O(sqrt(n))$q$, FALSE),
        ($q$c$q$, 3, $q$O(n)$q$, FALSE),
        ($q$d$q$, 4, $q$O(log n)$q$, TRUE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$bigo-sequential-loops$q$, $q$Big-O$q$, 2, $q$MCQ$q$, $q$A function loops over a list of n items, and THEN (separately, not nested) loops over a list of m items. What is its time complexity?$q$, NULL, $q$Loops one after another add their costs: O(n + m). Only nested loops multiply.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$O(n * m)$q$, FALSE),
        ($q$b$q$, 2, $q$O(n)$q$, FALSE),
        ($q$c$q$, 3, $q$O(max(n, m)^2)$q$, FALSE),
        ($q$d$q$, 4, $q$O(n + m)$q$, TRUE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$sort-merge-worst$q$, $q$Sorting$q$, 2, $q$MCQ$q$, $q$What is the worst-case time complexity of merge sort?$q$, NULL, $q$Merge sort always splits the list in half (log n levels) and merges each level in O(n), whatever the input looks like: O(n log n) even in the worst case.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$O(log n)$q$, FALSE),
        ($q$b$q$, 2, $q$O(n log n)$q$, TRUE),
        ($q$c$q$, 3, $q$O(n^2)$q$, FALSE),
        ($q$d$q$, 4, $q$O(n)$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$sort-quicksort-worst$q$, $q$Sorting$q$, 2, $q$MCQ$q$, $q$Quicksort always picks the FIRST element as its pivot. Which input makes it hit its O(n^2) worst case?$q$, NULL, $q$On sorted input, the first element is the smallest, so every partition puts everything on one side. That gives n levels of O(n) work. Random or median-of-three pivots avoid this.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$A randomly shuffled array$q$, FALSE),
        ($q$b$q$, 2, $q$An array with all distinct values$q$, FALSE),
        ($q$c$q$, 3, $q$An already sorted array$q$, TRUE),
        ($q$d$q$, 4, $q$An array of length 1$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$sort-counting-small-range$q$, $q$Sorting$q$, 2, $q$MCQ$q$, $q$You need to sort a million exam scores, each an integer from 0 to 100. Which algorithm can beat O(n log n) here?$q$, NULL, $q$Counting sort tallies how many times each of the 101 values appears, then writes them out: O(n + k) with k = 101. It works because the value range is small.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$Quicksort$q$, FALSE),
        ($q$b$q$, 2, $q$Counting sort$q$, TRUE),
        ($q$c$q$, 3, $q$Heapsort$q$, FALSE),
        ($q$d$q$, 4, $q$Merge sort$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$heap-k-largest-stream$q$, $q$Heaps$q$, 2, $q$MCQ$q$, $q$You read n numbers one at a time and must keep the k largest seen so far. What's the efficient approach?$q$, NULL, $q$Keep a MIN-heap of size k. Its root is the smallest of your top k, so each new number only needs to beat the root. Each update is O(log k), O(n log k) total.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$A max-heap of all n numbers$q$, FALSE),
        ($q$b$q$, 2, $q$A queue of size k$q$, FALSE),
        ($q$c$q$, 3, $q$Re-sort the whole list after every number$q$, FALSE),
        ($q$d$q$, 4, $q$A min-heap of size k$q$, TRUE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$graph-bfs-shortest-unweighted$q$, $q$Graphs$q$, 2, $q$MCQ$q$, $q$In an unweighted graph, which algorithm finds the path with the fewest edges between two nodes?$q$, NULL, $q$BFS visits nodes in order of distance (1 edge away, then 2, ...), so the first time it reaches the target is via a shortest path. DFS gives no such guarantee.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$Topological sort$q$, FALSE),
        ($q$b$q$, 2, $q$Breadth-first search$q$, TRUE),
        ($q$c$q$, 3, $q$Depth-first search$q$, FALSE),
        ($q$d$q$, 4, $q$Binary search$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$graph-dijkstra-negative$q$, $q$Graphs$q$, 2, $q$MCQ$q$, $q$When can Dijkstra's algorithm give WRONG shortest-path answers?$q$, NULL, $q$Dijkstra assumes that once a node is finalized, no later path can be shorter. A negative edge can break that. Use Bellman-Ford for negative weights.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$When some edge weights are negative$q$, TRUE),
        ($q$b$q$, 2, $q$When the graph is directed$q$, FALSE),
        ($q$c$q$, 3, $q$When the graph has cycles$q$, FALSE),
        ($q$d$q$, 4, $q$When two paths have the same length$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$graph-adjacency-list-space$q$, $q$Graphs$q$, 2, $q$MCQ$q$, $q$How much memory does an adjacency list use for a graph with V vertices and E edges?$q$, NULL, $q$One list per vertex plus one entry per edge (two for undirected edges): O(V + E). An adjacency matrix always takes O(V^2).$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$O(V + E)$q$, TRUE),
        ($q$b$q$, 2, $q$O(V^2)$q$, FALSE),
        ($q$c$q$, 3, $q$O(V * E)$q$, FALSE),
        ($q$d$q$, 4, $q$O(E^2)$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$graph-topological-dag$q$, $q$Graphs$q$, 2, $q$MCQ$q$, $q$A topological ordering of a graph's nodes exists exactly when the graph is...$q$, NULL, $q$Topological order puts every edge u -> v with u before v. A cycle makes that impossible, so the graph must be a directed acyclic graph (DAG).$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$A complete graph$q$, FALSE),
        ($q$b$q$, 2, $q$Undirected and connected$q$, FALSE),
        ($q$c$q$, 3, $q$Weighted$q$, FALSE),
        ($q$d$q$, 4, $q$A directed acyclic graph (DAG)$q$, TRUE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$bst-insert-sorted-input$q$, $q$Trees$q$, 2, $q$MCQ$q$, $q$You insert 1, 2, 3, ..., n in that order into a plain (non-self-balancing) binary search tree. What shape do you get?$q$, NULL, $q$Each new value is larger than everything so far, so it always goes to the right. The tree becomes a chain of height n and searches degrade to O(n). Self-balancing trees (AVL, red-black) prevent this.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$A chain, like a linked list$q$, TRUE),
        ($q$b$q$, 2, $q$A tree of height log n$q$, FALSE),
        ($q$c$q$, 3, $q$A complete binary tree$q$, FALSE),
        ($q$d$q$, 4, $q$A perfectly balanced tree$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$tree-preorder-output$q$, $q$Trees$q$, 2, $q$CODE_OUTPUT$q$, $q$What does this pre-order traversal print?$q$, $q$tree = {"A": ["B", "C"], "B": ["D"], "C": [], "D": []}

def pre(node):
    print(node, end="")
    for child in tree[node]:
        pre(child)

pre("A")$q$, $q$Pre-order prints a node, then fully visits each child in turn: A, then B's whole subtree (B, D), then C.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$DBCA$q$, FALSE),
        ($q$b$q$, 2, $q$DBAC$q$, FALSE),
        ($q$c$q$, 3, $q$ABCD$q$, FALSE),
        ($q$d$q$, 4, $q$ABDC$q$, TRUE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$ll-reverse-space$q$, $q$Linked lists$q$, 2, $q$MCQ$q$, $q$How much extra space does it take to reverse a singly linked list iteratively?$q$, NULL, $q$Walk the list once with three pointers (prev, current, next) and flip each `next` as you go. A fixed number of pointers is O(1) space.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$O(log n)$q$, FALSE),
        ($q$b$q$, 2, $q$O(1)$q$, TRUE),
        ($q$c$q$, 3, $q$O(n)$q$, FALSE),
        ($q$d$q$, 4, $q$O(n^2)$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$ll-cycle-detection$q$, $q$Linked lists$q$, 2, $q$MCQ$q$, $q$Which technique detects a cycle in a linked list using O(1) extra space?$q$, NULL, $q$Floyd's tortoise and hare: one pointer moves 1 step, the other 2. If there's a cycle, the fast one eventually laps the slow one. A hash set also works but uses O(n) space.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$Sort the list first$q$, FALSE),
        ($q$b$q$, 2, $q$A slow and a fast pointer$q$, TRUE),
        ($q$c$q$, 3, $q$Store every visited node in a hash set$q$, FALSE),
        ($q$d$q$, 4, $q$Count the nodes and compare to n$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$ll-find-middle$q$, $q$Linked lists$q$, 2, $q$MCQ$q$, $q$Two pointers start at the head of a linked list. One moves 1 node per step, the other moves 2. When the fast one reaches the end, where is the slow one?$q$, NULL, $q$The fast pointer covers twice the distance, so when it has gone the whole length, the slow pointer is halfway: the middle node.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$At the middle node$q$, TRUE),
        ($q$b$q$, 2, $q$At the head$q$, FALSE),
        ($q$c$q$, 3, $q$One node before the end$q$, FALSE),
        ($q$d$q$, 4, $q$At the last node$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$hash-separate-chaining$q$, $q$Hash tables$q$, 2, $q$MCQ$q$, $q$In a hash table, what is *separate chaining*?$q$, NULL, $q$With chaining, each bucket holds a small list of all the entries whose keys hashed to it, so collisions just add to that list. Open addressing instead probes for another empty slot.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$Storing keys in sorted order$q$, FALSE),
        ($q$b$q$, 2, $q$Linking several hash tables together$q$, FALSE),
        ($q$c$q$, 3, $q$Each bucket keeps a list of all entries that hash to it$q$, TRUE),
        ($q$d$q$, 4, $q$Rehashing every key when the table is full$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$hash-anagram-check$q$, $q$Hash tables$q$, 2, $q$MCQ$q$, $q$What's an O(n) way to check whether two strings are anagrams of each other?$q$, NULL, $q$Count each character in one string and subtract counts for the other (a hash map, or a 26-slot array for lowercase letters). All counts end at zero exactly for anagrams. Sorting both works too, but costs O(n log n).$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$Sort both strings and compare$q$, FALSE),
        ($q$b$q$, 2, $q$Compare character counts with a hash map$q$, TRUE),
        ($q$c$q$, 3, $q$Check every permutation of the first string$q$, FALSE),
        ($q$d$q$, 4, $q$Compare their lengths only$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$sliding-window-fixed-sum$q$, $q$Sliding window$q$, 2, $q$MCQ$q$, $q$You want the largest sum of any k consecutive numbers in an array of n numbers. With a sliding window, what's the time complexity?$q$, NULL, $q$Compute the first window's sum, then slide: add the number entering and subtract the one leaving. Each step is O(1), so the whole scan is O(n) instead of O(n * k).$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$O(n * k)$q$, FALSE),
        ($q$b$q$, 2, $q$O(n log n)$q$, FALSE),
        ($q$c$q$, 3, $q$O(k^2)$q$, FALSE),
        ($q$d$q$, 4, $q$O(n)$q$, TRUE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$two-pointers-remove-duplicates$q$, $q$Two pointers$q$, 2, $q$CODE_OUTPUT$q$, $q$This removes duplicates from a sorted list in place. What does it print?$q$, $q$nums = [1, 1, 2, 3, 3]
k = 1
for i in range(1, len(nums)):
    if nums[i] != nums[k - 1]:
        nums[k] = nums[i]
        k += 1
print(k)$q$, $q$`k` counts the unique values written to the front of the list: 1, 2, 3. So it prints 3, and `nums[:3]` is `[1, 2, 3]`.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$2$q$, FALSE),
        ($q$b$q$, 2, $q$3$q$, TRUE),
        ($q$c$q$, 3, $q$4$q$, FALSE),
        ($q$d$q$, 4, $q$5$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$dp-naive-fibonacci$q$, $q$Dynamic programming$q$, 2, $q$MCQ$q$, $q$What is the time complexity of this naive recursive Fibonacci?$q$, $q$def fib(n):
    if n < 2:
        return n
    return fib(n - 1) + fib(n - 2)$q$, $q$Each call makes two more calls and the same values are recomputed over and over, so the work grows exponentially, roughly O(2^n). Memoization brings it down to O(n).$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$O(2^n)$q$, TRUE),
        ($q$b$q$, 2, $q$O(n)$q$, FALSE),
        ($q$c$q$, 3, $q$O(log n)$q$, FALSE),
        ($q$d$q$, 4, $q$O(n^2)$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$dp-climbing-stairs$q$, $q$Dynamic programming$q$, 2, $q$CODE_OUTPUT$q$, $q$This counts the ways to climb n stairs taking 1 or 2 steps at a time. What does it print?$q$, $q$def ways(n):
    a, b = 1, 1
    for _ in range(n):
        a, b = b, a + b
    return a

print(ways(4))$q$, $q$The answers follow the Fibonacci pattern: ways(0..4) = 1, 1, 2, 3, 5. For 4 stairs: 1111, 112, 121, 211, 22.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$3$q$, FALSE),
        ($q$b$q$, 2, $q$4$q$, FALSE),
        ($q$c$q$, 3, $q$5$q$, TRUE),
        ($q$d$q$, 4, $q$8$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$recursion-print-after-call$q$, $q$Recursion$q$, 2, $q$CODE_OUTPUT$q$, $q$What does this print?$q$, $q$def f(n):
    if n == 0:
        return
    f(n - 1)
    print(n, end=" ")

f(3)$q$, $q$Each call recurses BEFORE printing, so nothing prints until f(0) returns. Then the calls unwind from the deepest: 1, 2, 3.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$3$q$, FALSE),
        ($q$b$q$, 2, $q$1 2 3$q$, TRUE),
        ($q$c$q$, 3, $q$3 2 1$q$, FALSE),
        ($q$d$q$, 4, $q$0 1 2 3$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$bit-xor-single-number$q$, $q$Bit manipulation$q$, 2, $q$CODE_OUTPUT$q$, $q$What does this print?$q$, $q$nums = [4, 1, 2, 1, 2]
x = 0
for n in nums:
    x ^= n
print(x)$q$, $q$XOR cancels pairs: a ^ a = 0 and a ^ 0 = a. The 1s and 2s cancel out, leaving the number that appears once: 4.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$0$q$, FALSE),
        ($q$b$q$, 2, $q$4$q$, TRUE),
        ($q$c$q$, 3, $q$7$q$, FALSE),
        ($q$d$q$, 4, $q$10$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$bit-shift-left$q$, $q$Bit manipulation$q$, 2, $q$CODE_OUTPUT$q$, $q$What does this print?$q$, $q$print(3 << 2)$q$, $q$Shifting left by 2 bits multiplies by 2^2 = 4. 3 is `11` in binary, and `1100` is 12.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$5$q$, FALSE),
        ($q$b$q$, 2, $q$6$q$, FALSE),
        ($q$c$q$, 3, $q$12$q$, TRUE),
        ($q$d$q$, 4, $q$32$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$sql-left-join-unmatched$q$, $q$SQL$q$, 2, $q$MCQ$q$, $q$`SELECT * FROM users LEFT JOIN orders ON orders.user_id = users.id;` What happens to users who have no orders?$q$, NULL, $q$A LEFT JOIN keeps every row from the left table. Users with no matching order still appear once, with NULL in all the orders columns. An INNER JOIN would drop them.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$They appear once, with NULLs in the orders columns$q$, TRUE),
        ($q$b$q$, 2, $q$The query fails$q$, FALSE),
        ($q$c$q$, 3, $q$They appear once for every order in the table$q$, FALSE),
        ($q$d$q$, 4, $q$They are left out of the result$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$sql-having-groups$q$, $q$SQL$q$, 2, $q$MCQ$q$, $q$You want only the customers who placed more than 5 orders. Which clause filters on `COUNT(*) > 5` after `GROUP BY customer_id`?$q$, NULL, $q$`HAVING` filters groups after aggregation, so it can use COUNT, SUM and so on. `WHERE` runs before grouping and can't see aggregates.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$ORDER BY$q$, FALSE),
        ($q$b$q$, 2, $q$HAVING$q$, TRUE),
        ($q$c$q$, 3, $q$DISTINCT$q$, FALSE),
        ($q$d$q$, 4, $q$WHERE$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$sql-null-equals$q$, $q$SQL$q$, 2, $q$MCQ$q$, $q$Why does `SELECT * FROM users WHERE email = NULL;` return no rows, even if some emails are NULL?$q$, NULL, $q$NULL means "unknown", so comparing anything to NULL with `=` gives unknown, never true. Use `WHERE email IS NULL`.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$Comparing with = NULL is never true; you need IS NULL$q$, TRUE),
        ($q$b$q$, 2, $q$Only the first NULL row is returned$q$, FALSE),
        ($q$c$q$, 3, $q$NULL emails are hidden by default$q$, FALSE),
        ($q$d$q$, 4, $q$It's a syntax error$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$bug-binary-search-stuck$q$, $q$Binary search$q$, 2, $q$FIND_BUG$q$, $q$This binary search sometimes never finishes. Which line is the bug?$q$, $q$def search(nums, target):
    lo, hi = 0, len(nums) - 1
    while lo <= hi:
        mid = (lo + hi) // 2
        if nums[mid] == target:
            return mid
        elif nums[mid] < target:
            lo = mid
        else:
            hi = mid - 1
    return -1$q$, $q$`lo = mid` can leave the range unchanged: with `[1, 2]` and target 2, mid stays 0 forever. Since `nums[mid]` is already known to be too small, it should be `lo = mid + 1`.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$lo = mid$q$, TRUE),
        ($q$b$q$, 2, $q$while lo <= hi:$q$, FALSE),
        ($q$c$q$, 3, $q$mid = (lo + hi) // 2$q$, FALSE),
        ($q$d$q$, 4, $q$hi = mid - 1$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$bug-fizzbuzz-order$q$, $q$Loops$q$, 2, $q$FIND_BUG$q$, $q$This FizzBuzz never prints "FizzBuzz". Why?$q$, $q$for i in range(1, 16):
    if i % 3 == 0:
        print("Fizz")
    elif i % 5 == 0:
        print("Buzz")
    elif i % 15 == 0:
        print("FizzBuzz")
    else:
        print(i)$q$, $q$Any number divisible by 15 is also divisible by 3, so the first branch catches it and the `% 15` branch is never reached. Check `% 15` first.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$It should use // instead of %$q$, FALSE),
        ($q$b$q$, 2, $q$The % 15 check must come before the % 3 check$q$, TRUE),
        ($q$c$q$, 3, $q$elif should be if$q$, FALSE),
        ($q$d$q$, 4, $q$range should start at 0$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$py-split-whitespace$q$, $q$Strings$q$, 2, $q$CODE_OUTPUT$q$, $q$What does this print?$q$, $q$s = "a  b"
print(len(s.split()), len(s.split(" ")))$q$, $q$`split()` with no argument splits on any run of whitespace: `['a', 'b']`. `split(" ")` splits on every single space, so the two spaces leave an empty string in the middle: `['a', '', 'b']`.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$2 3$q$, TRUE),
        ($q$b$q$, 2, $q$2 2$q$, FALSE),
        ($q$c$q$, 3, $q$3 3$q$, FALSE),
        ($q$d$q$, 4, $q$3 2$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$py-return-in-finally$q$, $q$Python gotchas$q$, 2, $q$CODE_OUTPUT$q$, $q$What does this print?$q$, $q$def f():
    try:
        return "try"
    finally:
        print("finally", end=" ")

print(f())$q$, $q$`finally` always runs, even when `try` returns. It prints "finally" while the function is returning, and then the outer `print` shows the returned "try".$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$finally try$q$, TRUE),
        ($q$b$q$, 2, $q$try$q$, FALSE),
        ($q$c$q$, 3, $q$finally$q$, FALSE),
        ($q$d$q$, 4, $q$try finally$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$js-spread-copy$q$, $q$JavaScript basics$q$, 2, $q$CODE_OUTPUT$q$, $q$What does this JavaScript print?$q$, $q$const a = { n: 1 };
const b = { ...a };
b.n = 2;
console.log(a.n);$q$, $q$The spread `{ ...a }` makes a new object with copies of a's properties, so changing `b.n` doesn't touch `a`. (Nested objects would still be shared: it's a shallow copy.)$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$undefined$q$, FALSE),
        ($q$b$q$, 2, $q$1$q$, TRUE),
        ($q$c$q$, 3, $q$2$q$, FALSE),
        ($q$d$q$, 4, $q$It throws an error$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

-- ===================== HARD (difficulty 3) =====================

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$py-closure-late-binding$q$, $q$Python gotchas$q$, 3, $q$CODE_OUTPUT$q$, $q$What does this print?$q$, $q$fns = [lambda: i for i in range(3)]
print([f() for f in fns])$q$, $q$Each lambda looks up `i` when it's CALLED, not when it's created. By then the loop has finished and `i` is 2 for all of them. Capture the value with `lambda i=i: i`.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$[2, 2, 2]$q$, TRUE),
        ($q$b$q$, 2, $q$[0, 0, 0]$q$, FALSE),
        ($q$c$q$, 3, $q$[0, 1, 2]$q$, FALSE),
        ($q$d$q$, 4, $q$It raises a NameError$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$java-integer-cache$q$, $q$Java gotchas$q$, 3, $q$CODE_OUTPUT$q$, $q$What does this Java print?$q$, $q$Integer a = 127, b = 127;
Integer c = 128, d = 128;
System.out.println((a == b) + " " + (c == d));$q$, $q$`==` on `Integer` objects compares references. Java caches boxed values from -128 to 127, so a and b are the same object, but 128 gets two separate objects. Always compare boxed numbers with `.equals()`.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$false true$q$, FALSE),
        ($q$b$q$, 2, $q$false false$q$, FALSE),
        ($q$c$q$, 3, $q$true true$q$, FALSE),
        ($q$d$q$, 4, $q$true false$q$, TRUE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$js-var-in-settimeout$q$, $q$JavaScript gotchas$q$, 3, $q$CODE_OUTPUT$q$, $q$What does this JavaScript print (each value on its own line)?$q$, $q$for (var i = 0; i < 3; i++) {
  setTimeout(() => console.log(i), 0);
}$q$, $q$`var` is function-scoped, so all three callbacks share ONE `i`. They run after the loop ends, when `i` is 3. With `let`, each iteration gets its own `i` and you'd see 0 1 2.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$undefined undefined undefined$q$, FALSE),
        ($q$b$q$, 2, $q$0 0 0$q$, FALSE),
        ($q$c$q$, 3, $q$3 3 3$q$, TRUE),
        ($q$d$q$, 4, $q$0 1 2$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$js-map-parseint$q$, $q$JavaScript gotchas$q$, 3, $q$CODE_OUTPUT$q$, $q$What does this JavaScript print?$q$, $q$console.log(["1", "2", "3"].map(parseInt).join(" "));$q$, $q$`map` passes (value, index), and `parseInt` treats its second argument as the radix. So it runs parseInt("1", 0) = 1, parseInt("2", 1) = NaN (radix 1 is invalid), and parseInt("3", 2) = NaN (no "3" in binary).$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$NaN NaN NaN$q$, FALSE),
        ($q$b$q$, 2, $q$1 2 NaN$q$, FALSE),
        ($q$c$q$, 3, $q$1 2 3$q$, FALSE),
        ($q$d$q$, 4, $q$1 NaN NaN$q$, TRUE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$js-float-addition$q$, $q$JavaScript gotchas$q$, 3, $q$CODE_OUTPUT$q$, $q$What does this JavaScript print?$q$, $q$console.log(0.1 + 0.2);$q$, $q$0.1 and 0.2 can't be stored exactly in binary floating point, so the sum is a tiny bit off. Compare floats with a tolerance, e.g. `Math.abs(a - b) < 1e-9`. Python behaves the same way.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$0.3$q$, FALSE),
        ($q$b$q$, 2, $q$0.30000000000000001$q$, FALSE),
        ($q$c$q$, 3, $q$0.29999999999999998$q$, FALSE),
        ($q$d$q$, 4, $q$0.30000000000000004$q$, TRUE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$py-generator-exhausted$q$, $q$Python gotchas$q$, 3, $q$CODE_OUTPUT$q$, $q$What does this print?$q$, $q$squares = (x * x for x in range(3))
print(sum(squares), sum(squares))$q$, $q$A generator can only be consumed once. The first `sum` uses up 0, 1 and 4 (total 5); the second finds it empty and returns 0. A list `[...]` could be summed twice.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$5 5$q$, FALSE),
        ($q$b$q$, 2, $q$0 0$q$, FALSE),
        ($q$c$q$, 3, $q$5 0$q$, TRUE),
        ($q$d$q$, 4, $q$It raises an error$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$py-class-attribute-shared$q$, $q$Python gotchas$q$, 3, $q$CODE_OUTPUT$q$, $q$What does this print?$q$, $q$class Bag:
    items = []

    def add(self, x):
        self.items.append(x)

a, b = Bag(), Bag()
a.add(1)
print(b.items)$q$, $q$`items` is defined on the class, so every instance shares the same list. Create it per instance in `__init__` (`self.items = []`) instead.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$None$q$, FALSE),
        ($q$b$q$, 2, $q$[]$q$, FALSE),
        ($q$c$q$, 3, $q$[1]$q$, TRUE),
        ($q$d$q$, 4, $q$It raises an AttributeError$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$py-and-or-values$q$, $q$Python gotchas$q$, 3, $q$CODE_OUTPUT$q$, $q$What does this print?$q$, $q$print(0 or [] or "x" and "y")$q$, $q$`and` binds tighter than `or`, so this is `0 or [] or ("x" and "y")`. `and` returns its last value when everything is truthy, giving "y". `or` returns the first truthy value: 0 and [] are falsy, so the result is "y".$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$[]$q$, FALSE),
        ($q$b$q$, 2, $q$y$q$, TRUE),
        ($q$c$q$, 3, $q$True$q$, FALSE),
        ($q$d$q$, 4, $q$x$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$bigo-divide-and-conquer$q$, $q$Big-O$q$, 3, $q$MCQ$q$, $q$A recursive algorithm splits the input in half, recurses on BOTH halves, and does O(n) extra work to combine them: T(n) = 2T(n/2) + O(n). What is its complexity?$q$, NULL, $q$There are log n levels of recursion and each level does O(n) work in total, so it's O(n log n). That's merge sort's recurrence.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$O(n)$q$, FALSE),
        ($q$b$q$, 2, $q$O(n log n)$q$, TRUE),
        ($q$c$q$, 3, $q$O(n^2)$q$, FALSE),
        ($q$d$q$, 4, $q$O(log n)$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$bigo-harmonic-loops$q$, $q$Big-O$q$, 3, $q$MCQ$q$, $q$What is the time complexity of these loops?$q$, $q$for i in range(1, n + 1):
    for j in range(0, n, i):
        work()$q$, $q$The inner loop runs about n / i times, so the total is n/1 + n/2 + n/3 + ... + n/n = n * (1 + 1/2 + ... + 1/n). That harmonic sum is about ln n, giving O(n log n).$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$O(n sqrt(n))$q$, FALSE),
        ($q$b$q$, 2, $q$O(n)$q$, FALSE),
        ($q$c$q$, 3, $q$O(n^2)$q$, FALSE),
        ($q$d$q$, 4, $q$O(n log n)$q$, TRUE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$dp-lis-fastest$q$, $q$Dynamic programming$q$, 3, $q$MCQ$q$, $q$What is the best known time complexity for finding the length of the longest increasing subsequence of n numbers?$q$, NULL, $q$The simple DP compares each element with all earlier ones: O(n^2). Keeping the smallest possible tail for each length and binary-searching it ("patience sorting") brings it to O(n log n).$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$O(n log n)$q$, TRUE),
        ($q$b$q$, 2, $q$O(n^2)$q$, FALSE),
        ($q$c$q$, 3, $q$O(2^n)$q$, FALSE),
        ($q$d$q$, 4, $q$O(n)$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$dp-knapsack-pseudo-poly$q$, $q$Dynamic programming$q$, 3, $q$MCQ$q$, $q$The classic DP for 0/1 knapsack with n items and capacity W runs in O(n * W). Why is that called *pseudo-polynomial*?$q$, NULL, $q$W is a number, not a count of items. Its input size is the number of digits (about log W), so O(n * W) is exponential in the input size when W is huge. That's why knapsack is still NP-hard.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$Because the answer might not be optimal$q$, FALSE),
        ($q$b$q$, 2, $q$Because it uses recursion$q$, FALSE),
        ($q$c$q$, 3, $q$Because it only works for small n$q$, FALSE),
        ($q$d$q$, 4, $q$W is a value, so the time grows exponentially with the number of digits in W$q$, TRUE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$graph-dijkstra-heap$q$, $q$Graphs$q$, 3, $q$MCQ$q$, $q$What is the time complexity of Dijkstra's algorithm using a binary heap (priority queue)?$q$, NULL, $q$Each vertex is popped once and each edge can push or decrease a key once. Every heap operation is O(log V), giving O((V + E) log V).$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$O(V + E)$q$, FALSE),
        ($q$b$q$, 2, $q$O(V * E)$q$, FALSE),
        ($q$c$q$, 3, $q$O(V^2)$q$, FALSE),
        ($q$d$q$, 4, $q$O((V + E) log V)$q$, TRUE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$graph-union-find$q$, $q$Graphs$q$, 3, $q$MCQ$q$, $q$Union-find (disjoint set) uses path compression AND union by rank. What is the amortized cost per operation?$q$, NULL, $q$With both optimizations, each operation costs O(alpha(n)), where alpha is the inverse Ackermann function. It's below 5 for any realistic n, so it's effectively constant.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$O(log n)$q$, FALSE),
        ($q$b$q$, 2, $q$O(sqrt(n))$q$, FALSE),
        ($q$c$q$, 3, $q$O(n)$q$, FALSE),
        ($q$d$q$, 4, $q$O(alpha(n)), nearly constant$q$, TRUE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$bst-lowest-common-ancestor$q$, $q$Trees$q$, 3, $q$MCQ$q$, $q$In a binary search tree, you walk down from the root to find the lowest common ancestor of values p and q (p < q). Where do you stop?$q$, NULL, $q$If both values are smaller you go left; if both are larger you go right. The first node with p <= value <= q is where their paths split, so it's the LCA. That takes O(height).$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$At the first node whose value is between p and q$q$, TRUE),
        ($q$b$q$, 2, $q$At the root, always$q$, FALSE),
        ($q$c$q$, 3, $q$At the deepest node that has two children$q$, FALSE),
        ($q$d$q$, 4, $q$At the parent of p$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$hash-randomized-seed$q$, $q$Hash tables$q$, 3, $q$MCQ$q$, $q$Python randomizes the hash of strings every time it starts. Why?$q$, NULL, $q$If attackers can predict hashes, they can send many keys that collide in the same bucket, turning O(1) dict operations into O(n) and slowing a server to a crawl (hash-flooding). A secret random seed makes collisions unpredictable.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$To stop attackers crafting keys that all collide$q$, TRUE),
        ($q$b$q$, 2, $q$To make hashing faster$q$, FALSE),
        ($q$c$q$, 3, $q$To save memory$q$, FALSE),
        ($q$d$q$, 4, $q$To make dictionaries keep insertion order$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$bug-two-sum-self-match$q$, $q$Hash tables$q$, 3, $q$FIND_BUG$q$, $q$This Two Sum sometimes returns the same index twice, e.g. `two_sum([3, 4], 6)`. What's the bug?$q$, $q$def two_sum(nums, target):
    seen = {}
    for i, n in enumerate(nums):
        seen[n] = i
        if target - n in seen:
            return [seen[target - n], i]$q$, $q$Storing `n` BEFORE checking lets a number match itself: 3 is stored, then 6 - 3 = 3 is found, returning [0, 0]. Check the map first, then store.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$enumerate should start at 1$q$, FALSE),
        ($q$b$q$, 2, $q$It stores n in seen before checking for the complement$q$, TRUE),
        ($q$c$q$, 3, $q$It should return [i, seen[n]]$q$, FALSE),
        ($q$d$q$, 4, $q$It should use a list instead of a dict$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$bug-merge-drops-leftovers$q$, $q$Sorting$q$, 3, $q$FIND_BUG$q$, $q$This should merge two sorted lists. `merge([1, 5, 9], [2, 3])` returns `[1, 2, 3]`. What's missing?$q$, $q$def merge(a, b):
    i = j = 0
    out = []
    while i < len(a) and j < len(b):
        if a[i] <= b[j]:
            out.append(a[i])
            i += 1
        else:
            out.append(b[j])
            j += 1
    return out$q$, $q$The loop stops as soon as ONE list runs out, so the rest of the other list is never added. Add `out += a[i:] + b[j:]` before returning.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$i and j should start at 1$q$, FALSE),
        ($q$b$q$, 2, $q$It never adds what's left of a or b after the loop$q$, TRUE),
        ($q$c$q$, 3, $q$and should be or in the while condition$q$, FALSE),
        ($q$d$q$, 4, $q$<= should be <$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$py-dict-size-change-loop$q$, $q$Python gotchas$q$, 3, $q$CODE_OUTPUT$q$, $q$What happens when this runs?$q$, $q$d = {"a": 1}
for k in d:
    d["b"] = 2
print(d)$q$, $q$Adding a key while looping over a dict raises `RuntimeError: dictionary changed size during iteration`. Loop over a copy (`for k in list(d):`) if you need to add keys.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$It prints {'a': 1}$q$, FALSE),
        ($q$b$q$, 2, $q$It prints {'a': 1, 'b': 2}$q$, FALSE),
        ($q$c$q$, 3, $q$It raises a RuntimeError$q$, TRUE),
        ($q$d$q$, 4, $q$It loops forever$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$java-char-plus-int$q$, $q$Java gotchas$q$, 3, $q$CODE_OUTPUT$q$, $q$What does this Java print?$q$, $q$System.out.println('a' + 1 + "b");$q$, $q$`+` runs left to right. `'a' + 1` is char + int, which is numeric addition: 97 + 1 = 98. Only then is "b" added as a string, giving "98b".$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$a1b$q$, FALSE),
        ($q$b$q$, 2, $q$98b$q$, TRUE),
        ($q$c$q$, 3, $q$bb$q$, FALSE),
        ($q$d$q$, 4, $q$It doesn't compile$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$sql-count-column-nulls$q$, $q$SQL$q$, 3, $q$MCQ$q$, $q$A `users` table has 5 rows, and 2 of them have NULL in `email`. What does `SELECT COUNT(*), COUNT(email) FROM users;` return?$q$, NULL, $q$`COUNT(*)` counts every row (5). `COUNT(email)` only counts rows where email is NOT NULL (3).$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$5, 5$q$, FALSE),
        ($q$b$q$, 2, $q$3, 3$q$, FALSE),
        ($q$c$q$, 3, $q$3, 5$q$, FALSE),
        ($q$d$q$, 4, $q$5, 3$q$, TRUE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;

WITH q AS (
    INSERT INTO questions (slug, topic, difficulty, kind, prompt_md, code_snippet, explanation_md, status)
    VALUES ($q$bit-power-of-two$q$, $q$Bit manipulation$q$, 3, $q$MCQ$q$, $q$For an integer n > 0, what does `(n & (n - 1)) == 0` check?$q$, NULL, $q$A power of two has exactly one 1 bit (e.g. 8 = 1000). Subtracting 1 flips it and every bit below (0111), so the AND is 0. Any other number keeps a 1 bit somewhere.$q$, 'APPROVED')
    ON CONFLICT (slug) DO UPDATE SET
        topic = EXCLUDED.topic, difficulty = EXCLUDED.difficulty, kind = EXCLUDED.kind,
        prompt_md = EXCLUDED.prompt_md, code_snippet = EXCLUDED.code_snippet,
        explanation_md = EXCLUDED.explanation_md
    RETURNING id
)
INSERT INTO question_options (question_id, option_key, position, label, is_correct)
SELECT q.id, v.option_key, v.position, v.label, v.is_correct
FROM q, (VALUES
        ($q$a$q$, 1, $q$n is odd$q$, FALSE),
        ($q$b$q$, 2, $q$n is even$q$, FALSE),
        ($q$c$q$, 3, $q$n is a power of two$q$, TRUE),
        ($q$d$q$, 4, $q$n is prime$q$, FALSE)
     ) AS v (option_key, position, label, is_correct)
ON CONFLICT (question_id, option_key) DO UPDATE SET
    position = EXCLUDED.position, label = EXCLUDED.label, is_correct = EXCLUDED.is_correct;
