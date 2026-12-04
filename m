Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796398737;
	b=jQNV/bHiqpDGmiuIgN7dNBc6U4fQzu6+VtDbqUIAk9/q29M0T2yfFyUf14uklkVPgnZO
	 vnew7N9Eo3d03Prxm/tkGBNpsVsjo/TqVukgCpfbeJKIShpBqMzxecBVIE8LqAmhZ2qBt
	 TpWqpr6VIeGGunl1twLsVujiXTcMXYSpoRz8PTCd2GOO3HxM1DacsYP9+Lw54fADCyrvv
	 ht3HjgHqpeBkAVdho2QeRG01f1XSfqgprTTEDgtSCiT60PjMfDJi6uYdVnwwWRsQi4RYn
	 4JaiuKFGQJl2PIb9qv29EJRUgF5022AYm1hXH3U+f4wKpYUKjo5vlAXKK7t4+slx+lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AVpQDumOqOaK6y4MffU8dEJVKcdeLHBiHvl9HllHEZM=;
	b=tr/+MhGuldOPNhRUh+g8zkrXwJ1fOxzoYlUcOp/umztV9bMS9dWcAQDxhpz8i+I7SgZx
	 Ga7up/uIveS75rVGpiKqQThxXi3zFGvs05JPRaUMreYFRznBzlfEaX4nLsz1s1CsjAC2D
	 tneZn2TtlcY0KOjMd2QL+Djjt8Q5gGTJOPHi/QWXFsgsPRUhiYvlHw9XKsLn7DuAt/+e6
	 11e2Ht0n5pdsshr+cYvX70LwEit5RfGC82L0FmvA7K5LbRrfa5qCDbWtoTcmFLat5z6l6
	 BbMWFTF28D3Gq7d8qpLEC8yc2bmc9n1L9Xc2AgaHBo36CsOOvh7q3xHzN7m8v3TPnwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jttHHATV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7835606A681
	for <linux-security-module@vger.kernel.org>; Fri,  4 Dec 2026 15:38:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7835606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jttHHATV
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so1561576a12.0
        for <linux-security-module@vger.kernel.org>; Fri, 04 Dec 2026 07:38:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796398735; cv=none;
        d=google.com; s=arc-20260327;
        b=EvBbphJXRhMXA2VsOBVwDSLVb6yBvfMOHvfsduEZBrekanV2p27hlLl28WhXiHaL7L
         W1CfqGPAarB/cg6aExBmQEOGsPwzwOYqfxHCxwxhm2GY2lpsCsc7YU3muO0ffnyCvpvn
         ALA5fWg8YsW9JrrlHoNw5QvCBDNJl5qAgyYSP+CxVeJkA6Qd9KzrVaUOxRugH6decQ+2
         iOLnI8cN81UJyaIY7c4jAL/fO1mD2ilwIKcND5kf14BAHfQWcMQ7TcpYSx77Tv4PVdFU
         pECqEvw+M/1AFKtx3tLR/IDDSr0JQXTcHvR44gCe43ljeej/iLJn174jP9q7RNm16Jqo
         uydw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AVpQDumOqOaK6y4MffU8dEJVKcdeLHBiHvl9HllHEZM=;
        fh=wZ0cYjaKqsp2tDRNF1CT9XW2+WsPKGbaV2KQGbekUPo=;
        b=eSYA9OD9wkjk3AVxt2WLlsci1UrJl7obDx0Bp+xUUdxM8KsUBkHlnTti3uYmMbpDcP
         3N8U0r6JUur2yBcF1uEMzCk3Ex2T0DqbE24knNU3XgzAQSdQ3Y+jkHRM8zX5/n7wd4Id
         IffAssMP5Ms1B4JXLlGoZXjqDPiKfmpnXEKomOe7+bpCQQLLlcP1N1Vnw92QxtP4IlFn
         quTxNwbCOV+eAVFxImjQl6pVa/lURh2N2p0mTHqW1jR6+g8e/4B/pdtIiSv+64GouuLP
         GwpMmi3vPP7gySPIairMkF4QzFhqEHr2HLX93bhAEIkXmsp6nALz5YtirbOuJXPJ7hG/
         PGaw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398735; x=1797003535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AVpQDumOqOaK6y4MffU8dEJVKcdeLHBiHvl9HllHEZM=;
        b=jttHHATVhAy2YkPLVVa/zANKDn8QRISKcacVgnrtcnQ24/v3zbo0dbwSva1c5a6POx
         H+N4qgEDdyEYmFW9kO55B7mHC+BddwCzWl3eAF4avlYS4CmSdX/+9RegBfsbV4MJaYhs
         AAGoz6Za+7agvvtN5yXtfG2rrFTVtvB3cn9Ga0vc9A/XD3jCihx/Bzs2jk9qep9MWiAZ
         w0HPe8D6bT9H4sCZySFb6eNxuPSGFsdGgxsucYKcjIV+kFxaY6ZKw4+ycn8wMDasuBPh
         hrU3sflqlPboFF3wLW6wYKlX3JYr3EPb+ttXggOyDo7HGl8/hrJrt7EUxp4QkEAozt/N
         iqVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398735; x=1797003535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AVpQDumOqOaK6y4MffU8dEJVKcdeLHBiHvl9HllHEZM=;
        b=AFtwaT/xqAsDyGyY2YcVk96xCMrsEClZTTfcZIjB23qr3t1niGNpqR15k69o7RFDy/
         2C+VoGEFhPUw1LW7QFRTwATyMyTzZjU8lEo4VH4NA4fFrF/TMQvLbt2E3nd0mjyMMGkI
         EnW6ZZbapzvyfbvl0lCt+7z5J4WYt8J9vAnW1Wb5lAVLgLN+CV1NRoWvhxIJAjOuZnbL
         PUtEo4yNsTuo7oXfd910eOVX0MnCYnhIKIh/NnoM9vfkUMMgJbcgw/OwBgvtRMMVPe57
         VgNdhWmMD5CjbGAknAU2ed5gU8cbIbu+0+Jchmlctn6n/DlVMdovUghinqQjrVXWIyem
         O50w==
