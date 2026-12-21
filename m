Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865640;
	b=DffKpmg5fBkjU5u3Cx7VniMOb1azbZuUoTu61wmSeGfcPdRkCT8N0YeBCtCFzuka1SU1
	 uuT7mtjtG7sf37ut8D/oT1xZUtikBApQXLBWikAhe/M5JT+P/4dAryUmaAuZsv64qghU+
	 bEJiZcjOfBRW/WkgsHmIfDUjI8SUS2DTLIZ72bVNgh/ffpY58URhVjZHWecjIj/+X8mVn
	 fTFdMhBZThRVQy5pivLGCeneDBh3YD1+qOyKfYJ80wlb8TXP9OnoKnRKqbMV5Y+UpCvMX
	 P5PFjeD8ohLWGXISBAmjuysmVjhd0RgGp1+1val4TOJ6kspsj5KUOikaVBKSSq8w3iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865640;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tzn4xyk+vpaA3iX32AX8SDrhaG75ts4s4NTJYkNdnV0=;
	b=MvitmbkCEzwBRkzo8KSPKSz47YKPXOH3hns9pAUs8s42/YT1+KYdkMItFsNrRJIPhVtC
	 vkuV1x5QAOK8fJQsHXl06ns8OvoM9s/lepwE7ZLM5dOeZDAIjH61UEnagGdJzobvX2ivV
	 iRQlAIWUa6LgZwyeP42pQQ1DfrRqF3Y+GaP4gf9wyc6XMiv8TRHQB1UX+iosbVJanUNlM
	 YDRIWupl4G3dtAyzgywfv+8S9DCiZifFl1p0pZ82t593KBzZk9+n9DyrhtY39Gofgm1ZO
	 YGU2j+OjwGS+/pkmmBuovbg69fufbPLZdt+W+CnkNLfrPU5DAhTTEOhQBfPQjQVI4DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cI3xyoTN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D73A606A689
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 15:07:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cI3xyoTN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09FA31F000DA
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 15:07:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797865640;
	bh=tzn4xyk+vpaA3iX32AX8SDrhaG75ts4s4NTJYkNdnV0=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=cI3xyoTN8iOpUr0FcZI5CygBy3wLoh4jWUTea5pUI7+Dwvybs2uFxl8UvE06j2YrH
	 FDUS+WsvHxwW9LTu4tB/7bsF1P66S0elENJlWNmUesTy3hlndWSVCtPhFz/u912g/D
	 IYhuDNMb/dx0TKcsh1kD6qDPNHs2VM3cMZdt/M0lZ7QziGjWn74Ow9b99fH/Woepsc
	 M9SABL1byfHmIO+poaE03BBfVd6ZQTo1mMfLaMf4aK8DQg8A2t9/mzG4GYGFmJqP5I
	 g5+hFJMme20y7VP7vrof5sJ5shwaLRfhhtm36rlvzE+dPBigHLUvbRaTQCQmxgqtMu
	 hU8GH3DguYv0w==
Message-ID: <sashiko-outbox-281862@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 09/19] landlock: Check supervisor ruleset for FS
 refer access
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261221145202.843816-10-m@maowtm.org>
References: <20261221145202.843816-1-m@maowtm.org>
 <20261221145202.843816-10-m@maowtm.org>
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
Date: Mon, 21 Dec 2026 15:07:19 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] landlock: synchronous iput() under VFS locks in
  check_refer_path_supervised()
- [Medium] landlock: unnecessary supervisor cache capture on same-dir
  link/rename
- [Medium] landlock: unsupervised link/rename false sharing via
  hierarchy->has_supervisor
--

commit 455f57b22c0df9a2e684d4ed82d455f36d3277ea
Author: Tingmao Wang <m@maowtm.org>

landlock: Check supervisor ruleset for FS refer access

This commit wires supervisor ruleset checking into current_check_refer_path=
()
by capturing a single supervisor_committed_cache snapshot in
check_refer_path_supervised() and sharing it across the parent walks and fi=
nal
ancestry walk in check_refer_path().

> diff --git a/security/landlock/fs.c b/security/landlock/fs.c
> index b476067f7ebc7..b16da116ba0da 100644
> --- a/security/landlock/fs.c
> +++ b/security/landlock/fs.c

[ ... ]

