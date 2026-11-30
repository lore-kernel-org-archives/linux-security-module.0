Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.16.66.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049388;
	b=J1wuOqG9O8JSUOefjwZrxDJYCP7qdE0abpBWmjlJw7syc9HsjE8/EZvtdp4tUfD/PciH
	 xmUAerVKxH/q5KEoFU9aqzVSAwik2eybdr0mhBzFJB1NLolbSt3LgNDArAYMwaenctj24
	 hlxH+WrnH65MCA5Lc3Kd0qH2k7UDCqUF45rfaiD4Xtp3x/1O3GMuauEdflej586JMNgzX
	 3XRgOg0y4yEq/xfkpmVL+3mqkMdD/EU5sa4C81BxhUuiWRtRS778CwXFPjeoSBS1mHEe4
	 7I32auaVOFHrcG7lIA373Eao5c7+tKSu86+JvjdLJuMu4AkFzQhswFE1iUPTR4baqDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049388;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Infomaniak-Routing;
	bh=OtCbBr2RVc9z3gSuXNMdTm1J1JQ3dDnBiVIHcprotSE=;
	b=PGvGJPlwhg57m0krhy/0Gfm2/UwIIlAkRQbMuSLpOUyje3o7lecDw2rTD5GB6Giv3ELL
	 0hinvTwH6++9ngISXIoCWO0AOvtqWUcRkoENUPShuzTWXa1GvjpYv7RGsnQDn75no2JH8
	 6B0OOk469eMS0NlvsyWlOeEqmTp1O3m4ZB0xCD3skE8RdcYEhYK/l5gJ93afKM6gwP7fG
	 HEHEeFkvOgvk4U1B14NL/Pe3LQ1IsouTq1eWRShHJOpe5Qoy9L6haaQ2QXARG+4JGHqaa
	 tmmusbR3FOyvTFuC+8Ikw9d3IUvM19xSKU2UYd3iyLKo2x23tNcopNXFHEgVe6jCi2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=digikod.net;
	spf=pass smtp.mailfrom=digikod.net;
	dkim=pass header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b="H8JIM/ZM";
	arc=none smtp.remote-ip=84.16.66.171
