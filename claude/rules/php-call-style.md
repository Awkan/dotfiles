# PHP: calls and data providers, one value per line

How I want arguments and test data sets laid out in PHP, whatever the repository. Apply it from
the first draft, not after review.

## Calls

A call, a `new` or a static call with **two or more arguments** is split one argument per line,
each a **named argument**, with a trailing comma:

```php
$this->registerEvent(new IdentificationVerified(
    aggregateId: (string) $this->id,
    occurredAt: $now,
));
```

These stay on one line and positional:

- a single-argument call;
- a two-argument `Assert::` guard (`Assert::stringNotEmpty($value, 'message')`): value then
  message is obvious. With three arguments (`Assert::regex`), split and name them;
- PHPUnit assertions (`assertSame($expected, $actual)`): everyone knows the expected/actual order;
- a `DateTimeImmutable` built from a date and a time zone
  (`new DateTimeImmutable('2031-05-12 00:30:00', new DateTimeZone('Europe/Paris'))`).

Read the real parameter names in `vendor/` before naming them: they are not always the native
ones (`Safe\DateTimeImmutable` takes `time` and `timezone`, not `datetime`).

## PHPUnit data providers

As soon as a data set has **several values**, three or more, or two whose meaning is not obvious at
a glance, write it as a keyed array, one `'parameter' => value` per line — even when the whole
`yield` would fit on one line. The keys are the test method's parameter names, and PHPUnit passes
them as named arguments:

```php
yield 'old French ID card issued to an adult: five more years' => [
    'type' => IdentityDocumentType::ID_CARD,
    'issuingState' => 'FRA',
    'issuedOn' => '2010-06-15',
    'expected' => '2025-06-14',
];
```

Type the provider's `@return` as an array shape with the same keys
(`iterable<string, array{type: IdentityDocumentType, issuingState: string, …}>`), so PHPStan checks
the names. A single-value data set stays inline: `yield 'alpha-2' => ['FR'];`.
