Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690657;
	b=jDW6QcYDYRGaLox940PX0sma93dzqkhmEu/DaB8ncGJCklL86lz/2o4PPxdOs5TA3bx+
	 tLueVuhzlpJYFJdNfqE2cCwRcI4mYD6b0k1I3Wei7wSrtT8oeXkX6QGeHe0X8iGjgXIv5
	 AgoZkVERA+LofX+9YZCIY3zcj05kY/lTTSOxQbsqGlFyuhb+mMfJQUNbEGXECjDIVyy2z
	 YxNF4EmAwVlY41CP7XlPdbt6LI+1gG0LCVPknrbVGn1dA3FpHdWtZe26b46Vd8G3h1LgR
	 gPU+jE8NjGxjBPajiND8H3MoX+egZ5Z4U8pPKjWKojL0I9HdjIYY5waxa95SZ9sdxXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690657;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EE+mP8ufhnwjiE7QhtLDQGtBahHpyf5TTTDxaw27U3w=;
	b=3z+B5lowzaBz8JE+hm0YwjxvsXh47arRTEZoXVB6GKXAfk86s+uaiEFgQ28sndTFdM88
	 IiZED9Yea175z9uV3s0EQucKvXXWepZzbnBqtKJMPrVdjkh2Ifvc1ulH8GxpPo/8f5QAN
	 wTI2/MWBbovGPpIf2yBkyR7vLf8ne3kDH7qnN0hQQIA5g6WMKtQPCja6IwZEAE5srRBUl
	 For5LIXcyO0ItIJXSEPFCak5av6xxv02UOrwKvTAa+vc9TzCdbX26bwPaPwI2Xvp2HlbJ
	 79fDc4IiAqnQemJ2zcCrs/8kpKmufDz2D/fGVQ8uuIm1Bui5F105SnRd/OSbsl9PnmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56838606A32F;
	Sat, 19 Dec 2026 14:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56838606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: c2b5fc42fbb811f19a56ed5b684f684d-20261219
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM, HR_SJ_PHRASE
	HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT, HR_TO_NAME
	IP_UNTRUSTED, SRC_UNTRUSTED, IP_LOWREP, SRC_LOWREP, SA_TRUSTED
	SA_EXISTED, SN_TRUSTED, SN_EXISTED, SPF_NOPASS, DKIM_NOPASS
	DMARC_NOPASS, UD_TRUSTED, CIE_BAD, CIE_GOOD, CIE_GOOD_SPF
	GTI_FG_BS, GTI_C_CI, GTI_FG_IT, GTI_RG_INFO, GTI_C_BU
	AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:ed27a6a7-f98e-42cb-87d0-3869dba7e19d,IP:10,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:5
X-CID-INFO: VERSION:1.3.19,REQID:ed27a6a7-f98e-42cb-87d0-3869dba7e19d,IP:10,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:5
X-CID-META: VersionHash:7db8b62,CLOUDID:90b6f36d2719a8d86ca0c9a1612ea689,BulkI
	D:261219223042Z1AVLBN2,BulkQuantity:0,SF:17|19|66|78|102|127|153|850|865|8
	98|915,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:99|1,File:nil,RT:nil,Bul
	k:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0
	,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: c2b5fc42fbb811f19a56ed5b684f684d-20261219
X-User: maguicai@kylinos.cn
Received: from localhost.localdomain [(106.47.123.78)] by mailgw.kylinos.cn
	(envelope-from <maguicai@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 770323482; Sat, 19 Dec 2026 22:30:38 +0800
From: Guicai Ma <maguicai@kylinos.cn>
To: Kees Cook <kees@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: Guicai Ma <maguicai@kylinos.cn>,
	Paul Moore <paul@paul-moore.com>,
	JunYoung Lee <ljyoung04@gmail.com>,
	linux-security-module@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] selftests/yama: test PR_SET_PTRACER across non-leader execve()
Date: Sat, 19 Dec 2026 09:30:35 -0500
Message-ID: <20261219143035.916827-1-maguicai@kylinos.cn>
X-Mailer: git-send-email 2.47.3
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

When a granted tracer calls execve() from a non-leader thread,
de_thread() moves the thread group's struct pid to the exec'ing thread
and retires the old leader.  With Yama tracking the tracer by struct
pid, the PR_SET_PTRACER exception stays active even after the old leader
is freed via RCU.

Add pr_set_ptracer_non_leader_exec to ptracer_test.c.  The granted
tracer re-execs /proc/self/exe from a non-leader thread and gives the
old leader's RCU teardown time to run (membarrier(MEMBARRIER_CMD_GLOBAL)
plus a short sleep so yama_task_free() has run on unfixed kernels), then
checks that direct and descendant attaches still succeed, an unrelated
tracer is still denied, and PR_SET_PTRACER(0) revokes the exception.

