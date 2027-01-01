Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798819657;
	b=Eu0DvuMH/RHUTIPOIZuuxRFJ1IYM3fXvD6JA6xtwI+rCFFwIhCgsMoX4/yo/idrGbG7k
	 9JK7h7v+L8yO3DBbmS5VxZeTsKKfaK5T1hbxBwYCk5KbO2IhgywPdULwCHT+UHaXoZO7o
	 VA6A/SMOFX6/EeIJuJI5YEEaL6AeAHU4g/AhLXSiawxFA3MFoXBfWiXV52qPizY6q8U9m
	 H9BBi5j+lFVP1qBnFt8QxF9mfC8xLXAt3y8VjUiL9YzfjmlUs0VO8skX4g49zUmu2qzCP
	 L3G+JVhxLYSfEabl0e20n/+aXZe/opAOhDOyCs7oonNgylOEHDU5m/f1gURVUuh3rAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798819657;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TZJN4pLRJXPE790sCFlYZG75N9LOAB/usT+S7TfO2LU=;
	b=WkpP3a9eTgf3/MstnDqsy5qKfR8uH9jV3f2f5wegXhLyUc1kHnQyDEw8yIASrHGfEBEq
	 F1LzQI3kmQNgZ5/IOxMKvWWLaiR3tVAaYIZMG+5NKe9w5T3vugkPB6TsLedjkoBO/EkMV
	 Bq09Xmu+mrouvkpRIB/dNANUjKzXNNctpkV/iMQvSL5L0PakGrPSvtfCZIlxkzZmR5XzL
	 rS76u8Gg9opI9HEXKkCJgIeottZGTCR88XM81tHGF48SeoRg75jE1Gb48m/m7MEK8K7Wu
	 ShSIKzVzI9Ubg5JCuCUcMA70ZnxpcApvmNAwbljQobTjW/SEU0Ymvuehvzph0gOu8rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iPVfvN5Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FC8D606A31F
	for <linux-security-module@vger.kernel.org>; Fri,  1 Jan 2027 16:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iPVfvN5Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85C891F000C4
	for <linux-security-module@vger.kernel.org>; Fri,  1 Jan 2027 16:07:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798819656;
	bh=TZJN4pLRJXPE790sCFlYZG75N9LOAB/usT+S7TfO2LU=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=iPVfvN5Z3x6laWxI/xwpxIamFA0puRuiPFmhZNR8oyoRMOpuKr9ETpaRa0L2dIuV0
	 FWAYNt0Htqz3Jd8iQi0Hzc4XY8w5rUZciDAo4nIjcWtd/S2AmgH6jCn2vyLs75prtm
	 ZWwnxiB73Nu6kV7kt0ejzKpD97ajwCNfKWGNs6yyH2DJeyxYGisuSfFluZ83cEUOzA
	 V+zWfunYJIuFUN8BkopSqme19lKn42Q3z0inuGel4BZPmo6TltBdh6qUCW57kHcPWY
	 qw9ipl6DlTE2w3aeIAABxoWgRRc4HPZhBTaq43zqHWGt/0fOdl76ECUknuYsiC8xaq
	 fvgGJUHdUpFgQ==
Message-ID: <sashiko-outbox-294845@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] apparmor: avoid RCU UAF in find_attach() during policy
 updates
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <179881814714.715276.2530017612498808078@otcaix.iscas.ac.cn>
References: <179881814714.715276.2530017612498808078@otcaix.iscas.ac.cn>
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
Date: Fri, 01 Jan 2027 16:07:36 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] apparmor: missing attach_gen updates in ns_rmdir_op() and
  destroy_ns()
- [High] apparmor: busy-spin livelock in find_attach() while
  attach_writers is set
- [Medium] apparmor: missing smp_rmb() between attach_writers and
  attach_gen loads
--

commit 5a5eefb3d01484f38265ffb4a06452b271d8dedf
Author: Yang Wang <wangyang25@otcaix.iscas.ac.cn>

apparmor: avoid RCU UAF in find_attach() during policy updates

This patch replaces the ns->revision check in find_attach() with an
attach_writers counter and an attach_gen generation counter on struct
aa_ns, resets local match state at the restart label, and updates the
new counters around profile replacement and removal in policy.c.

> diff --git a/security/apparmor/domain.c b/security/apparmor/domain.c
> index af9e8431e3eae..759564ef99783 100644
> --- a/security/apparmor/domain.c
> +++ b/security/apparmor/domain.c

[ ... ]

