Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865343;
	b=4s/gLVAaafdexDV2VJVHj/FNYrJ4zrtKrNjAuxuUeohltlEG8lFo6YxJP3wooot+JtvN
	 XPCY3GGGCfvnKr4R3JRI22hyW7fiqeCJWqNRx4E1EAlEcAwNie2jIQqygyjkM0UZUaiDr
	 YmWhnXqjKjjSwOg+9IonV7PcZrvvAStrjN6orw190K84AGc1lXBUKTO+wd6Hs9Eh/KIqE
	 qEGvct5BZX5HFwpqRpBYVzgG4NGn4bzNZ2AwCeRne0smrF+AnpdlSFkrFS/2U3sfe+uLd
	 O2hDKDiBHVxHzW5jimFJ4jtZCgm0M/HHU81+XfyXCLcsh1vf/J41FuAlE11dXOjUDxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865343;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jehdoYtaOl2K6bPd/6CNk0ioJWr/e+c73tWDFDH+3C4=;
	b=jfzGXuYDUAUY1noGdVbAQwcBh+oq6Xo7Y45n3TiS4BGH8ObWiVLWIw3Tg0Ua0eUZTwoz
	 sJPKsXQhUSx3+rZqR5YwBTv3Qx+DFmKgsyT988PeyK5RhZRcU8rwVD0tngSPj/nnsEvFi
	 iBErWBadrwcco1S9xKH6xRgk54DdCy1h4yXBlGg+mICeAGLCMmv3LWB2IB6pWB47hMPza
	 Edbsz8MLyMuCFsx4V2Z9NKusY0OK+AcLAJSw32XAiupDS3kveyiBpN9eEyy9JheCngkB/
	 r5U2YG8eg1NtLHAK/qNwuuDxb+7vDfCL1DoS+UyxsJ8E4ZjkYopl+I+0YsjJFe4ErOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajK3sYLS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0627606A685
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 15:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajK3sYLS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67B601F000D9
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 15:02:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797865343;
	bh=jehdoYtaOl2K6bPd/6CNk0ioJWr/e+c73tWDFDH+3C4=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=ajK3sYLSPUjRQx0hGg83hBRAUvsuzCY26tkvu6FzUO0UC+weCaAtiwcoNBuzElbt6
	 4dPq5fY5JumKttEoeQzz+YI+cSCMF+3FP8VFIFTD914qfMMGW5Z0Q3ga9CQ0tYow1b
	 yyUVZ7Ra812aZSDf7vfPBeoED16nP2KzcsVJLZZFw0IbAWEszf97E/p/Wz/UFzRr7F
	 G4Utx08V5dXNlb+/RCA/FX9rsf/jnOkcD3JtoBqbAhddbt/lVOs2tM5RHMjVATV2iO
	 3veqGE5aULRhangCXrf1JIL9q/Qy5vQVxXW1HmSdHKSB2dxqbzb3mfKwSYSwZkd+OA
	 RfoeNeGKM30yA==
Message-ID: <sashiko-outbox-281850@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 05/19] landlock: Tie shared supervisor state with
 domains
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261221145202.843816-6-m@maowtm.org>
References: <20261221145202.843816-1-m@maowtm.org>
 <20261221145202.843816-6-m@maowtm.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 15:02:23 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] landlock: KUNIT_EXPECT_EQ() called inside RCU read lock in
  domain test
- [Medium] landlock: padding holes inflate struct landlock_hierarchy
  into kmalloc-96
- [Low] landlock: KUnit assertion aborts bypass __free() cleanup in
  domain tests
- [Low] landlock: racy supervisor refcount check in deferred free KUnit
  test
--

commit be5ad203f6b80033fb0592e8ceef85ed996b8eb1
Author: Tingmao Wang <m@maowtm.org>

landlock: Tie shared supervisor state with domains

This commit attaches an optional supervisor reference and a has_supervisor
flag to struct landlock_hierarchy so domains can look up committed
supervisor rules and release the supervisor reference via the existing
deferred domain teardown path.  It also rejects stacking the same
supervisor twice in the same domain and adds KUnit tests for supervisor
hierarchy lifetime.

> diff --git a/security/landlock/domain.c b/security/landlock/domain.c
> index 2aba99e11ffb7..58cce37eb1262 100644
> --- a/security/landlock/domain.c
> +++ b/security/landlock/domain.c

[ ... ]