Move #include <pthread.h> below "kselftest_harness.h" so _GNU_SOURCE is
defined before system headers in standalone builds.

Suggested-by: Kees Cook <kees@kernel.org>
Signed-off-by: Guicai Ma <maguicai@kylinos.cn>
---
Applies on top of the selftests/yama series [1] and JunYoung Lee's
struct pid fix [2].  Tested on arm64 KVM (KASAN + lockdep, 10 rounds as
root and as nobody on SMP=2 and SMP=1):
pr_set_ptracer_non_leader_exec fails with -EPERM without [2] and passes
with it, with no kernel warnings.

[1] https://lore.kernel.org/all/20261125125944.1768182-1-maguicai@kylinos.cn/
[2] https://lore.kernel.org/all/20261119025918.86247-1-ljyoung04@gmail.com/

 tools/testing/selftests/yama/ptracer_test.c | 166 +++++++++++++++++++-
 1 file changed, 158 insertions(+), 8 deletions(-)

diff --git a/tools/testing/selftests/yama/ptracer_test.c b/tools/testing/selftests/yama/ptracer_test.c
index 25638c9629c44..173b428d18ebe 100644
--- a/tools/testing/selftests/yama/ptracer_test.c
+++ b/tools/testing/selftests/yama/ptracer_test.c
@@ -10,11 +10,13 @@
  * first command, and commands queue in the pipes, so no result depends
  * on child scheduling.
  */
-#include <pthread.h>
-
 #include "kselftest_harness.h"
 #include "common.h"
 
+#include <limits.h>
+#include <linux/membarrier.h>
+#include <pthread.h>
+
 /* Tracee commands: apply PR_SET_PTRACER with @arg, directly or from a
  * non-leader thread.
  */
@@ -23,12 +25,14 @@ enum {
 	TRACEE_PTRACER_THREAD,
 };
 
-/* Tracer commands: attach the tracee directly or through a forked
- * child, i.e. as a descendant of the tracer.
+/*
+ * Tracer commands: attach the tracee directly, through a forked child,
+ * or after calling execve() from a non-leader thread.
  */
 enum {
 	TRACER_ATTACH = 1,
 	TRACER_ATTACH_VIA_CHILD,
+	TRACER_EXEC_FROM_THREAD,
 };
 
 struct worker {
@@ -118,7 +122,65 @@ static void tracee_loop(int go, int res, pid_t target)
 
 /* ---- tracer worker ---- */
 
-/* The tracer: attach the tracee on request. */
+struct exec_thread_arg {
+	int go;
+	int res;
+	pid_t target;
+	int rc;
+};
+
+static void *tracer_exec_thread(void *data)
+{
+	struct exec_thread_arg *a = data;
+	char go_s[16], res_s[16], target_s[16];
+	char *const argv[] = {
+		"/proc/self/exe",
+		"--tracer",
+		go_s,
+		res_s,
+		target_s,
+		NULL,
+	};
+
+	if (syscall(__NR_gettid) == getpid()) {
+		a->rc = -EINVAL;
+		return NULL;
+	}
+
+	snprintf(go_s, sizeof(go_s), "%d", a->go);
+	snprintf(res_s, sizeof(res_s), "%d", a->res);
+	snprintf(target_s, sizeof(target_s), "%d", (int)a->target);
+
+	execve("/proc/self/exe", argv, environ);
+	a->rc = -errno;
+	return NULL;
+}
+
+/*
+ * Re-exec this binary from a non-leader thread so de_thread() moves
+ * the thread group's pid to the exec'ing thread and retires the old
+ * leader.  On success execve() does not return and the new image
+ * reports 0 on @res before re-entering tracer_loop().
+ */
+static int tracer_exec_from_thread(int go, int res, pid_t target)
+{
+	struct exec_thread_arg a = {
+		.go = go,
+		.res = res,
+		.target = target,
+		.rc = -EIO,
+	};
+	pthread_t th;
+	int rc;
+
+	rc = pthread_create(&th, NULL, tracer_exec_thread, &a);
+	if (rc)
+		return -rc;
+	pthread_join(th, NULL);
+	return a.rc;
+}
+
+/* The tracer: attach the tracee or re-exec on request. */
 static void tracer_loop(int go, int res, pid_t target)
 {
 	unsigned long arg;
@@ -129,13 +191,47 @@ static void tracer_loop(int go, int res, pid_t target)
 		if (read_full(go, &cmd, sizeof(cmd)) < 0 ||
 		    read_full(go, &arg, sizeof(arg)) < 0)
 			return;
-		rc = cmd == TRACER_ATTACH_VIA_CHILD ?
-			attach_via_child(target) : try_attach(target);
+		if (cmd == TRACER_ATTACH)
+			rc = try_attach(target);
+		else if (cmd == TRACER_ATTACH_VIA_CHILD)
+			rc = attach_via_child(target);
+		else if (cmd == TRACER_EXEC_FROM_THREAD)
+			rc = tracer_exec_from_thread(go, res, target);
+		else
+			return;
 		if (write_full(res, &rc, sizeof(rc)) < 0)
 			return;
 	}
 }
 
