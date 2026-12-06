Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575238;
	b=z15sLyERJV+nVAY7ayltU0MFHClCzGNhVZrS+TpRSA9BAbcX/cTnc+jL3xMbOxG0QP43
	 PLv1+/gVVolSoUmHA/dddiYyUlDu45Le57bGStPzJChKFB1giDWIsfF/voMMR4CV7eP7V
	 B/0JZBLXRvALnswsdQUjgzKb6cp716yKIacWRSPHkbGNADDhUfVae0EysJ2R3PTr9Z1fr
	 4OZLSpxAo1M0QEBIbUJFAhXwPc1IEftvdY70Y0mMPFRaz6vHXCuu7LBsc0jEOO5ElrS7v
	 HYeFplt1jD+sErd/17UG37huRA/4kCLMx3FesRjDl9TDopYSuGs8oRRl2MtbxycREyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575238;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=ATMcDiwr1mMG4vFWW36lIfeFlQxL9QSheWzjZF2YXy0=;
	b=PeGqQOcdFrIZS4e+34zxL93pU6oC+jM7ef6t665Ez/oV1bUUTC3LHgFVcvWkGDyKhjVh
	 MJQUZxoxVk7m9qYqNEcTxhtu49x6onHxyKNj6FzefaKnJtz/D6PFQpM7j0MxrJWRndcM7
	 i1goqtbFk75w9oQpqaWhIn2P2B4KAwZuD7UIo5UqpRpalhe0N2F3I/k+hoEWdk35r1D7C
	 cuoajKr2rt2xxs/Avg7w8sFBFlJehsrFCgx8ApHafntZfGHTyHXPTC/s1tNL/NMLkmCqu
	 uw0SH1c7L7xo1AirU65K6GlLTl1CXYTLwyPsBJnDGB6Iv0Fb2bM0pDBDuT36MOE+btQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fhak1KhC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15A07606A31F;
	Sun,  6 Dec 2026 16:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fhak1KhC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDAF41F0092B;
	Sun,  6 Dec 2026 16:40:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796575237;
	bh=ATMcDiwr1mMG4vFWW36lIfeFlQxL9QSheWzjZF2YXy0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Fhak1KhCwF6EPPsDIyo6CEXp7K+Df6HQU+btOPiLNo+lmvUWGz505gnLggQ4lyX2X
	 D3YdNogN5iLNPveIAHydkwGQOeoi9ugBYeowb9iQ5bjcqe4QiJA50+aDiS5KF8SP4t
	 0mLoYZFO2IHaIAtrnaghQaP/QX20QaRAPBAN8z2lvVB32DuK9HgIWFgdQ3yg5Q4GYc
	 mQ844aO9TJXJosrBCFmNohUhc5YE5/ERzwFDB++8NQ5OWrULFeF0zSGaE7lRaP9Grw
	 OHMQX5tlW4RI8BIybxTkwEY0JDwpB8u07t1W2tD9Mn2eirD5jfIGucn+JYkTto6S4v
	 m1LuNyCPMb9GQ==
Date: Sun, 6 Dec 2026 17:40:33 +0100
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
	=?utf-8?Q?G=C3=BCnther?= Noack <gnoack@google.com>, Lee Seong Hyeon <ihopenre@gmail.com>, 
	Oleg Nesterov <oleg@redhat.com>, linux-kernel@vger.kernel.org, 
	linux-security-module@vger.kernel.org
Subject: Re: [GIT PULL] Landlock fixes for v7.4-rc6
Message-ID: <20261206-mokieren-masken-perfekt-1a9ab67b7afc@brauner>
References: <20261203192223.1259240-1-mic@digikod.net>
 <CAHk-=wg23T4sgfm0EjH=TKBmfjJfJ-pLp6-fySwFRxNmPzZNhA@mail.gmail.com>
 <20261204.phoo5Ehaicoh@digikod.net>
 <CAHk-=wg2jo+Wvs407PPHTF_RuLh8_z8JhShT-fk33qDmCJ3GWQ@mail.gmail.com>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAHk-=wg2jo+Wvs407PPHTF_RuLh8_z8JhShT-fk33qDmCJ3GWQ@mail.gmail.com>