X-Forwarded-Encrypted: i=1; AL+hErHwdAUeccDZyp9QzNq/LL/L3JNJQeJeIYf11NVjZ5Q6CfybgFiWBNaFEiYX6LaZXsvnTMRFYlhoKtZWrU8ulbO7uWf6xc4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5FTJ5XTR7XCBc9if9k51EIKiwfjnS4+6aLinkKB0FG3HBN/Yi
	u8VEAeky7GHcsnFwnIK4H4JGEQeFcCPczg45ukrWZUhiIuGnMeyw0rrpx51gKdxLEWHulVRUtgT
	7n78xwGvVxXU7kfwxEs5mfsLj9D4QyvE=
X-Gm-Gg: AZFdTZd0ZNl+XdKcGbCqzjG+o63i7l1a7ysovWj9IxhTizbvaTR1Lp+ToJMsCpxEPDT
	5RWIRt9SsLZCv6YWiN6MWXM+Yy9MrZDIQycR+tygmUSkkbYgYTrKFuhEPh7/Zv6vhM1wqoJOkSj
	sEcB7hJarlhkago2MRBe3s02lvH9tgQXZULVjqRFkgVTkZEAqEoCBkX7KOivnOhpuZQzG4VCMdO
	Hihp4OLJgc/wr201YnXr6CAH6OWPsXZyDXg4npummgqH3+iS/t8CDfufMs5BqwLV5l6bBOykfSz
	MzC2Ay/BLoJ0SAebneAQpyifPo9XJV0kTjEwGS4oF+PCuteJ9kbgPCiw4MyQlCW632K3a0on9mB
	YIhcHA9KaZ5wvw1hAFJFLxFDDIiLP4woGmXzFdPwrmIGMskAYppS7TFdOuLc57Y2ooAt0okPOhc
	vZLWPYJxDxd0ucNdZ7M8n7gSGOfZlAK/uuxxjwviaSA1Qlga2rJClZymJyg0xYegSsadrey+o=
X-Received: by 2002:a05:6402:13d3:b0:6ba:a614:2fa6 with SMTP id
 4fb4d7f45d1cf-6bcc2260f48mr1557724a12.43.1796398734908; Fri, 04 Dec 2026
 07:38:54 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204111754.1452982-1-mic@digikod.net>
In-Reply-To: <20261204111754.1452982-1-mic@digikod.net>
From: =?UTF-8?B?7J207ISx7ZiE?= <ihopenre@gmail.com>
Date: Fri, 4 Dec 2026 22:38:36 +0700
X-Gm-Features: Aa3M54pHkgxfbTXraGkGihv6pZc0v8IiW9gTrlVlVqQqfl990ax99n-ooa_FFcA
Message-ID: <CANTrAmxySK2JfaB9uBLQxg7r8NgnJjCV-5G+ZFhNQq8y2mYt6w@mail.gmail.com>
Subject: Re: [PATCH v3] landlock: Do not hold exec_update_lock across the
 TSYNC wait