Received: from smtp-42ab.mail.infomaniak.ch (smtp-42ab.mail.infomaniak.ch [84.16.66.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7418606A6A3
	for <linux-security-module@vger.kernel.org>; Mon, 30 Nov 2026 14:36:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7418606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=digikod.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=digikod.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=H8JIM/ZM
Received: from smtp-3-0000.mail.infomaniak.ch (smtp-3-0000.mail.infomaniak.ch [10.4.36.107])
	by smtp-4-3000 (Postfix) with ESMTPS id 4jdRR54wPNzJtC;
	Mon, 30 Nov 2026 15:36:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digikod.net;
	s=20191114; t=1796049377;
	bh=OtCbBr2RVc9z3gSuXNMdTm1J1JQ3dDnBiVIHcprotSE=;
	h=From:To:Cc:Subject:Date:From;
	b=H8JIM/ZMxk2r3SbCLZPD3/jhRhdTF5k2wpLX0jsd6qLx4dVoC4ea2ARfd1sjswOKr
	 RHfxSxUEVG+4t0p6L2dvxfR+RBL8ISz8cCv0gokAtFp4QIgWUABY9SRA4PwKJHHjTG
	 Rn7XsQKQQLDqOAaa1j17PHUvKDE99L8oFTDA8iYw=
Received: from unknown by smtp-3-0000.mail.infomaniak.ch (Postfix) with ESMTPA id 4jdRR31SV0z74Z;
	Mon, 30 Nov 2026 15:36:15 +0100 (CET)
From: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>
To: Christian Brauner <brauner@kernel.org>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>,
	Oleg Nesterov <oleg@redhat.com>,
	Tejun Heo <tj@kernel.org>
Cc: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Bart Van Assche <bvanassche@acm.org>,
	Cen Zhang <blbllhy@gmail.com>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack3000@gmail.com>,
	James Morris <jmorris@namei.org>,
	Jann Horn <jannh@google.com>,
	kernel test robot <lkp@intel.com>,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	Marco Elver <elver@google.com>,
	NeilBrown <neil@brown.name>,
	Nickolai Zeldovich <nickolai@csail.mit.edu>,
	Paul Moore <paul@paul-moore.com>,
	Peter Zijlstra <peterz@infradead.org>,
	"Serge E . Hallyn" <serge@hallyn.com>,
	Yihan Ding <dingyihan@uniontech.com>,
	linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] landlock: Do not hold exec_update_lock across the TSYNC wait
Date: Mon, 30 Nov 2026 15:36:02 +0100
Message-ID: <20261130143603.512171-1-mic@digikod.net>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Infomaniak-Routing: alpha

landlock_restrict_sibling_threads() write-locks
current->signal->exec_update_lock to serialize TSYNC callers, and holds
it until every sibling thread has run its task_work.  This wait is
unbounded: TWA_SIGNAL does not wake a TASK_KILLABLE sleeper, so a
sibling blocked as a vfork() parent runs it only once its child execs or
exits.

Meanwhile, readers of this lock block, mostly in D state:
/proc/<pid>/stat, mm_access(), pidfd_getfd(), kcmp(), perf_event_open(),
etc.  An unprivileged process can thus stall tools run by other users,
including root, such as ps and top.

Only a per-process "TSYNC in progress" marker is needed.  Use an unused
signal_struct.flags bit, protected by sighand->siglock, which is held
only to set or clear the marker.  A second caller still restarts the
syscall, and a cleanup class releases the marker on every return.

Like de_thread(), treat a group exit or an ongoing exec as a held
marker: a group exit may overwrite the flags, and both kill the other
threads, which the restart lets the caller handle.

Add KUnit tests for taking a free marker and for rejecting a held one.
A concurrent TSYNC caller cannot be started deterministically from user
space, but a KUnit thread has no sibling and can hold the marker itself.

Cc: Nickolai Zeldovich <nickolai@csail.mit.edu>
Cc: Tejun Heo <tj@kernel.org>
Cc: Yihan Ding <dingyihan@uniontech.com>
Cc: stable@vger.kernel.org
Reported-by: Lee Seong Hyeon <ihopenre@gmail.com>
Suggested-by: Lee Seong Hyeon <ihopenre@gmail.com>
Acked-by: Christian Brauner (Amutable) <brauner@kernel.org>
Acked-by: Günther Noack <gnoack@google.com>
Reviewed-by: Oleg Nesterov <oleg@redhat.com>
Fixes: ff88df67dbf7 ("landlock: Serialize TSYNC thread restriction")
Signed-off-by: Mickaël Salaün <mic@digikod.net>
---

Changes since v1:
https://patch.msgid.link/20261120151554.2651743-1-mic@digikod.net
- Resolve current->sighand in current_siglock() before passing the lock
  to the guards, including the KUnit guard. This fixes the Sparse
  address-space warnings reported by the kernel test robot:
  https://lore.kernel.org/oe-kbuild-all/20261123155122.GQ2URc4f-lkp@intel.com/
- Carry forward the Acked-by and Reviewed-by tags from v1.

Changes since the initial report from Lee Seong Hyeon:
- Rewrite the fix, storing the marker in an unused signal_struct.flags
  bit protected by sighand->siglock instead of adding a signal_struct
  field.
- Treat group exit and ongoing exec as a held marker, because group exit
  may overwrite the flags.
- Release the marker with a cleanup class.
- Clarify that not all readers wait in D state: perf_event_open() waits
  interruptibly.
- Add KUnit tests.
- Credit Lee Seong Hyeon with Reported-by and Suggested-by instead of
  authorship, because the implementation was rewritten.
---
 include/linux/sched/signal.h |   1 +
 security/landlock/tsync.c    | 140 +++++++++++++++++++++++++++++++----
 2 files changed, 128 insertions(+), 13 deletions(-)

diff --git a/include/linux/sched/signal.h b/include/linux/sched/signal.h
index 0adb51ab1542..f68bbaa3527a 100644
--- a/include/linux/sched/signal.h
+++ b/include/linux/sched/signal.h
@@ -262,6 +262,7 @@ struct signal_struct {
 #define SIGNAL_STOP_STOPPED	0x00000001 /* job control stop in effect */
 #define SIGNAL_STOP_CONTINUED	0x00000002 /* SIGCONT since WCONTINUED reap */
 #define SIGNAL_GROUP_EXIT	0x00000004 /* group exit in progress */
+#define SIGNAL_LANDLOCK_TSYNC	0x00000008 /* Landlock TSYNC in progress */
 /*
  * Pending notifications to parent.
  */
diff --git a/security/landlock/tsync.c b/security/landlock/tsync.c
index cfa73a2a67ca..6c6e28946c79 100644
--- a/security/landlock/tsync.c
+++ b/security/landlock/tsync.c
@@ -5,6 +5,7 @@
  * Copyright © 2025 Google LLC
  */
 
+#include <kunit/test.h>
 #include <linux/atomic.h>
 #include <linux/cleanup.h>
 #include <linux/completion.h>
@@ -479,6 +480,52 @@ static void cancel_tsync_works(const struct tsync_works *works,
 	}
 }
 
+static spinlock_t *current_siglock(void)
+{
+	/* Only the current task can replace its own sighand. */
+	return &rcu_dereference_protected(current->sighand, true)->siglock;
+}
+
+/*
+ * try_set_current_tsync_marker - mark the current thread group as under TSYNC
+ *
+ * Returns false if another TSYNC operation, group exit, or exec is in progress.
+ */
+static bool try_set_current_tsync_marker(void)
+{
+	struct signal_struct *const signal = current->signal;
+
+	guard(spinlock_irq)(current_siglock());
+
+	/*
+	 * Group-exit paths may replace all signal flags, including an active
+	 * marker.  Treat SIGNAL_GROUP_EXIT as a held marker to prevent another
+	 * TSYNC operation from starting during group teardown.
+	 *
+	 * Like de_thread(), also treat an ongoing exec as a group action in
+	 * progress.  de_thread() sets group_exec_task in the same siglock
+	 * critical section that sends SIGKILL to all other threads, including
+	 * current.  Instead of queuing task_work for exiting threads,
+	 * restart_syscall() lets current handle its pending SIGKILL.
+	 */
+	if ((signal->flags & (SIGNAL_GROUP_EXIT | SIGNAL_LANDLOCK_TSYNC)) ||
+	    signal->group_exec_task)
+		return false;
+
+	signal->flags |= SIGNAL_LANDLOCK_TSYNC;
+	return true;
+}
+
+static void clear_current_tsync_marker(void)
+{
+	guard(spinlock_irq)(current_siglock());
+
+	current->signal->flags &= ~SIGNAL_LANDLOCK_TSYNC;
+}
+
+DEFINE_CLASS(current_tsync_marker, bool, if (_T) clear_current_tsync_marker(),
+	     try_set_current_tsync_marker(), void)
+
 /*
  * restrict_sibling_threads - enables a Landlock policy for all sibling threads
  */
@@ -492,6 +539,19 @@ int landlock_restrict_sibling_threads(const struct cred *old_cred,
 	size_t newly_discovered_threads;
 	bool found_more_threads;
 
+	/*
+	 * Serialize concurrent TSYNC operations to prevent deadlocks when
+	 * multiple threads call landlock_restrict_self() simultaneously.  If
+	 * another operation got there first, gracefully yield by restarting the
+	 * syscall.  This allows the current thread to process pending
+	 * task_works before retrying.
+	 *
+	 * sighand->siglock protects only the marker, not the wait below.
+	 */
+	CLASS(current_tsync_marker, marker)();
+	if (!marker)
+		return restart_syscall();
+
 	atomic_set(&shared_ctx.preparation_error, 0);
 	init_completion(&shared_ctx.all_prepared);
 	init_completion(&shared_ctx.ready_to_commit);
@@ -503,16 +563,6 @@ int landlock_restrict_sibling_threads(const struct cred *old_cred,
 		(restrict_flags & LANDLOCK_RESTRICT_SELF_NO_NEW_PRIVS) ||
 		task_no_new_privs(current);
 
-	/*
-	 * Serialize concurrent TSYNC operations to prevent deadlocks when
-	 * multiple threads call landlock_restrict_self() simultaneously.
-	 * If the lock is already held, we gracefully yield by restarting the
-	 * syscall. This allows the current thread to process pending
-	 * task_works before retrying.
-	 */
-	if (!down_write_trylock(&current->signal->exec_update_lock))
-		return restart_syscall();
-
 	/*
 	 * We schedule a pseudo-signal task_work for each of the calling task's
 	 * sibling threads.  In the task work, each thread:
@@ -536,8 +586,9 @@ int landlock_restrict_sibling_threads(const struct cred *old_cred,
 	 * 5) signals that it's done altogether (barrier synchronization
 	 *    "all_finished")
 	 *
-	 * Unlike seccomp, which modifies sibling tasks directly, we do not
-	 * need to acquire the cred_guard_mutex and sighand->siglock:
+	 * Unlike seccomp, which modifies sibling tasks directly, we do not need
+	 * to hold the cred_guard_mutex or sighand->siglock around the thread
+	 * walk:
 	 *
 	 * - As in our case, all threads are themselves exchanging their own
 	 *   struct cred through the credentials API, no locks are needed for
@@ -634,6 +685,69 @@ int landlock_restrict_sibling_threads(const struct cred *old_cred,
 		wait_for_completion(&shared_ctx.all_finished);
 
 	tsync_works_release(&works);
-	up_write(&current->signal->exec_update_lock);
 	return atomic_read(&shared_ctx.preparation_error);
 }
+
+#ifdef CONFIG_SECURITY_LANDLOCK_KUNIT_TEST
+
+static bool is_current_tsync_marker_set(void)
+{
+	return current->signal->flags & SIGNAL_LANDLOCK_TSYNC;
+}
+
+static void test_tsync_marker_free(struct kunit *const test)
+{
+	const struct cred *const cred = current_cred();
+
+	KUNIT_ASSERT_TRUE(test, thread_group_empty(current));
+	KUNIT_ASSERT_FALSE(test, is_current_tsync_marker_set());
+
+	KUNIT_EXPECT_TRUE(test, try_set_current_tsync_marker());
+	KUNIT_EXPECT_TRUE(test, is_current_tsync_marker_set());
+	clear_current_tsync_marker();
+	KUNIT_EXPECT_FALSE(test, is_current_tsync_marker_set());
+
+	/* Takes and releases the marker. */
+	KUNIT_EXPECT_EQ(test, 0,
+			landlock_restrict_sibling_threads(cred, cred, 0));
+	KUNIT_EXPECT_FALSE(test, is_current_tsync_marker_set());
+}
+
+static void test_tsync_marker_held(struct kunit *const test)
+{
+	const struct cred *const cred = current_cred();
+
+	KUNIT_ASSERT_TRUE(test, thread_group_empty(current));
+	KUNIT_ASSERT_TRUE(test, try_set_current_tsync_marker());
+
+	KUNIT_EXPECT_FALSE(test, try_set_current_tsync_marker());
+	KUNIT_EXPECT_TRUE(test, is_current_tsync_marker_set());
+
+	/* Restarts without releasing the marker held by another caller. */
+	KUNIT_EXPECT_EQ(test, -ERESTARTNOINTR,
+			landlock_restrict_sibling_threads(cred, cred, 0));
+	KUNIT_EXPECT_TRUE(test, is_current_tsync_marker_set());
+
+	/* Clears TIF_SIGPENDING set by restart_syscall(). */
+	scoped_guard(spinlock_irq, current_siglock())
+		recalc_sigpending();
+
+	clear_current_tsync_marker();
+}
+
+static struct kunit_case test_cases[] = {
+	/* clang-format off */
+	KUNIT_CASE(test_tsync_marker_free),
+	KUNIT_CASE(test_tsync_marker_held),
+	{}
+	/* clang-format on */
+};
+
+static struct kunit_suite test_suite = {
+	.name = "landlock_tsync",
+	.test_cases = test_cases,
+};
+
+kunit_test_suite(test_suite);
+
+#endif /* CONFIG_SECURITY_LANDLOCK_KUNIT_TEST */

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.56.1