On Fri, Dec 04, 2026 at 10:49:19AM -0800, Linus Torvalds wrote:
> What I do *not* agree with is adding random LANDLOCK bits into the
> core signal handler flags, naming them for some incomprehensible
> landlock-only reason ("TSYNC"? WTF?) and updating them inside the
> landlock code.

Agreed.

> You rely on system call restart and if I read it right it seems to
> busy-loop in user space.
>
> Which is not acceptable *either* - now you're potentially just having
> livelocks with user space in any realtime scheduling situation.

Yep, I reproduced this. I think that's also an issue on mainline.

> I *do* agree that using exec_update_lock is *also* entirely broken,
> but two brokens do not make a whole.

Yes. I'm appending what I think would work. But I haven't given it too
much thought so ymmv:

                                mainline  this series
  root reads /proc/<pid>/stat   4.5s      <0.3ms
  TSYNC behind a 3s reader      spins 3s  0.2ms
  SCHED_FIFO loser              1s/round  sleeps
    fair server off             livelock  sleeps
  hung task reports             yes       no
  ptrace attach                 ok        ok
  debugger stopped a sibling    ok        ok
  sibling in seccomp(TSYNC)     ok        ok
  5000 threads, 64 callers      42-45s    2.4s

-- >8 --
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH RFC 0/2] landlock: serialize TSYNC without exec_update_lock

Landlock's TSYNC holds exec_update_lock for writing until every sibling
thread ran its task work. That can take forever and in the meantime
every reader of exec_update_lock blocks. The current implementation
is suboptimal and so are the other proposal as Linus pointed out.

So here's another option. The loser doesn't have to spin. TWA_SIGNAL
wakes TASK_INTERRUPTIBLE sleepers and signal_pending() reports
TIF_NOTIFY_SIGNAL. So the loser can sleep interruptibly and get kicked
out once to run the winner's task work and then go back to sleep until
the winner is done. That's no different from an execve() that gets
interrupted in prepare_bprm_creds().

The whole serialization mechanism doesn't need to be visible outside of
Landlock. The TSYNC operations in flight are tracked in a small
hashtable keyed by the signal_struct. The entry lives on the caller's
stack so there's nothing to allocate.

I looked at cred_guard_mutex as well. It works but ptrace_attach() takes
it. So strace -p and friends would wait for a TSYNC that may never
finish and a debugger that stopped one sibling before attaching to the
caller deadlocks. And seccomp takes it killably for its own TSYNC so a
sibling doing that would never run Landlock's task work. So no.

While looking at this I noticed that the siblings wait for the commit in
TASK_UNINTERRUPTIBLE. That trips the hung task detector as soon as a
sibling sits in vfork() for long enough. I'm fixing that too while at
it.

So I've testted this with lockdep and KASAN kernel agains
(1) mainline
(2) the other proposal
(3) a cred_guard_mutex variant

                                |    base     |    v3    | cred_guard_mutex |  This Series    |
--------------------------------|-------------|----------|------------------|-----------------|
 root's /proc/<pid>/stat,       |             |          |                  |                 |
 pidfd_getfd, process_vm_readv  | block 4.5 s | ≤0.3 ms  | ≤0.3 ms          | ≤0.3 ms         |
 during a 5 s TSYNC             |             |          |                  |                 |
--------------------------------|-------------|----------|------------------|-----------------|
 TSYNC while kcmp+userfaultfd   | spins, 2.7  | 0.1 ms   | 0.1 ms           | 0.1 ms          |
 holds the lock 3 s             | s CPU       |          |                  |                 |
--------------------------------|-------------|----------|------------------|-----------------|
 realtime loser, default fair   | ~950 ms     |          |                  |                 |
 server                         | spin per    | same     | sleeps           | sleeps          |
                                | round       |          |                  |                 |