To: mic@digikod.net
Cc: brauner@kernel.org, gnoack@google.com, torvalds@linux-foundation.org, 
	oleg@redhat.com, tj@kernel.org, bvanassche@acm.org, blbllhy@gmail.com, 
	gnoack3000@gmail.com, jmorris@namei.org, jannh@google.com, lkp@intel.com, 
	elver@google.com, neil@brown.name, nickolai@csail.mit.edu, 
	paul@paul-moore.com, peterz@infradead.org, serge@hallyn.com, 
	dingyihan@uniontech.com, linux-kernel@vger.kernel.org, 
	linux-security-module@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

(Resending as plain text, the lists rejected my earlier reply for its
HTML part. Sorry for the duplicate.)

Hi Micka=C3=ABl,

I applied v3 on top of mainline 20eef29b7c84 and ran my original
reproducer again (x86_64, KASAN, 2 CPUs under QEMU/KVM). The uid 1000
process calls landlock_restrict_self(TSYNC) while a sibling is stuck on
the parent side of vfork(), and root reads its /proc files during the
wait.

Unpatched, /proc/<pid>/stat, io and syscall block in
down_read_killable() until the vfork child exits. With v3 all of them
return right away while TSYNC is still waiting, landlock_restrict_self()
returns 0 once the vfork child exits, and there are no KASAN or WARN
splats:

[poc] while TSYNC waits:
[poc] read /proc/149/stat: returned (exit 0)
[poc] read /proc/149/io: returned (exit 0)
[poc] read /proc/149/syscall: returned (exit 0)
[poc] read /proc/149/status: returned (exit 0)
[poc] read /proc/149/cmdline: returned (exit 0)
[poc] landlock_restrict_self returned 0 (ok)

The new landlock_tsync KUnit suite passes too (3/3: marker_free,
marker_held, cred_sync_irqsave), along with the other Landlock KUnit
suites.

Tested-by: Lee Seong Hyeon <ihopenre@gmail.com>

Thanks,
Lee Seong Hyeon