+static int parse_int(const char *s, int *out)
+{
+	char *end;
+	long val;
+
+	errno = 0;
+	val = strtol(s, &end, 10);
+	if (errno || end == s || *end != '\0' || val < 0 || val > INT_MAX)
+		return -EINVAL;
+	*out = (int)val;
+	return 0;
+}
+
+static int run_exec_tracer(const char *go_s, const char *res_s,
+			   const char *target_s)
+{
+	int go, res, target;
+	int rc = 0;
+
+	if (parse_int(go_s, &go) || parse_int(res_s, &res) ||
+	    parse_int(target_s, &target) || target <= 0)
+		return 1;
+	if (write_full(res, &rc, sizeof(rc)) < 0)
+		return 1;
+	tracer_loop(go, res, (pid_t)target);
+	return 0;
+}
+
 /* ---- worker spawn and control ---- */
 
 #define MAX_WORKERS 4
@@ -257,6 +353,12 @@ static int tracer_attach(struct worker *w, bool via_child)
 			TRACER_ATTACH, 0);
 }
 
+/* Re-exec the tracer from a non-leader thread. */
+static int tracer_exec_non_leader(struct worker *w)
+{
+	return worker_cmd(w, TRACER_EXEC_FROM_THREAD, 0);
+}
+
 /* Close every command pipe, then reap all workers. */
 static void workers_stop(struct worker_set *s)
 {
@@ -400,4 +502,52 @@ TEST_F(yama_relational, pr_set_ptracer_non_leader_thread)
 	workers_stop(&s);
 }
 
-TEST_HARNESS_MAIN
+TEST_F(yama_relational, pr_set_ptracer_non_leader_exec)
+{
+	struct worker_set s = {};
+	struct worker *tracee = &s.w[0];
+	struct worker *t1 = &s.w[1];
+	struct worker *t2 = &s.w[2];
+
+	if (self->skip)
+		SKIP(return, "%s", self->skip);
+
+	ASSERT_GE(fork_tracee(&s), 0);
+	ASSERT_GE(fork_tracer(&s, tracee->pid), 0);
+	ASSERT_GE(fork_tracer(&s, tracee->pid), 0);
+
+	/* Grant t1 and confirm it can attach before execve(). */
+	EXPECT_EQ(0, tracee_prctl(tracee, t1->pid, false));
+	EXPECT_EQ(0, tracer_attach(t1, false));
+
+	/*
+	 * Calling execve() from a non-leader thread retires the old
+	 * leader while moving the thread group's pid to the exec'ing
+	 * thread, so the PR_SET_PTRACER exception must stay active even
+	 * after delayed_put_task_struct() frees the old leader via RCU.
+	 *
+	 * MEMBARRIER_CMD_GLOBAL only requests synchronize_rcu() on SMP
+	 * (and is a no-op on UP or fails with nohz_full or without
+	 * CONFIG_MEMBARRIER), so also sleep briefly to give queued RCU
+	 * callbacks time to invoke yama_task_free() on unfixed kernels.
+	 */
+	ASSERT_EQ(0, tracer_exec_non_leader(t1));
+	(void)syscall(__NR_membarrier, MEMBARRIER_CMD_GLOBAL, 0, 0);
+	usleep(100000);
+	EXPECT_EQ(0, tracer_attach(t1, false));
+	EXPECT_EQ(0, tracer_attach(t1, true));
+	EXPECT_EQ(-EPERM, tracer_attach(t2, false));
+
+	/* Clearing revokes the surviving exception. */
+	EXPECT_EQ(0, tracee_prctl(tracee, 0, false));
+	EXPECT_EQ(-EPERM, tracer_attach(t1, false));
+
+	workers_stop(&s);
+}
+
+int main(int argc, char **argv)
+{
+	if (argc == 5 && strcmp(argv[1], "--tracer") == 0)
+		return run_exec_tracer(argv[2], argv[3], argv[4]);
+	return test_harness_run(argc, argv);
+}
-- 
2.47.3

