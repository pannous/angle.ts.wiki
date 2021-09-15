git remote update;
git pull -s recursive -X theirs --allow-unrelated-histories; 
git mergetool
git pull angle master
git mergetool
gad *.md
git commit -a --allow-empty-message -m ''  
git push --all --recurse-submodules=on-demand  
git status 