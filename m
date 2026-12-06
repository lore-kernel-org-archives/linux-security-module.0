Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597468;
	b=aTTcOg1zQcm/7SyseOWWSUUIfD4/+PIhCHIpccgNlO+mWXiMxqjLn6HTsa3fWlgKXaDP
	 oHXzxDcbotkIEdrO5Z3S5jRq6nuUU9NLn6YxsCjGRgzAHoEa+aI3sdq9chTPpIaJR11Ye
	 ffazmqIbw0I/Ym+LkUmc4HrW+sp66dx4nExN9Sy9NR2KNTEErTdZZN3MLPUIwtU3Cbx2K
	 eYILfM3F+JD5f5Zi8KMUh+n3acwcUOLSAgoX8qMp3YN2X7qL+KVPEDAr9YojNk2exUrcl
	 AcQ3fp9eFRyKJsP2YX0AmqaVUKnXTVJs6Mx7dhmGCTjondG9ouk17S+zEsqUzyuEMGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597468;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=B4nZY2Fs1QF9kqyugobL/Ouf2ahWr7hgNVcFvx9vHwA=;
	b=Hh1O5DNJAgrJtR14jaza4rlNKCzR7kwYHSK+2MPkOrMIjPe3UQFvJ0GzGYZdB5MsXKg2
	 krxFxKAvQ8miPcypclVESW/A2xmEWPsJ8qmuCOG88Slwt3HjBQGdchpavsc9SAAp7jqHp
	 ZAG9Hl2zQ2QeYCmiY61at8JEcpCMVyXlxzKTUCiNfAdLAdViInzHN33JLt0lL0WPeyP5p
	 zSpKMO760cD0ghUcbYZLtIxMwlbrzwDVbHpUsI8klZdYo1HXdru98vQVPe2HODUv73SBp
	 CA4RGkv5bu3cijYoA7F/npWWaoRNCkJwqePgvMW9purDT4yK/pfUDrF9QPDVOddnuyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lkAxHP6R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D265606A681;
	Sun,  6 Dec 2026 22:51:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lkAxHP6R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F24211F0092B;
	Sun,  6 Dec 2026 22:51:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597468;
	bh=B4nZY2Fs1QF9kqyugobL/Ouf2ahWr7hgNVcFvx9vHwA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lkAxHP6RhvJAJcatVg3WjieofBeRqg+F6IE+XfspB2ciLyd0QWAtTgEjiCUWZiV/o
	 1Xu+AODt/MfqkTZzpmBX0czdqwX67cDQT8zgSV3QExFAs9UMgUcxgCXlWm34PcgLah
	 jZAz6HHhfH+QDgLJcZFGsG7n1Vwe9buKyoj6Uoz9xLUrA2VQ947yYUWXQ4zeVUyvQa
	 86XCsqDKxkN8st0f+JnxLhxNH1jYWq0WtuHdoxwYbCfnPQThZCIF2yZIh05e8nnCBc
	 G6uEMpukamlo9yBLDNer+goYu9XC61yTZho4QXGLpCa1i/AiE0DKL7VsY5NCDNOVdl
	 Sej4LUidMohug==
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	stable@vger.kernel.org,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>,
	Oleg Nesterov <oleg@redhat.com>,
	linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 3/4] landlock: serialize TSYNC without exec_update_lock
