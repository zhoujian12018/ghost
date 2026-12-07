current_dir=`pwd`
dir_name=$1
tb_num=$2
dir=${current_dir}/split/testfile/${dir_name}
cd $dir
for file in `ls ${current_dir}/split/testfile/${dir_name}/`;do
    echo '被执行文件名称:'$file
    #hive -f ${current_dir}/split/testfile/${dir_name}/$file
    hive < ${current_dir}/split/testfile/${dir_name}/${file} > ${current_dir}/_log/${file}_log.out
    OK_num=`grep -c 'OK' ${current_dir}'/_log/'$file'_log.out'`
    exec_num=$[$OK_num/2]
    echo '执行结束，'${dir_name}'库共有'$tb_num'张表。''本次创建成功'$exec_num'张表'
done