> @@ -449,10 +455,15 @@ static struct aa_label *find_attach(const struct pa=
th *path,
>  							      state);
>  					rcu_read_lock();
>  					aa_put_profile(profile);
> -					if (rev !=3D
> -					    READ_ONCE(ns->revision))
> -						/* policy changed */
> +					/* Pairs with policy.c updates. */
> +					smp_rmb();
> +					if (atomic_read(&ns->attach_writers) ||
> +					    atomic_long_read(&ns->attach_gen) !=3D attach_gen) {

[Severity: Medium]
Can weakly ordered CPUs reorder the attach_gen load ahead of the
attach_writers load here?

smp_rmb() sits before both relaxed reads, and the || control dependency
does not order a subsequent load after an earlier load on architectures
like ARM64 or PowerPC:

CPU0 (aa_replace_profiles)        CPU1 (find_attach)
                                  speculative read attach_gen (old)
smp_mb__before_atomic()
atomic_long_inc(&ns->attach_gen)
smp_mb__before_atomic()
atomic_dec(&ns->attach_writers)
                                  atomic_read(&ns->attach_writers) =3D=3D 0
                                  attach_gen =3D=3D old  <-- use-after-free

When that happens, find_attach() skips the restart and dereferences
RCU-freed profiles via profile->base.list.next or candidate.  Using
atomic_read_acquire(&ns->attach_writers) or placing smp_rmb() between
the two loads would pair with the writer's ordering.

> +						rcu_read_unlock();
> +						cond_resched();
> +						rcu_read_lock();
>  						goto restart;
> +					}

[Severity: High]
Can this retry loop livelock under real-time scheduling while a policy
writer holds attach_writers non-zero?

aa_replace_profiles() keeps attach_writers incremented across sleeping
operations including audit_policy(), synchronize_rcu() in
__replace_profile(), and __aa_labelset_update_subtree():

aa_replace_profiles() (SCHED_OTHER)
  atomic_inc(&ns->attach_writers)
  __replace_profile() -> synchronize_rcu()
  <preempted by SCHED_FIFO task>
    find_attach()
      aa_xattrs_match()
      atomic_read(&ns->attach_writers) !=3D 0
      cond_resched()  <-- never yields to writer, spins forever

Because cond_resched() does not yield to a lower-priority task, a
SCHED_FIFO or SCHED_RR caller in find_attach() that preempts the writer
on the same CPU spins indefinitely.  Even under normal scheduling,
concurrent execve() callers matching an xattr profile repeat full DFA
scans and vfs_getxattr_alloc() lookups at 100% CPU until the update
completes.

[ ... ]

> diff --git a/security/apparmor/policy.c b/security/apparmor/policy.c
> index 397f9ff78aeb1..b7ab8e61decb5 100644
> --- a/security/apparmor/policy.c
> +++ b/security/apparmor/policy.c

[ ... ]

> @@ -1500,8 +1509,17 @@ ssize_t aa_remove_profiles(struct aa_ns *policy_ns=
, struct aa_label *subj,
>  	if (!name) {
>  		/* remove namespace - can only happen if fqname[0] =3D=3D ':' */
>  		mutex_lock_nested(&ns->parent->lock, ns->parent->level);
> +		atomic_inc(&ns->attach_writers);
> +		/* Order writer flag before teardown; pairs with find_attach(). */
> +		smp_mb__after_atomic();
>  		__aa_bump_ns_revision(ns);
>  		__aa_remove_ns(ns);
> +		/* Order teardown before attach_gen; pairs with find_attach(). */
> +		smp_mb__before_atomic();
> +		atomic_long_inc(&ns->attach_gen);
> +		/* Order attach_gen before clearing attach_writers. */
> +		smp_mb__before_atomic();
> +		atomic_dec(&ns->attach_writers);
>  		mutex_unlock(&ns->parent->lock);

[Severity: High]
Does instrumenting only aa_remove_profiles() leave other namespace
teardown paths exposed to the same use-after-free in find_attach()?

ns_rmdir_op() in security/apparmor/apparmorfs.c calls __aa_remove_ns()
directly without updating ns->attach_writers or ns->attach_gen, and
destroy_ns() in security/apparmor/policy_ns.c recursively tears down
sub-namespaces via __ns_list_release() -> __aa_remove_ns() without
updating the child namespace's counters.

If find_attach() in that namespace or a child namespace sleeps outside
RCU in aa_xattrs_match() while destroy_ns() runs
__aa_profile_list_release(), it wakes up to attach_writers =3D=3D 0 and an
unchanged attach_gen, skips the restart, and dereferences freed
profiles.  Moving the attach_writers and attach_gen updates into
destroy_ns() under ns->lock would cover all teardown paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179881814714.715276=
.2530017612498808078@otcaix.iscas.ac.cn?part=3D1