--------------------------------|-------------|----------|------------------|-----------------|
 realtime loser, fair server    | livelock    | livelock | completes        | completes       |
 off                            |             |          |                  |                 |
--------------------------------|-------------|----------|------------------|-----------------|
 hung-task reports              | yes         | yes      | yes              | none            |
--------------------------------|-------------|----------|------------------|-----------------|
 debugger stopped a sibling,    | ok          | ok       | deadlock         | ok              |
 then attaches to the caller    |             |          |                  |                 |
--------------------------------|-------------|----------|------------------|-----------------|
 sibling already in seccomp     | ok          | ok       | deadlock 5/5     | ok              |
 TSYNC                          |             |          |                  |                 |
--------------------------------|-------------|----------|------------------|-----------------|
 5000 threads, 64 concurrent    | 42–45 s     | 46 s     | –                | 2.4 s           |
 callers                        |             |          |                  |                 |

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
Christian Brauner (2):
      landlock: don't sleep uninterruptibly in the TSYNC task work
      landlock: serialize TSYNC without exec_update_lock

 security/landlock/tsync.c | 92 +++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 85 insertions(+), 7 deletions(-)
---
base-commit: 5dff0c81e94cd72d52bdfbb6044462c1be10f8d0
change-id: 20261206-work-landlock-tsync-d2f45db3e76a

-- >8 --
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH RFC 1/2] landlock: don't sleep uninterruptibly in the TSYNC

Once a sibling prepared its credentials in restrict_one_thread() it
waits for the calling thread to tell it to commit or abort and it does
so in TASK_UNINTERRUPTIBLE. But the calling thread only gets there once
every other sibling prepared as well. A single sibling that sleeps in
vfork() keeps all of them waiting for as long as the vfork() child
likes.

The hung task detector reports TASK_UNINTERRUPTIBLE tasks that weren't
scheduled for hung_task_timeout_secs. So an unprivileged task can
produce hung task warnings at will and panic the machine if
kernel.hung_task_panic is set:

  INFO: task P-S1:183 blocked for more than 5 seconds.
  Call Trace:
   <TASK>
   __schedule+0x1694/0x4b10
   schedule+0xe0/0x2e0
   schedule_timeout+0x1ab/0x290
   wait_for_completion+0x199/0x3b0
   restrict_one_thread_callback+0x451/0xab0
   task_work_run+0x12c/0x240
   get_signal+0x1ab/0x1e80
   arch_do_signal_or_restart+0xc8/0x700
   exit_to_user_mode_loop+0xd8/0x560
   do_syscall_64+0x412/0x600
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

Wait killably instead. A fatal signal kills the calling thread as well
so the sibling can just abort its credentials and bail.

Fixes: 42fc7e6543f6 ("landlock: Multithreading support for landlock_restrict_self()")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 security/landlock/tsync.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/security/landlock/tsync.c b/security/landlock/tsync.c
index cfa73a2a67ca..06e033c78222 100644
--- a/security/landlock/tsync.c
+++ b/security/landlock/tsync.c
@@ -131,8 +131,15 @@ static void restrict_one_thread(struct tsync_shared_context *ctx)
 	/*
 	 * Wait for signal from calling thread that it's safe to read the
 	 * preparation error now and we are ready to commit (or abort).
+	 *
+	 * A sibling that doesn't get to run its task work holds this up for
+	 * as long as it likes, so don't sleep uninterruptibly.  A fatal signal
+	 * kills the calling thread as well, so just abort then.
 	 */
-	wait_for_completion(&ctx->ready_to_commit);
+	if (wait_for_completion_killable(&ctx->ready_to_commit)) {
+		abort_creds(cred);
+		goto out;
+	}
 
 	/* Abort the commit if any of the other threads had an error. */
 	err = atomic_read(&ctx->preparation_error);

-- 
2.53.0

-- >8 --
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH RFC 2/2] landlock: serialize TSYNC without exec_update_lock

Track the TSYNC operations in flight in a small hashtable keyed by the
signal_struct of the thread group. The entry lives on the caller's stack
so there's nothing to allocate and losers wait for it to go away with
wait_var_event_any_lock(). Nothing else ever waits on it.