On Fri, Dec 04, 2026 06:18 PM, Micka=C3=ABl Sala=C3=BCn <mic@digikod.net> w=
rote:
>
> landlock_restrict_sibling_threads() write-locks
> current->signal->exec_update_lock to serialize TSYNC callers and holds
> it until every sibling has run its task work. That wait is unbounded.
> Readers of the lock, including procfs and process inspection tools, can
> therefore stall on an unrelated task's Landlock operation.
>
> Reserve the thread group for a cross-thread credential update instead.
> A bit in signal_struct.flags has the right sharing and lifetime without
> growing the structure or allocating memory. A separate table would need
> per-operation storage and synchronization. The signal code takes
> sighand->siglock only to check or update the reservation, preserves IRQ
> state, and rejects acquisition during group exit or exec teardown.
>
> Unlike seccomp, which updates sibling filter state directly, Landlock
> waits for siblings to update their own credentials. A competing caller
> must restart rather than block so it can run the winner's task work.
> Landlock keeps that restart protocol and the guard releases only a
> successful reservation. No other credential path changes.
>
> Exercise the guard in KUnit, including release on success, preserving a
> held reservation when Landlock restarts, and IRQ-state preservation.
>
> Cc: Christian Brauner <brauner@kernel.org>
> Cc: G=C3=BCnther Noack <gnoack@google.com>
> Cc: Nickolai Zeldovich <nickolai@csail.mit.edu>
> Cc: Oleg Nesterov <oleg@redhat.com>
> Cc: Tejun Heo <tj@kernel.org>
> Cc: Yihan Ding <dingyihan@uniontech.com>
> Cc: stable@vger.kernel.org
> Reported-by: Lee Seong Hyeon <ihopenre@gmail.com>
> Fixes: ff88df67dbf7 ("landlock: Serialize TSYNC thread restriction")
> Signed-off-by: Micka=C3=ABl Sala=C3=BCn <mic@digikod.net>
> ---
>
> Changes since v2:
> https://patch.msgid.link/20261130143603.512171-1-mic@digikod.net
> - Move ownership of the reservation to the signal core after the pull
>   request discussion. Use a scoped SIGNAL_CRED_SYNC guard and keep the
>   Landlock restart protocol unchanged:
>   https://patch.msgid.link/CAHk-%3Dwg23T4sgfm0EjH%3DTKBmfjJfJ-pLp6-fySwFR=
xNmPzZNhA%40mail.gmail.com
> - Use spinlock_irqsave to preserve the caller's IRQ state on acquisition
>   and release. Test preservation with IRQs initially disabled and use
>   the guard rather than reading the bit directly.
> - Convert the v2 Acked-by and Reviewed-by tags to Cc for fresh review of
>   the core interface.
>
> Changes since v1:
> https://patch.msgid.link/20261120151554.2651743-1-mic@digikod.net
> - Resolve current->sighand in current_siglock() before passing the lock
>   to the guards, including the KUnit guard. This fixes the Sparse
>   address-space warnings reported by the kernel test robot:
>   https://lore.kernel.org/oe-kbuild-all/20261123155122.GQ2URc4f-lkp@intel=
.com/
> - Carry forward the Acked-by and Reviewed-by tags from v1.
>
> Changes since the initial report from Lee Seong Hyeon:
> - Rewrite the fix, storing the marker in an unused signal_struct.flags
>   bit protected by sighand->siglock instead of adding a signal_struct
>   field.
> - Treat group exit and ongoing exec as a held marker, because group exit
>   may overwrite the flags.
> - Release the marker with a cleanup class.
> - Clarify that not all readers wait in D state: perf_event_open() waits
>   interruptibly.
> - Add KUnit tests.
> - Credit Lee Seong Hyeon with Reported-by instead of authorship, because
>   the implementation was rewritten.
> ---
>  include/linux/sched/signal.h |  11 ++++
>  kernel/signal.c              |  47 ++++++++++++++
>  security/landlock/tsync.c    | 120 +++++++++++++++++++++++++++++++----
>  3 files changed, 165 insertions(+), 13 deletions(-)
>
> diff --git a/include/linux/sched/signal.h b/include/linux/sched/signal.h
> index 0adb51ab1542..28d1ae73dcf6 100644
> --- a/include/linux/sched/signal.h
> +++ b/include/linux/sched/signal.h
> @@ -262,6 +262,7 @@ struct signal_struct {
>  #define SIGNAL_STOP_STOPPED    0x00000001 /* job control stop in effect =
*/
>  #define SIGNAL_STOP_CONTINUED  0x00000002 /* SIGCONT since WCONTINUED re=
ap */
>  #define SIGNAL_GROUP_EXIT      0x00000004 /* group exit in progress */
> +#define SIGNAL_CRED_SYNC       0x00000008 /* group credential sync in pr=
ogress */
>  /*
>   * Pending notifications to parent.
>   */
> @@ -281,6 +282,16 @@ static inline void signal_set_stop_flags(struct sign=
al_struct *sig,
>         sig->flags =3D (sig->flags & ~SIGNAL_STOP_MASK) | flags;
>  }
>
> +/*
> + * Use ACQUIRE(task_cred_sync, ...) and check ACQUIRE_ERR() before proce=
eding.
> + * Do not copy or transfer the guard: acquire and release in the same ta=
sk's
> + * scope, and do not hold it across a non-returning path such as do_exit=
().
> + */
> +typedef bool class_task_cred_sync_t;
> +__must_check class_task_cred_sync_t class_task_cred_sync_constructor(voi=
d);
> +void class_task_cred_sync_destructor(class_task_cred_sync_t *acquired);
> +DEFINE_CLASS_IS_COND_GUARD(task_cred_sync);
> +
>  extern void flush_signals(struct task_struct *);
>  extern void ignore_signals(struct task_struct *);
>  extern void flush_signal_handlers(struct task_struct *, int force_defaul=
t);
> diff --git a/kernel/signal.c b/kernel/signal.c
> index dd770e68faee..ae93766a74cb 100644
> --- a/kernel/signal.c
> +++ b/kernel/signal.c
> @@ -3196,6 +3196,53 @@ static void retarget_shared_pending(struct task_st=
ruct *tsk, sigset_t *which)
>         }
>  }
>
> +static spinlock_t *current_siglock(void)
> +{
> +       /* Only the current task can replace its own sighand. */
> +       return &rcu_dereference_protected(current->sighand, true)->sigloc=
k;
> +}
> +
> +/**
> + * class_task_cred_sync_constructor - Reserve the current thread group
> + *
> + * The reservation serializes only users of this guard. The caller must
> + * allow siblings to make progress if acquisition fails. No lock is held
> + * on return, and the caller's IRQ state is preserved.
> + *
> + * Context: Task context, subject to the usual spinlock_t rules.
> + * Return: true on success, false if a reservation, group exit, or exec
> + * teardown is in progress.
> + */
> +class_task_cred_sync_t class_task_cred_sync_constructor(void)
> +{
> +       struct signal_struct *sig =3D current->signal;
> +
> +       guard(spinlock_irqsave)(current_siglock());
> +
> +       /*
> +        * Group exit may replace the whole flags word. Both group exit a=
nd
> +        * exec teardown kill siblings under siglock; do not start a new
> +        * credential sync in either case.
> +        */
> +       if ((sig->flags & (SIGNAL_GROUP_EXIT | SIGNAL_CRED_SYNC)) ||
> +           sig->group_exec_task)
> +               return false;
> +
> +       sig->flags |=3D SIGNAL_CRED_SYNC;
> +       return true;
> +}
> +
> +void class_task_cred_sync_destructor(class_task_cred_sync_t *acquired)
> +{
> +       if (!*acquired)
> +               return;
> +       *acquired =3D false;
> +
> +       guard(spinlock_irqsave)(current_siglock());
> +
> +       current->signal->flags &=3D ~SIGNAL_CRED_SYNC;
> +}
> +
>  void exit_signals(struct task_struct *tsk)
>  {
>         LIST_HEAD(sigq_list);
> diff --git a/security/landlock/tsync.c b/security/landlock/tsync.c
> index cfa73a2a67ca..75b0fda81c8a 100644
> --- a/security/landlock/tsync.c
> +++ b/security/landlock/tsync.c
> @@ -5,6 +5,7 @@
>   * Copyright =C2=A9 2025 Google LLC
>   */
>
> +#include <kunit/test.h>
>  #include <linux/atomic.h>
>  #include <linux/cleanup.h>
>  #include <linux/completion.h>
> @@ -492,6 +493,19 @@ int landlock_restrict_sibling_threads(const struct c=
red *old_cred,
>         size_t newly_discovered_threads;
>         bool found_more_threads;
>
> +       /*
> +        * Serialize concurrent TSYNC operations to prevent deadlocks whe=
n
> +        * multiple threads call landlock_restrict_self() simultaneously.=
  If
> +        * another operation got there first, gracefully yield by restart=
ing the
> +        * syscall.  This allows the current thread to process pending
> +        * task_works before retrying.
> +        *
> +        * The core reservation does not hold a lock across the wait belo=
w.
> +        */
> +       ACQUIRE(task_cred_sync, reservation)();
> +       if (ACQUIRE_ERR(task_cred_sync, &reservation))
> +               return restart_syscall();
> +
>         atomic_set(&shared_ctx.preparation_error, 0);
>         init_completion(&shared_ctx.all_prepared);
>         init_completion(&shared_ctx.ready_to_commit);
> @@ -503,16 +517,6 @@ int landlock_restrict_sibling_threads(const struct c=
red *old_cred,
>                 (restrict_flags & LANDLOCK_RESTRICT_SELF_NO_NEW_PRIVS) ||
>                 task_no_new_privs(current);
>
> -       /*
> -        * Serialize concurrent TSYNC operations to prevent deadlocks whe=
n
> -        * multiple threads call landlock_restrict_self() simultaneously.
> -        * If the lock is already held, we gracefully yield by restarting=
 the
> -        * syscall. This allows the current thread to process pending
> -        * task_works before retrying.
> -        */
> -       if (!down_write_trylock(&current->signal->exec_update_lock))
> -               return restart_syscall();
> -
>         /*
>          * We schedule a pseudo-signal task_work for each of the calling =
task's
>          * sibling threads.  In the task work, each thread:
> @@ -536,8 +540,9 @@ int landlock_restrict_sibling_threads(const struct cr=
ed *old_cred,
>          * 5) signals that it's done altogether (barrier synchronization
>          *    "all_finished")
>          *
> -        * Unlike seccomp, which modifies sibling tasks directly, we do n=
ot
> -        * need to acquire the cred_guard_mutex and sighand->siglock:
> +        * Unlike seccomp, which modifies sibling tasks directly, we do n=
ot need
> +        * to hold the cred_guard_mutex or sighand->siglock around the th=
read
> +        * walk:
>          *
>          * - As in our case, all threads are themselves exchanging their =
own
>          *   struct cred through the credentials API, no locks are needed=
 for
> @@ -634,6 +639,95 @@ int landlock_restrict_sibling_threads(const struct c=
red *old_cred,
>                 wait_for_completion(&shared_ctx.all_finished);
>
>         tsync_works_release(&works);
> -       up_write(&current->signal->exec_update_lock);
>         return atomic_read(&shared_ctx.preparation_error);
>  }
> +
> +#ifdef CONFIG_SECURITY_LANDLOCK_KUNIT_TEST
> +
> +static int try_test_cred_sync(void)
> +{
> +       ACQUIRE(task_cred_sync, reservation)();
> +       return ACQUIRE_ERR(task_cred_sync, &reservation);
> +}
> +
> +static void test_tsync_marker_free(struct kunit *const test)
> +{
> +       const struct cred *const cred =3D current_cred();
> +
> +       KUNIT_ASSERT_TRUE(test, thread_group_empty(current));
> +       KUNIT_ASSERT_EQ(test, 0, try_test_cred_sync());
> +
> +       /* Takes and releases the reservation. */
> +       KUNIT_EXPECT_EQ(test, 0,
> +                       landlock_restrict_sibling_threads(cred, cred, 0))=
;
> +       KUNIT_EXPECT_EQ(test, 0, try_test_cred_sync());
> +}
> +
> +static void test_tsync_marker_held(struct kunit *const test)
> +{
> +       const struct cred *const cred =3D current_cred();
> +       /* Only current can replace its own sighand. */
> +       struct sighand_struct *const sighand =3D
> +               rcu_dereference_protected(current->sighand, true);
> +
> +       KUNIT_ASSERT_TRUE(test, thread_group_empty(current));
> +       ACQUIRE(task_cred_sync, reservation)();
> +       KUNIT_ASSERT_EQ(test, 0, ACQUIRE_ERR(task_cred_sync, &reservation=
));
> +       KUNIT_EXPECT_EQ(test, -EBUSY, try_test_cred_sync());
> +
> +       /* Restarts without releasing the reservation held by another cal=
ler. */
> +       KUNIT_EXPECT_EQ(test, -ERESTARTNOINTR,
> +                       landlock_restrict_sibling_threads(cred, cred, 0))=
;
> +       KUNIT_EXPECT_EQ(test, -EBUSY, try_test_cred_sync());
> +
> +       /* Clears TIF_SIGPENDING set by restart_syscall(). */
> +       scoped_guard(spinlock_irq, &sighand->siglock)
> +               recalc_sigpending();
> +}
> +
> +static void test_cred_sync_irqsave(struct kunit *const test)
> +{
> +       bool irq_off_acquire, irq_off_busy, irq_off_release;
> +       int acquired, busy;
> +
> +       if (IS_ENABLED(CONFIG_PREEMPT_RT))
> +               kunit_skip(test, "RT spinlocks require IRQs enabled");
> +       KUNIT_ASSERT_TRUE(test, thread_group_empty(current));
> +       KUNIT_ASSERT_FALSE(test, irqs_disabled());
> +
> +       scoped_guard(irqsave) {
> +               {
> +                       ACQUIRE(task_cred_sync, reservation)();
> +                       acquired =3D ACQUIRE_ERR(task_cred_sync, &reserva=
tion);
> +                       irq_off_acquire =3D irqs_disabled();
> +                       busy =3D try_test_cred_sync();
> +                       irq_off_busy =3D irqs_disabled();
> +               }
> +               irq_off_release =3D irqs_disabled();
> +       }
> +
> +       KUNIT_EXPECT_EQ(test, 0, acquired);
> +       KUNIT_EXPECT_EQ(test, -EBUSY, busy);
> +       KUNIT_EXPECT_TRUE(test, irq_off_acquire);
> +       KUNIT_EXPECT_TRUE(test, irq_off_busy);
> +       KUNIT_EXPECT_TRUE(test, irq_off_release);
> +       KUNIT_EXPECT_FALSE(test, irqs_disabled());
> +}
> +
> +static struct kunit_case test_cases[] =3D {
> +       /* clang-format off */
> +       KUNIT_CASE(test_tsync_marker_free),
> +       KUNIT_CASE(test_tsync_marker_held),
> +       KUNIT_CASE(test_cred_sync_irqsave),
> +       {}
> +       /* clang-format on */
> +};
> +
> +static struct kunit_suite test_suite =3D {
> +       .name =3D "landlock_tsync",
> +       .test_cases =3D test_cases,
> +};
> +
> +kunit_test_suite(test_suite);
> +
> +#endif /* CONFIG_SECURITY_LANDLOCK_KUNIT_TEST */
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> --
> 2.56.1
>
