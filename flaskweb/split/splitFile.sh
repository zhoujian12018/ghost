dir_name=$1
dir=/home/etl/mongqi/flaskweb/flaskweb/split/testfile/{dir_name}/
cd $dir
for file in `ls /home/etl/mongqi/flaskweb/flaskweb/split/testfile/{dir_name}/`;do
    echo '被执行文件名称:'$file
    hive -f /home/etl/mongqi/flaskweb/flaskweb/split/testfile/{dir_name}/$file
done