> +static void test_hierarchy_supervisor(struct kunit *const test)
> +{
> +	struct landlock_ruleset *ruleset __free(landlock_put_ruleset) =3D NULL;
> +	struct landlock_ruleset *supervised_ruleset __free(
> +		landlock_put_ruleset) =3D NULL;
> +	struct landlock_domain *parent __free(landlock_put_domain) =3D NULL;
> +	struct landlock_domain *child __free(landlock_put_domain) =3D NULL;
> +	struct landlock_domain *child2 __free(landlock_put_domain) =3D NULL;
> +	struct landlock_domain *sibling __free(landlock_put_domain) =3D NULL;
> +	struct landlock_supervisor *supervisor;
> +
> +	ruleset =3D
> +		landlock_create_ruleset(LANDLOCK_ACCESS_FS_READ_FILE, 0, 0, 0);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, ruleset);

[Severity: Low]
Will a failing KUNIT_ASSERT_NOT_ERR_OR_NULL() in test_hierarchy_supervisor()
or test_hierarchy_deferred_supervisor_free() leak the rulesets, supervisor,
and domains allocated before it?

KUNIT_ASSERT_* aborts via __kunit_abort() -> kunit_try_catch_throw() ->
kthread_exit(0), which terminates the test kthread without unwinding the C
stack frame or running __free() destructors.  Because KUnit runs in kernel
space, those objects leak permanently and can trigger kmemleak reports.

Declaring __free() variables as NULL at function entry and assigning them
later also goes against the cleanup API convention.  Registering cleanup
with kunit_add_action_or_reset() (and kunit_release_action() for early puts)
avoids both issues.

[ ... ]

> +	scoped_guard(rcu) {
> +		landlock_put_domain_deferred(domain);
> +		KUNIT_EXPECT_EQ(test, 2, refcount_read(&supervisor->usage));
> +	}

[Severity: Low]
Can refcount_read(&supervisor->usage) race with free_domain_work() here
under CONFIG_PREEMPT_RCU?

landlock_put_domain_deferred() queues free_domain_work() immediately via
schedule_work() without waiting for an RCU grace period, and rcu_read_lock()
does not disable preemption under CONFIG_PREEMPT_RCU:

KUnit thread                      kworker
scoped_guard(rcu)
  landlock_put_domain_deferred()
    schedule_work(...)
  <preempted>
                                  free_domain_work()
                                    ...
                                      landlock_put_supervisor()
  refcount_read(&supervisor->usage)  <-- sees 1 instead of 2

This can cause spurious failures in test_hierarchy_deferred_supervisor_free=
().

[Severity: Medium]
Can KUNIT_EXPECT_EQ() sleep while holding rcu_read_lock() if this check
fails?

On failure, KUNIT_EXPECT_EQ() calls __kunit_do_failed_assertion() ->
kunit_fail() -> kunit_alloc_string_stream(test, GFP_KERNEL), performing a
sleepable GFP_KERNEL allocation inside the RCU read-side critical section
and triggering might_sleep() / rcu_sleep_check() splats.

Reading supervisor->usage into a local variable and checking it outside
scoped_guard(rcu) avoids calling KUNIT_EXPECT_EQ() under rcu_read_lock().

> diff --git a/security/landlock/domain.h b/security/landlock/domain.h
> index 812c324cb6ef2..f3bf3e256e108 100644
> --- a/security/landlock/domain.h
> +++ b/security/landlock/domain.h

[ ... ]

> @@ -99,6 +100,14 @@ struct landlock_hierarchy {
>  	 */
>  	refcount_t usage;
> =20
> +#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
> +	/**
> +	 * @supervisor: Owned supervisor reference for this layer, or NULL.
> +	 * Set at creation and shared by all descendant domains.
> +	 */
> +	struct landlock_supervisor *supervisor;
> +#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
> +
>  #ifdef CONFIG_SECURITY_LANDLOCK_LOG
>  	/**
>  	 * @log_status: Whether this domain should be logged or not.  Because

[Severity: Medium]
Does placing supervisor between usage and log_status inflate struct
landlock_hierarchy from kmalloc-64 into kmalloc-96 on 64-bit kernels?

With CONFIG_SECURITY_LANDLOCK_LOG=3Dy and CONFIG_SECURITY_LANDLOCK_SUPERVIS=
E=3Dy,
putting the 8-byte aligned supervisor pointer between 4-byte usage and
4-byte log_status adds two 4-byte padding holes, growing the struct from 56
bytes to 72 bytes.

That increases slab memory usage by 50% for every Landlock domain layer
(supervised or not), splits hot fields across two 64-byte cachelines, and
can cause false sharing with adjacent objects in kmalloc-96 slabs when usage
or num_denials is updated.

Moving supervisor after quiet_permission (or after details) eliminates both
holes and keeps struct landlock_hierarchy at 64 bytes in kmalloc-64.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221145202.8438=
16-1-m@maowtm.org?part=3D5
