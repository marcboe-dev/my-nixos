git log -1                                          see hash of last commit
git log --oneline                                   see log history in one line
git log --oneline -n 1                              see only last entry
git log --oneline --decorate --graph --parents      see graph, parent nodes etc. 

git cat-file -p <commit hash>                       see contents of commit

## Branches
git branch -d <branch-name>
git switch -c <my_new_branch>                       create a new branch and switch to it (-c create)

## Correcting commit-message
git commit --amend -m <commit-message>
