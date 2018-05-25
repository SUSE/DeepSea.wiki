## What to backport

We only backport bug-fixes. New features will not be backported.
There is a 'needs backport' label which can be applied to a PR against master

## How to backport

If you want to open a 'backport' for a given PR, you should follow some conventions

Example PR:

"fix a bug in module_x"

ID = 1000

## 1 - Create a named branch

Create a branch:

(wip)backport-$pulrequest_id

## 2 - Cherry-picking

Find the sha of your original pull request and perform

$ git cherry-pick -x $sha

## 3 - Create the pull request

After pushing the branch etc, please open a pull request against
the target branch.

Github will autofill the subject _and_ the body of the PR when you select the
target PR in the dropdown menu.

Please make sure you follow the naming conventions. The backport should be named like that:

[backport][$target_branch] Name_of_the_original_PR

To the prefilled body, please add a reference to the original PR:

backport of #$ID

## Labels

When the backport pull request is merged, the 'needs backport' label can be removed from the original pull request.

## Internal bug referencing

When the bug has any other mentions in a different bug tracking system, please add a small reference to the body.

Tracker A: bug_number

## Milestones

You don't need to assign any milestone to the backport.

## Irregular backporting (Exceptions)

When there is no master pull request to cherry-pick from, please add a proper description in the PR body.
