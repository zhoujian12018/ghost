import os
from git.repo import Repo
from git.repo.fun import is_git_dir


class GitRepository(object):
    """
 git仓库管理
 """

    def __init__(self, local_path, repo_url, branch='master'):
        self.local_path = local_path
        self.repo_url = repo_url
        self.repo = None
        self.initial(repo_url, branch)

    def initial(self, repo_url, branch):
        """
  初始化git仓库
  :param repo_url:
  :param branch:
  :return:
  """
        if not os.path.exists(self.local_path):
            os.makedirs(self.local_path)
        Repo.clone_from(url=self.repo_url, to_path=self.local_path, branch='master')

    def execu():
        # ############## 2. pull最新代码 ##############
        local_path = os.path.join('NB')
        repo = Repo(local_path)
        repo.git.pull()
        # ############## 3. 获取所有分支 ##############
        local_path = os.path.join('NB')
        repo = Repo(local_path)
        branches = repo.remote().refs
        for item in branches:
         print(item.remote_head)
        # ############## 4. 获取所有版本 ##############
        local_path = os.path.join('NB')
        repo = Repo(local_path)
        for tag in repo.tags:
         print(tag.name)
        # ############## 5. 获取所有commit ##############
        import os
        from git.repo import Repo
        local_path = os.path.join('NB')
        repo = Repo(local_path)
        # 将所有提交记录结果格式成json格式字符串 方便后续反序列化操作
        commit_log = repo.git.log('--pretty={"commit":"%h","author":"%an","summary":"%s","date":"%cd"}', max_count=50,
               date='format:%Y-%m-%d %H:%M')
        log_list = commit_log.split("\n")
        real_log_list = [eval(item) for item in log_list]
        print(real_log_list)
        # ############## 6. 切换分支 ##############
        import os
        from git.repo import Repo
        local_path = os.path.join('NB')
        repo = Repo(local_path)
        before = repo.git.branch()
        print(before)
        repo.git.checkout('master')
        after = repo.git.branch()
        print(after)
        repo.git.reset('--hard', '854ead2e82dc73b634cbd5afcf1414f5b30e94a8')
        # ############## 7. 打包代码 ##############
        import os
        from git.repo import Repo
        local_path = os.path.join('NB')
        repo = Repo(local_path)
        with open(os.path.join('NB.tar'), 'wb') as fp:
         repo.archive(fp)
a = GitRepository('./gitRepo', 'http://10.2.10.22/bigdata/fmbank-bigdata-dw-hive.git')
