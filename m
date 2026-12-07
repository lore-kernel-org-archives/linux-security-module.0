Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.25.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659247;
	b=p6fhhe3PiSwDdGdqrEIqlXggRMtY5fssTFO7Lm8WVWOB0rDPw3cDnf523VJOjMhAPmjS
	 GtUsvNDWcmnzIWADscVhBG6hL2cR6sMPxaIOlZUIXwhRL4koOKj1wlD14a2kMNsVU9648
	 MI/5+8i198Cn9uOeRECan9qk6aPJrZ3z0B33wKkqRT7e3o17SvilOHc/zK467TIjO/hD8
	 KN+trZCXWwVGNGxzjkBkZQGH6Qsc//JvE5dQVLiScvVoNxdxK54qOJlyOu5nz9KCn4ETh
	 RvxOQAsuJZ+JRFXCUeSEVEetsBzquyL3CLjw8bj6zlQuSeNL8c4Kewm4FY5Eqg41ozQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659247;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Infomaniak-Routing;
	bh=YQSkIOa9KLeg/BGdWeZdJOG7pnQN3BuzcLP8EVD/cGk=;
	b=E3sku1ZG8dte4KZ1qaylmm6v0MRazLXlPglwV/UO3hKvMmlBwUIQkqld8DmXfVU2T6e2
	 /spX/Ja4GQ/RwtF/kRezaOJCzhc4umKkk7TW5xk6C8WS26mc6WEXN8HZRfNmJFNSWQ7ey
	 APM+RQlvJqC0YNGjbgjK0T7+IbwI4g43orh0RT+qgmUCtAWIolVqQgnYCRu/54p24VPus
	 q8ZPLrHdJ01DrJrc+cL8wOSUNytAOFyO0K8O5YC9yQJKk3mSudVweuAhEi4qqjS/QXsu/
	 ER09A4T1Q1lEOBRV7laeSvikAhYaETW9kYADGY3ubv4YRDsQsH9VgA/MmwPGClyBCYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=digikod.net;
	spf=pass smtp.mailfrom=digikod.net;
	dkim=pass header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=fuo3onmH;
	arc=none smtp.remote-ip=185.125.25.15
