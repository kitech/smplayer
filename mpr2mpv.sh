# by kitech

argfile=/tmp/smplayer.txt
echo "$@" > $argfile

file=""
args=("--really-quiet" "yes")
caped=0
for arg in "$@"; do
	if [ $caped -eq 1 ]; then
		args+=($arg)
		caped=0
		echo "pushed $arg" >> $argfile
		continue
	fi
	if [ x"$arg" == x"-wid" ]; then
		args+=($arg)
		caped=1
	elif [ x"$arg" == x"-vo" ]; then
		args+=($arg)
		caped=1	
	fi 
	file=$arg
done
args+=($file)
echo "$file" >> $argfile

echo ${#args} >> $argfile
echo "${args[@]}" >> $argfile
echo ${#args} >> $argfile

exec mpv ${args[@]}