Date: Sun,  6 Dec 2026 23:49:15 +0100
Message-ID: <20261206-parolen-sensation-taschen-9b59ca9aadd5@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206-work-landlock-tsync-v1-0-c735a72bbf27@kernel.org>
References: <20261206-work-landlock-tsync-v1-0-c735a72bbf27@kernel.org>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=9318; i=brauner@kernel.org; h=from:subject:message-id; bh=qqakpChfSZQNDT9qxGLKCu63A/RzCtWPKkOQuXGNrwU=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFeZv/p8NByWsece/YQQKDzalSkGr6qwUMLdDL Qp2hCXrny6JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxXmbwAKCRCOsFbVPuyx LQ/cD/9QMV+pVG71GLskVxgLindWxHm4xh5405wvJgvs9p2fD37+fSHhAuH51u+p9sxkxnO46gL 7DcWwiwguIHL9jpdCc0bmQbRxyO0DRTv95RPPkH+eg7WxBB62ilglcqW4eRlB0Kn28ec4aC1pMg I0J4EUjJrYqwhk3neqfel4z3WeIPs2PIvGS3IAON/aK7QQ8Sp/Xt4u9judp2tLTF6D+nuu9nmmB xC33oNS9lRQ130IqlSVUGiexvIhbU01sXl2fG92vJlKaHtE0uBE44tanGZw4GfcU3wLyXWjJbbc D5FA3obmtyM2QR7mKw2ATYbGLy65Pa1Ums/6If7Vr1s+bSzw2ZuQkx+jUTnAAnVtS2l+D+KAQYj ywdNmRGigijetMxRhrlCbuXRiFOaDeHIIOV9bqQHW+0isFFg4kqW7nP5FBtlfwRaYawUK2ftF3x kCZigkVbNzY8oYRbosCmIrdM4DHuKq/X6DvFRopDQJhkEsaRbiS8boLibZXLiqjuC/uJfVP2kA6 S+ZJqx3KOnKERrUs/NnMpx+5VcZQoqfo4rx0VEWn/UEG7cPBIrKuoTCyhPWyvuu+/vkDQjDORSc ctSzOvzEUGnuAV14SYS4jsU+5yEY3oLsYMefM1lCgrr1bIQ/Kecx96JXSFmR1V9sPt7YGytaMLl J54i/lH4U+
 VuWSA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

landlock_restrict_sibling_threads() write-locks exec_update_lock to
serialize TSYNC callers and holds it until every sibling ran its task
work. That can take forever. TWA_SIGNAL doesn't wake a TASK_KILLABLE
sleeper so a sibling that sleeps in vfork() only gets to it once its
child execs or exits. In the meantime every reader of exec_update_lock
blocks, mostly in D state: /proc/<pid>/{stat,io,syscall}, mm_access(),
pidfd_getfd(), kcmp() and so on. So an unprivileged task can hang
root's ps.

The loser of the trylock doesn't wait either. It restarts the system
call and if it has no task work to run it's right back. That's a busy
loop for as long as the lock is held, by the winner or by any reader.
And a realtime loser keeps the holder off the cpu until the fair server
lets it run. That's about a second of spinning per round or a livelock
if the fair server is off.

A loser doesn't need to spin though. TWA_SIGNAL wakes
TASK_INTERRUPTIBLE sleepers and signal_pending() reports
TIF_NOTIFY_SIGNAL. So it can just sleep interruptibly. When the winner
queues its task work the sleep is interrupted, the system call is
restarted after the task work ran, and the loser goes back to sleep
until the winner is done.

Nothing outside of Landlock needs to know about any of this. Track the
TSYNC operations in flight in a small hash table of waitqueues keyed by
the signal_struct of the thread group. An operation is an entry on its
waitqueue that never gets woken. It lives on the caller's stack so
there's nothing to allocate and losers sleep on the same waitqueue until
it goes away. Ending an operation only wakes up the losers of its own
thread group. Nothing else ever waits on it.

Fixes: ff88df67dbf7 ("landlock: Serialize TSYNC thread restriction")
Reported-by: Lee Seong Hyeon <ihopenre@gmail.com>
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 security/landlock/setup.c |   2 +
 security/landlock/tsync.c | 132 +++++++++++++++++++++++++++++++++++++++++++---
 security/landlock/tsync.h |   3 ++
 3 files changed, 131 insertions(+), 6 deletions(-)

diff --git a/security/landlock/setup.c b/security/landlock/setup.c
index 971419d663bb..8da8870a08e0 100644
--- a/security/landlock/setup.c
+++ b/security/landlock/setup.c
@@ -21,6 +21,7 @@
 #include "ns.h"
 #include "setup.h"
 #include "task.h"
