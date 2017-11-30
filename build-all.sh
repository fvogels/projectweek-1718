for dir in `find -name "build.sh" | xargs -I{} dirname {}`; do
    echo $dir;
    ( cd $dir; ./build.sh );
done
