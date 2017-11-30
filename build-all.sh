for dir in `find challenges -name "build.sh" | xargs -I{} dirname {}`; do 
    ( cd $dir; ./build.sh );
done