Fixes: ff88df67dbf7 ("landlock: Serialize TSYNC thread restriction")
Reported-by: Lee Seong Hyeon <ihopenre@gmail.com>
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 security/landlock/tsync.c | 83 +++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 77 insertions(+), 6 deletions(-)

diff --git a/security/landlock/tsync.c b/security/landlock/tsync.c
index 06e033c78222..5f0190f7e870 100644
--- a/security/landlock/tsync.c
+++ b/security/landlock/tsync.c
@@ -10,13 +10,16 @@
 #include <linux/completion.h>
 #include <linux/cred.h>
 #include <linux/errno.h>
+#include <linux/hashtable.h>
 #include <linux/overflow.h>
 #include <linux/rcupdate.h>
 #include <linux/sched.h>
 #include <linux/sched/signal.h>
 #include <linux/sched/task.h>
 #include <linux/slab.h>
+#include <linux/spinlock.h>
 #include <linux/task_work.h>
+#include <linux/wait_bit.h>
 #include <uapi/linux/landlock.h>
 
 #include "cred.h"
@@ -486,6 +489,73 @@ static void cancel_tsync_works(const struct tsync_works *works,
 	}
 }
 
+/*
+ * TSYNC operations in progress, at most one per thread group.
+ *
+ * Each entry lives on the stack of the thread that runs the operation and
+ * is looked up by the signal_struct of its thread group.  Nothing outside of
+ * Landlock ever waits for an entry, so an operation that waits for its
+ * siblings indefinitely only stalls other TSYNC callers of its own thread
+ * group.
+ */
+struct tsync_op {
+	struct hlist_node node;
+	struct signal_struct *signal;
+};
+
+static DEFINE_SPINLOCK(tsync_ops_lock);
+static DEFINE_HASHTABLE(tsync_ops, 6);
+
+static bool tsync_op_busy(const struct signal_struct *signal)
+{
+	struct tsync_op *op;
+
+	lockdep_assert_held(&tsync_ops_lock);
+
+	hash_for_each_possible(tsync_ops, op, node, (unsigned long)signal)
+		if (op->signal == signal)
+			return true;
+
+	return false;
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
+static int tsync_op_begin(struct tsync_op *op)
+{
+	struct signal_struct *signal = current->signal;
+	int err;
+
+	spin_lock(&tsync_ops_lock);
+	err = wait_var_event_any_lock(signal, !tsync_op_busy(signal),
+				      &tsync_ops_lock, spin,
+				      TASK_INTERRUPTIBLE);
+	if (!err) {
+		op->signal = signal;
+		hash_add(tsync_ops, &op->node, (unsigned long)signal);
+	}
+	spin_unlock(&tsync_ops_lock);
+
+	return err ? -ERESTARTNOINTR : 0;
+}
+
+static void tsync_op_end(struct tsync_op *op)
+{
+	guard(spinlock)(&tsync_ops_lock);
+	hash_del(&op->node);
+	wake_up_var_locked(op->signal, &tsync_ops_lock);
+}
+
 /*
  * restrict_sibling_threads - enables a Landlock policy for all sibling threads
  */
@@ -494,6 +564,7 @@ int landlock_restrict_sibling_threads(const struct cred *old_cred,
 				      const u32 restrict_flags)
 {
 	int err;
+	struct tsync_op op;
 	struct tsync_shared_context shared_ctx;
 	struct tsync_works works = {};
 	size_t newly_discovered_threads;
@@ -513,12 +584,12 @@ int landlock_restrict_sibling_threads(const struct cred *old_cred,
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
@@ -641,6 +712,6 @@ int landlock_restrict_sibling_threads(const struct cred *old_cred,
 		wait_for_completion(&shared_ctx.all_finished);
 
 	tsync_works_release(&works);
-	up_write(&current->signal->exec_update_lock);
+	tsync_op_end(&op);
 	return atomic_read(&shared_ctx.preparation_error);
 }

-- 
2.53.0