+#include "tsync.h"
 
 bool landlock_initialized __ro_after_init = false;
 
@@ -73,6 +74,7 @@ static int __init landlock_init(void)
 	landlock_add_ns_hooks();
 	landlock_add_cap_hooks();
 	landlock_init_id();
+	landlock_init_tsync();
 	landlock_initialized = true;
 	pr_info("Up and running.\n");
 	return 0;
diff --git a/security/landlock/tsync.c b/security/landlock/tsync.c
index c2075f54aa00..1f4e38bcb8f0 100644
--- a/security/landlock/tsync.c
+++ b/security/landlock/tsync.c
@@ -5,18 +5,23 @@
  * Copyright © 2025 Google LLC
  */
 
+#include <linux/array_size.h>
 #include <linux/atomic.h>
 #include <linux/cleanup.h>
 #include <linux/completion.h>
 #include <linux/cred.h>
 #include <linux/errno.h>
+#include <linux/hash.h>
+#include <linux/init.h>
 #include <linux/overflow.h>
 #include <linux/rcupdate.h>
 #include <linux/sched.h>
 #include <linux/sched/signal.h>
 #include <linux/sched/task.h>
 #include <linux/slab.h>
+#include <linux/spinlock.h>
 #include <linux/task_work.h>
+#include <linux/wait.h>
 #include <uapi/linux/landlock.h>
 
 #include "cred.h"
@@ -486,6 +491,120 @@ static void cancel_tsync_works(const struct tsync_works *works,
 	}
 }
 
+/*
+ * TSYNC operations in progress, at most one per thread group.
+ *
+ * An operation is an entry on the waitqueue that the signal_struct of its
+ * thread group hashes to.  The entry lives on the stack of the thread that
+ * runs the operation and is never woken up.  Other TSYNC callers of the
+ * thread group sleep on the same waitqueue until the entry is gone.  Nothing
+ * outside of Landlock ever waits for an entry, so an operation that waits for
+ * its siblings indefinitely only stalls other TSYNC callers of its own thread
+ * group.
+ */
+#define TSYNC_WAIT_TABLE_BITS 6
+
+static wait_queue_head_t tsync_wait_table[1 << TSYNC_WAIT_TABLE_BITS];
+
+static wait_queue_head_t *tsync_waitqueue(const struct signal_struct *signal)
+{
+	return &tsync_wait_table[hash_ptr(signal, TSYNC_WAIT_TABLE_BITS)];
+}
+
+/* An operation in progress doesn't wait for anything. */
+static int tsync_op_wake_function(struct wait_queue_entry *wq_entry,
+				  unsigned int mode, int sync, void *key)
+{
+	return 0;
+}
+
+/* Only wake up the TSYNC callers of the thread group whose operation ended. */
+static int tsync_waiter_wake_function(struct wait_queue_entry *wq_entry,
+				      unsigned int mode, int sync, void *key)
+{
+	struct task_struct *waiter = wq_entry->private;
+
+	if (waiter->signal != key)
+		return 0;
+
+	return autoremove_wake_function(wq_entry, mode, sync, key);
+}
+
+static bool tsync_op_busy(wait_queue_head_t *wq_head,
+			  const struct signal_struct *signal)
+{
+	struct wait_queue_entry *wq_entry;
+
+	lockdep_assert_held(&wq_head->lock);
+
+	list_for_each_entry(wq_entry, &wq_head->head, entry) {
+		if (wq_entry->func == tsync_op_wake_function &&
+		    wq_entry->private == signal)
+			return true;
+	}
+
+	return false;
+}
+
+/* Sleep until the operation in progress of the thread group ended. */
+static int tsync_op_wait(wait_queue_head_t *wq_head,
+			 const struct signal_struct *signal)
+{
+	DEFINE_WAIT_FUNC(wait, tsync_waiter_wake_function);
+	int err;
+
+	do {
+		err = do_wait_intr(wq_head, &wait);
+	} while (!err && tsync_op_busy(wq_head, signal));
+	__remove_wait_queue(wq_head, &wait);
+	__set_current_state(TASK_RUNNING);
+
+	return err;
+}
+
+/*
+ * tsync_op_begin - start a TSYNC operation for the current thread group
+ *
+ * Sleep until no other TSYNC operation of the thread group is in progress.
+ * The other operation queues task work for us that we can only run on our
+ * way back to user space, so the sleep has to be interruptible: the
+ * TWA_SIGNAL notification wakes us up, the system call is restarted after
+ * the task work ran, and we come back here to wait for the other operation
+ * to end.
+ *
+ * Return: 0 on success, -ERESTARTNOINTR if a signal or task work is pending.
+ */
+static int tsync_op_begin(struct wait_queue_entry *op)
+{
+	struct signal_struct *signal = current->signal;
+	wait_queue_head_t *wq_head = tsync_waitqueue(signal);
+
+	init_waitqueue_func_entry(op, tsync_op_wake_function);
+	op->private = signal;
+
+	guard(spinlock)(&wq_head->lock);
+	if (tsync_op_busy(wq_head, signal) && tsync_op_wait(wq_head, signal))
+		return -ERESTARTNOINTR;
+
+	__add_wait_queue(wq_head, op);
+	return 0;
+}
+
+static void tsync_op_end(struct wait_queue_entry *op)
+{
+	wait_queue_head_t *wq_head = tsync_waitqueue(op->private);
+
+	guard(spinlock)(&wq_head->lock);
+	__remove_wait_queue(wq_head, op);
+	__wake_up_locked_key(wq_head, TASK_NORMAL, op->private);
+}
+
+void __init landlock_init_tsync(void)
+{
+	for (size_t i = 0; i < ARRAY_SIZE(tsync_wait_table); i++)
+		init_waitqueue_head(&tsync_wait_table[i]);
+}
+
 /*
  * restrict_sibling_threads - enables a Landlock policy for all sibling threads
  */
