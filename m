Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181513;
	b=5VQTJnRVc/r9iOLG0T7I58MK8lTblYV2AzI27SRTwu4iIL1eRElKRT/xmZ5sz0Q33eZq
	 Me5PE5bGjmdVL3JhlJB+seyt/Jz5NPhQ8vP1B/0cXiMbXFh5s46ywsRePJBPOu/trQNuZ
	 1ZRFfuTFCOABdj+CDAL+66ZZD7e/wVelazEpuG27YWGCgPFmR6TWbngoL2D7HHzwWoUEs
	 pdrqTdOnWXIbFoZMO1cS05wfr+PHfUOJosgJvCkkUZOypDe1R1Htl0WQl9y/Jjx7/bSeo
	 v94eelWlu8hBxfy1ta/7MlYGXXyJvAg3aLRC/682RkDktKL34Kjxv/egt8X9EXVfQcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181513;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=uJhh97ru37MnJyuUjFE88+TLb3h4QJZvrCLJfYGvnGo=;
	b=k2//GlNRqbvWnxg6HfOCgwKCogxkq0VkgD8HzexMLhzBvPeP/3FfobpyZGESyq6o7K2X
	 XiXwbD6mJTM3iTtOUiAhjuD9rczzqtqlLgilulCJ23UQUrTU/YnpGWnA6TGa9ri3mvClC
	 LDua4ru0A5o3Am9GXfvFOUEyX9zTdh4wmzBX8B/kVGc1222EJxxMlJvCFBLWXkydAnXB1
	 dPV8G699SJCaxtPiLkTqlaCy8SyqyYQ75H/mioio6fdLOQavpHQ9gQUbND2SUKP45U26N
	 za7d80pU5nFbRYHVoK15gYV/kIgJx0YDNrdV5Ls7z+bktRqY3qfCKvFVrhftBCWAPrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZbUydeI1;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF68606A31D
	for <linux-security-module@vger.kernel.org>; Sun, 13 Dec 2026 17:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAF68606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZbUydeI1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=uJ
	hh97ru37MnJyuUjFE88+TLb3h4QJZvrCLJfYGvnGo=; b=ZbUydeI1hOD9MmQj3A
	+Ek644dS3C3BCkI/Uo7bWHKXvvAYn5riIuFf3ihuy48yNMlWgCI1yd7KZxxv/2/l
	pKRHmTycexZW53XhtflOoLOiNYCKAhjLwXvmFwXytddjN6V4lWg0x/XNiU9eGRHj
	LdJvL1IXyzAyywdV1AtG//U9g=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3P9cV0B5rRjXKOA--.51308S2;
	Mon, 14 Dec 2026 01:04:21 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: takedakn@nttdata.co.jp,
	penguin-kernel@I-love.SAKURA.ne.jp
Cc: paul@paul-moore.com,
	jmorris@namei.org,
	serge@hallyn.com,
	linux-security-module@vger.kernel.org
Subject: [PATCH] tomoyo: check execute policy for AT_EXECVE_CHECK
Date: Sun, 13 Dec 2026 17:04:21 +0000
Message-Id: <20261213170421.632134-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3P9cV0B5rRjXKOA--.51308S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxArW5XFW8KF1UWF45AF4DXFb_yoWrJw1xpa
	1xKFyUAw4UGFnFqrs8Ja1xuFy3K3yfCrZxu3s0qF1Fya4UXr4kKF1jgr4avF98Ary5ta4a
	yFW2vrZa93WDZa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jIq2NUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzxabqWse0BYBUAAA3J

TOMOYO checks file execute permission in bprm_check_security(), but the
AT_EXECVE_CHECK path returns after bprm_creds_for_exec() and never calls
bprm_check_security(). As a result, TOMOYO's execute policy is not applied
to check-only requests.

Evaluate TOMOYO's existing domain and execute checks from
bprm_creds_for_exec() for check-only requests. Do not commit a calculated
domain transition to the current task for a request that only checks
executability.