Received: from smtp-190f.mail.infomaniak.ch (smtp-190f.mail.infomaniak.ch [185.125.25.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A0EA606A333
	for <linux-security-module@vger.kernel.org>; Mon,  7 Dec 2026 16:00:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A0EA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=digikod.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=digikod.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=fuo3onmH
Received: from smtp-3-0001.mail.infomaniak.ch (smtp-3-0001.mail.infomaniak.ch [10.4.36.108])
	by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jjmz86dFVz23kF;
	Mon,  7 Dec 2026 17:00:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digikod.net;
	s=20191114; t=1796659236;
	bh=YQSkIOa9KLeg/BGdWeZdJOG7pnQN3BuzcLP8EVD/cGk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=fuo3onmHERjarG7VqtzM856dRl8BUsRUBWsP5IlYSFyo7dQy0RFlf/SQodEcP4sGO
	 xP0TG20gTZNMCyHGm8iFU6huGxnTunwMNMj+MMaZMoJiNmv326/oAeofqynIOEZB0B
	 2TgusvXLTx/vMctmDKWCdHYYUQmiV6w2NLQKWXHs=
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA id 4jjmz70zpwzRMb;
	Mon,  7 Dec 2026 17:00:35 +0100 (CET)
Date: Mon, 7 Dec 2026 17:00:28 +0100
From: =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>
To: Christian Brauner <brauner@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Linus Torvalds <torvalds@linux-foundation.org>, stable@vger.kernel.org, 
	=?utf-8?Q?G=C3=BCnther?= Noack <gnoack@google.com>, Lee Seong Hyeon <ihopenre@gmail.com>, 
	Oleg Nesterov <oleg@redhat.com>, linux-kernel@vger.kernel.org, Jann Horn <jannh@google.com>
Subject: Re: [PATCH v2 1/4] landlock: don't sleep uninterruptibly in the
 TSYNC task work
Message-ID: <20261207.poc0IaL1Johp@digikod.net>
References: <20261207-work-landlock-tsync-v2-0-c81abb696388@kernel.org>
 <20261207-work-landlock-tsync-v2-1-c81abb696388@kernel.org>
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
In-Reply-To: <20261207-work-landlock-tsync-v2-1-c81abb696388@kernel.org>
X-Infomaniak-Routing: alpha

Thanks for these patches, they look good.

On Mon, Dec 07, 2026 at 03:09:34PM +0100, Christian Brauner wrote:
> Once a sibling prepared its credentials in restrict_one_thread() it
> waits for the calling thread to tell it to commit or abort and it does
> so in TASK_UNINTERRUPTIBLE. But the calling thread only gets there once
> every other sibling prepared as well. A single sibling that sleeps in
> vfork() keeps all of them waiting for as long as the vfork() child
> likes.
> 
> The hung task detector reports TASK_UNINTERRUPTIBLE tasks that weren't
> scheduled for hung_task_timeout_secs. So an unprivileged task can
> produce hung task warnings at will and panic the machine if
> kernel.hung_task_panic is set:
> 
>   INFO: task P-S1:183 blocked for more than 5 seconds.
>   Call Trace:
>    <TASK>
>    __schedule+0x1694/0x4b10
>    schedule+0xe0/0x2e0
>    schedule_timeout+0x1ab/0x290
>    wait_for_completion+0x199/0x3b0
>    restrict_one_thread_callback+0x451/0xab0
>    task_work_run+0x12c/0x240
>    get_signal+0x1ab/0x1e80
>    arch_do_signal_or_restart+0xc8/0x700
>    exit_to_user_mode_loop+0xd8/0x560
>    do_syscall_64+0x412/0x600
>    entry_SYSCALL_64_after_hwframe+0x77/0x7f
> 
> Wait killably instead. A fatal signal kills the calling thread as well
> but the sibling can't just abort its credentials and bail. The calling
> thread wouldn't notice and would still commit everyone else. So let the
> calling thread record its decision in preparation_error before it tells
> the siblings and never change preparation_error once it's set. A killed
> sibling then aborts the whole operation unless the calling thread
> already decided to commit. In that case it commits as well.
> 
> Fixes: 42fc7e6543f6 ("landlock: Multithreading support for landlock_restrict_self()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> ---
>  security/landlock/tsync.c | 43 ++++++++++++++++++++++++++++---------------
>  1 file changed, 28 insertions(+), 15 deletions(-)
> 
> diff --git a/security/landlock/tsync.c b/security/landlock/tsync.c
> index cfa73a2a67ca..948acf679b70 100644
> --- a/security/landlock/tsync.c
> +++ b/security/landlock/tsync.c
> @@ -36,7 +36,11 @@ struct tsync_shared_context {
>  	/* True if sibling tasks need to set the no_new_privs flag. */
>  	bool set_no_new_privs;
>  
> -	/* An error encountered in preparation step, or 0. */
> +	/*
> +	 * 0 until the operation is decided, then either TSYNC_COMMIT or the
> +	 * first error that a sibling or the calling thread ran into.  It is
> +	 * only ever changed from 0, so whoever gets there first decides.
> +	 */
>  	atomic_t preparation_error;
>  
>  	/*
> @@ -59,6 +63,9 @@ struct tsync_shared_context {
>  	struct completion all_finished;
>  };
>  
> +/* The calling thread decided to commit, see tsync_shared_context. */
> +#define TSYNC_COMMIT 1
> +
>  struct tsync_work {
>  	struct callback_head work;
>  	struct task_struct *task;
> @@ -83,7 +90,6 @@ static void restrict_one_thread(struct tsync_shared_context *ctx)
>  {
>  	const struct landlock_domain *new_dom =
>  		landlock_cred(ctx->new_cred)->domain;
> -	int err;
>  	struct cred *cred = NULL;
>  
>  	if (current_cred() == ctx->old_cred) {
> @@ -105,7 +111,7 @@ static void restrict_one_thread(struct tsync_shared_context *ctx)
>  		cred = prepare_creds();
>  
>  		if (!cred) {
> -			atomic_set(&ctx->preparation_error, -ENOMEM);
> +			atomic_cmpxchg(&ctx->preparation_error, 0, -ENOMEM);
>  
>  			/*
>  			 * Even on error, we need to adhere to the protocol and
> @@ -129,14 +135,18 @@ static void restrict_one_thread(struct tsync_shared_context *ctx)
>  		complete_all(&ctx->all_prepared);
>  
>  	/*
> -	 * Wait for signal from calling thread that it's safe to read the
> -	 * preparation error now and we are ready to commit (or abort).
> +	 * Wait for the calling thread to decide whether we commit or abort.
> +	 *
> +	 * A sibling that doesn't get to run its task work holds this up for
> +	 * as long as it likes, so don't sleep uninterruptibly.  A fatal signal
> +	 * kills the calling thread as well, so abort the whole operation
> +	 * unless the calling thread already decided to commit it.
>  	 */
> -	wait_for_completion(&ctx->ready_to_commit);
> +	if (wait_for_completion_killable(&ctx->ready_to_commit))
> +		atomic_cmpxchg(&ctx->preparation_error, 0, -ERESTARTNOINTR);

What about using TASK_IDLE for the sibling's decision wait, as in patch
2 for the caller's final drain?

  wait_for_completion_state(&ctx->ready_to_commit, TASK_IDLE);

That avoids hung-task reports without changing the existing
commit-or-abort protocol.  A killable sibling wait can end earlier, but
the caller still has to drain the callbacks, so it doesn't necessarily
make the process exit sooner.  That drops the new decision arbitration
and avoids the sibling originated restart issue Sashiko pointed out.


>  
> -	/* Abort the commit if any of the other threads had an error. */
> -	err = atomic_read(&ctx->preparation_error);
> -	if (err) {
> +	/* Abort unless the calling thread decided to commit. */
> +	if (atomic_read(&ctx->preparation_error) != TSYNC_COMMIT) {
>  		abort_creds(cred);
>  		goto out;
>  	}
> @@ -560,7 +570,7 @@ int landlock_restrict_sibling_threads(const struct cred *old_cred,
>  		err = tsync_works_grow_by(&works, newly_discovered_threads,
>  					  GFP_KERNEL_ACCOUNT);
>  		if (err) {
> -			atomic_set(&shared_ctx.preparation_error, err);
> +			atomic_cmpxchg(&shared_ctx.preparation_error, 0, err);
>  			break;
>  		}
>  
> @@ -595,8 +605,8 @@ int landlock_restrict_sibling_threads(const struct cred *old_cred,
>  				 * In case of interruption, we need to retry
>  				 * the system call.
>  				 */
> -				atomic_set(&shared_ctx.preparation_error,
> -					   -ERESTARTNOINTR);
> +				atomic_cmpxchg(&shared_ctx.preparation_error,
> +					       0, -ERESTARTNOINTR);
>  
>  				/*
>  				 * Opportunistic improvement: try to cancel task
> @@ -621,9 +631,12 @@ int landlock_restrict_sibling_threads(const struct cred *old_cred,
>  
>  	/*
>  	 * We now have either (a) all sibling threads blocking and in "prepared"
> -	 * state in the task work, or (b) the preparation error is set. Ask all
> -	 * threads to commit (or abort).
> +	 * state in the task work, or (b) the preparation error is set. Decide
> +	 * and ask all threads to commit (or abort).  A sibling that gets killed
> +	 * while it waits for this aborts the operation only if it gets there
> +	 * first.
>  	 */
> +	err = atomic_cmpxchg(&shared_ctx.preparation_error, 0, TSYNC_COMMIT);
>  	complete_all(&shared_ctx.ready_to_commit);
>  
>  	/*
> @@ -635,5 +648,5 @@ int landlock_restrict_sibling_threads(const struct cred *old_cred,
>  
>  	tsync_works_release(&works);
>  	up_write(&current->signal->exec_update_lock);
> -	return atomic_read(&shared_ctx.preparation_error);
> +	return err;
>  }
> 
> -- 
> 2.53.0
> 
> 