@@ -494,6 +613,7 @@ int landlock_restrict_sibling_threads(const struct cred *old_cred,
 				      const u32 restrict_flags)
 {
 	int err;
+	struct wait_queue_entry op;
 	struct tsync_shared_context shared_ctx;
 	struct tsync_works works = {};
 	size_t newly_discovered_threads;
@@ -513,12 +633,12 @@ int landlock_restrict_sibling_threads(const struct cred *old_cred,
 	/*
 	 * Serialize concurrent TSYNC operations to prevent deadlocks when
 	 * multiple threads call landlock_restrict_self() simultaneously.
-	 * If the lock is already held, we gracefully yield by restarting the
-	 * syscall. This allows the current thread to process pending
-	 * task_works before retrying.
+	 * If another operation is in progress, sleep until it is done and
+	 * restart the system call whenever we have to run its task work.
 	 */
-	if (!down_write_trylock(&current->signal->exec_update_lock))
-		return restart_syscall();
+	err = tsync_op_begin(&op);
+	if (err)
+		return err;
 
 	/*
 	 * We schedule a pseudo-signal task_work for each of the calling task's
@@ -645,6 +765,6 @@ int landlock_restrict_sibling_threads(const struct cred *old_cred,
 		wait_for_completion_state(&shared_ctx.all_finished, TASK_IDLE);
 
 	tsync_works_release(&works);
-	up_write(&current->signal->exec_update_lock);
+	tsync_op_end(&op);
 	return atomic_read(&shared_ctx.preparation_error);
 }
diff --git a/security/landlock/tsync.h b/security/landlock/tsync.h
index 2ae4f938ca00..f1d84b84951a 100644
--- a/security/landlock/tsync.h
+++ b/security/landlock/tsync.h
@@ -9,8 +9,11 @@
 #define _SECURITY_LANDLOCK_TSYNC_H
 
 #include <linux/cred.h>
+#include <linux/init.h>
 #include <linux/types.h>
 
+void __init landlock_init_tsync(void);
+
 int landlock_restrict_sibling_threads(const struct cred *old_cred,
 				      const struct cred *new_cred,
 				      u32 restrict_flags);

-- 
2.53.0