Fixes: a5874fde3c08 ("exec: Add a new AT_EXECVE_CHECK flag to execveat(2)")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: exact-HEAD baseline and fixed KASAN/KCOV bzImage builds and QEMU/KVM
        runs on 09a36f3815fa, including the in-tree
        samples/check-exec/inc.c interpreter. The baseline check-only call
        allowed a policy-denied script and the interpreter executed it; direct
        execve returned EPERM. The fixed kernel returned EPERM for the check
        and the interpreter did not run the script. Allowed controls passed.
        Both guests powered off cleanly. No privilege escalation or memory
        corruption is claimed. The patch passes strict checkpatch.
Reproduction material: https://gist.github.com/shaos26/9f85a3e670fb32f1cfb71b1a3edaeaee

 security/tomoyo/domain.c |  4 ++--
 security/tomoyo/tomoyo.c | 19 +++++++++++++------
 2 files changed, 15 insertions(+), 8 deletions(-)
diff --git a/security/tomoyo/domain.c b/security/tomoyo/domain.c
index eeaad421f15ba..4e61581b85dd8 100644
--- a/security/tomoyo/domain.c
+++ b/security/tomoyo/domain.c
@@ -875,8 +875,8 @@ int tomoyo_find_next_domain(struct linux_binprm *bprm)
  out:
 	if (!domain)
 		domain = old_domain;
-	/* Update reference count on "struct tomoyo_domain_info". */
-	{
+	/* Check-only requests must not commit a domain transition. */
+	if (!bprm->is_check) {
 		struct tomoyo_task *s = tomoyo_task(current);
 
 		s->old_domain_info = s->domain_info;
diff --git a/security/tomoyo/tomoyo.c b/security/tomoyo/tomoyo.c
index c66e02ed8ee3b..e9c7ab1da372f 100644
--- a/security/tomoyo/tomoyo.c
+++ b/security/tomoyo/tomoyo.c
@@ -62,25 +62,34 @@ static void tomoyo_bprm_committed_creds(const struct linux_binprm *bprm)
 	s->old_domain_info = NULL;
 }
 
-#ifndef CONFIG_SECURITY_TOMOYO_OMIT_USERSPACE_LOADER
 /**
  * tomoyo_bprm_creds_for_exec - Target for security_bprm_creds_for_exec().
  *
  * @bprm: Pointer to "struct linux_binprm".
  *
- * Returns 0.
+ * Returns 0 on success, negative value otherwise.
  */
 static int tomoyo_bprm_creds_for_exec(struct linux_binprm *bprm)
 {
+	int idx;
+	int err;
+
 	/*
 	 * Load policy if /sbin/tomoyo-init exists and /sbin/init is requested
 	 * for the first time.
 	 */
+#ifndef CONFIG_SECURITY_TOMOYO_OMIT_USERSPACE_LOADER
 	if (!tomoyo_policy_loaded)
 		tomoyo_load_policy(bprm->filename);
-	return 0;
-}
 #endif
+	if (!bprm->is_check)
+		return 0;
+
+	idx = tomoyo_read_lock();
+	err = tomoyo_find_next_domain(bprm);
+	tomoyo_read_unlock(idx);
+	return err;
+}
 
 /**
  * tomoyo_bprm_check_security - Target for security_bprm_check().
@@ -555,9 +564,7 @@ static struct security_hook_list tomoyo_hooks[] __ro_after_init = {
 	LSM_HOOK_INIT(bprm_committed_creds, tomoyo_bprm_committed_creds),
 	LSM_HOOK_INIT(task_alloc, tomoyo_task_alloc),
 	LSM_HOOK_INIT(task_free, tomoyo_task_free),
-#ifndef CONFIG_SECURITY_TOMOYO_OMIT_USERSPACE_LOADER
 	LSM_HOOK_INIT(bprm_creds_for_exec, tomoyo_bprm_creds_for_exec),
-#endif
 	LSM_HOOK_INIT(bprm_check_security, tomoyo_bprm_check_security),
 	LSM_HOOK_INIT(file_fcntl, tomoyo_file_fcntl),
 	LSM_HOOK_INIT(file_open, tomoyo_file_open),