> @@ -1475,6 +1483,48 @@ static int current_check_refer_path(struct dentry =
*const old_dentry,
>  	return -EXDEV;
>  }
> =20
> +#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
> +/* Keep one snapshot for both parent walks, child rules and common ances=
try. */
> +static noinline int check_refer_path_supervised(
> +	const struct landlock_cred_security *const subject,
> +	struct dentry *const old_dentry, const struct path *const new_dir,
> +	struct dentry *const new_dentry, const bool removable,
> +	const bool exchange, const bool whiteout)
> +{
> +	struct supervisor_committed_cache cache;
> +	int err;
> +
> +	landlock_capture_supervisor_committed_cache(subject->domain, &cache);
> +	err =3D check_refer_path(subject, old_dentry, new_dir, new_dentry,
> +			       removable, exchange, whiteout, &cache);
> +	landlock_release_supervisor_committed_cache(&cache);

[Severity: High]
Can landlock_release_supervisor_committed_cache() trigger an ABBA deadlock
with freeze_super() by calling iput() while VFS locks are held?

hook_path_rename() and hook_path_link() run with sb_start_write(sb1) and
directory i_rwsem held, and rename also holds s_vfs_rename_mutex.  When a
supervisor concurrently commits a ruleset that drops an inode rule,
cache->rules[layer] can hold the final reference to the old snapshot.

put_committed_supervisor_rules() then synchronously runs
landlock_free_rules() -> landlock_put_object() -> release_inode() -> iput()
on an unlinked inode from another superblock sb2:

CPU0                              CPU1
----                              ----
sb_start_write(sb1)
                                  freeze_super(sb2)
sb_start_intwrite(sb2)
                                  freeze_super(sb1)
                                    sb_wait_write(sb1, SB_FREEZE_WRITE)

 *** DEADLOCK ***

CPU0: filename_renameat2() -> check_refer_path_supervised() ->
      landlock_release_supervisor_committed_cache() ->
      put_committed_supervisor_rules() -> release_inode() ->
      iput() -> ext4_evict_inode()
CPU1: freeze_super(sb2) then freeze_super(sb1)

This stalls directory operations and cross-directory renames on sb1 and
wedges sequential multi-mount freezes such as fsfreeze.  Deferring the final
free of landlock_committed_supervisor_rules to a workqueue, matching
landlock_put_domain_deferred(), would avoid calling iput() under VFS locks.

> +	return err;
> +}
> +#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
> +
> +static int current_check_refer_path(struct dentry *const old_dentry,
> +				    const struct path *const new_dir,
> +				    struct dentry *const new_dentry,
> +				    const bool removable, const bool exchange,
> +				    const bool whiteout)
> +{
> +	const struct landlock_cred_security *const subject =3D
> +		landlock_get_applicable_subject(current_cred(), any_fs, NULL);
> +
> +	if (!subject)
> +		return 0;
> +
> +#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
> +	if (subject->domain->hierarchy->has_supervisor)

[Severity: Medium]
Does reading subject->domain->hierarchy->has_supervisor here introduce false
sharing on the unsupervised link and rename path?

Previously, allowed link(2) and rename(2) calls never touched
domain->hierarchy.  In struct landlock_hierarchy, has_supervisor shares the
first cacheline with atomic64_t num_denials, which landlock_log_denial()
increments atomically on every denial, including quieted or unaudited ones.

Caching the immutable has_supervisor bit in struct landlock_domain, which is
already hot from landlock_get_applicable_subject(), would avoid both the
extra pointer chase and the cacheline bouncing.

> +		return check_refer_path_supervised(subject, old_dentry, new_dir,
> +						   new_dentry, removable,
> +						   exchange, whiteout);

[Severity: Medium]
Does dispatching to check_refer_path_supervised() unconditionally bounce
committed->usage on same-directory renames and negative dentries?

Because current_check_refer_path() matches via any_fs, a supervised domain
handling only non-MAKE/REMOVE rights still captures and releases
supervisor_committed_cache before check_refer_path() checks d_is_negative()
or old_dentry->d_parent =3D=3D new_dir->dentry.

In struct landlock_committed_supervisor_rules, usage shares a cacheline with
rules.root_inode, so those refcount_inc() and refcount_dec_and_test() pairs
contend with concurrent supervised pathwalks even when no walk is needed.

Only cross-directory reparenting needs a snapshot shared across
collect_domain_accesses() and is_access_to_paths_allowed(), so the
same-directory branch can skip capturing when access_request_parent1 is zero
or use a single-walk helper.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221145202.8438=
16-1-m@maowtm.org?part=3D9
