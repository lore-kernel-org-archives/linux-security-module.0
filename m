Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865337;
	b=HTCRktc2vUs3a3KAhcKlIBG3yxmIJk7tWAIYPa9DxOtzqLSwzVItfe+bweooziPLv54k
	 VdxNxvpwDwzccjFUq6dG5LKsh/90QO8uH2+YVytPeUF0KrbJs+1Xq1npG7sqAbrT+vmG+
	 0vgjNmFpPH63R7zzWOPuDBTjTFegtNvJOwb8jwHQJFaYGmDdaXXJ/iuN4gj576AKLWtAj
	 igXMWyjNd9wJQF7f3zI/mtUNOIxcAV6Xd449wsMk7ZkEVKGyjCPSpAurl3kwWMHme6un3
	 cf8BUmq4WBECh6fp0yEBBiHEPrGrdKDF6fAkG5cT9YD28TE9WGO24fkfUmfAyEI3oqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865337;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ADkKJevcSNs27fGmqtn/0LpEseyEriGaBa/N9Solrv0=;
	b=huSNxFS/WGLBr95/x2yiOOWhhe/sI1c5Af/9TnTsaVTCCMlQSVFIANAo2lSXsQwSVo5l
	 Ye3+jnOXSvKaDLR7Wy8uyRes6DShB5TpFhaxfWVMCGi1nloq4nStiIbYhU+ODFLR2z68I
	 0HqK8ZgRsbkxqzPR/91LSpUdTYq7WkDaZNlSlk8TjO5o7IExZPeFV/z04cFZoBXZMpaVL
	 sfkR0yXB24MuAM/yvzAZ0V1v1zmDKQzNc09Odl98bhbqdudeF86qicfGC/sm7HjYHcxLy
	 63uwzeni+jalLmI55ldUlXUHQa6vzqap+eI9BSDOhMf/mw5ShZ1XP61IQOo0rwXM9Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N6wStrWW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3ED9606A31A
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 15:02:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N6wStrWW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5611C1F000D9
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 15:02:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797865337;
	bh=ADkKJevcSNs27fGmqtn/0LpEseyEriGaBa/N9Solrv0=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=N6wStrWWP9mHQq9Y0kvaq0DmpTJTS5xNf9ctdxlHACkcD958WxgyZK3h3tqlWm3GG
	 c2OpyXyDqDrYxJBbqMG2ktn8iu478iRpGzYnyj1OVKfOKl8tpJNOMm4VKWQCdDRdVT
	 90Jnp9rWua4sxo5LgcruXsREO20KhXsFb8MU4lQxdH/0xw6OWJAKy+ddP/veF9yjBr
	 YEPIRDNW7FxTqGwBnPepddRAA53TyfQZ97udH70ltGoMeAMZ2OgESHfMCtxIEq/uPt
	 b1+qRPgjNf4C2pCPvAoOL2Fr/PU2KFJwLYH+Qo0eF3RwSJEjXULsmSLLwTMC0dvNyG
	 YgHAHhq9/bOUQ==
Message-ID: <sashiko-outbox-281848@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 12/19] landlock: Implement
 LANDLOCK_ADD_RULE_INTERSECT
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261221145202.843816-13-m@maowtm.org>
References: <20261221145202.843816-1-m@maowtm.org>
 <20261221145202.843816-13-m@maowtm.org>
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
Date: Mon, 21 Dec 2026 15:02:17 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] landlock: landlock_append_fs_rule() allocates object on no-op
  intersect
- [Medium] landlock: missing handled-access check for intersect in
  fs/net add_rule()
- [Low] landlock: outdated UAPI docs for zero masks in namespace and
  capability attrs
- [Low] landlock: KUNIT_ASSERT_EQ() inside scoped_guard() leaks mutex on
  failure
--

commit a4fdfd20362ca355edec7e29d9c85bf9016b604f
Author: Tingmao Wang <m@maowtm.org>

landlock: Implement LANDLOCK_ADD_RULE_INTERSECT

This commit adds the LANDLOCK_ADD_RULE_INTERSECT flag to landlock_add_rule()
so callers can intersect and remove existing rules or access rights in a
ruleset, along with KUnit tests for the rbtree updates.

> diff --git a/security/landlock/ruleset.c b/security/landlock/ruleset.c
> index 3f1d06620e789..99bb483b15d94 100644
> --- a/security/landlock/ruleset.c
> +++ b/security/landlock/ruleset.c
[ ... ]
> @@ -343,27 +348,111 @@ static void build_check_layer(void)
[ ... ]
> +	/* We're going to modify *rule, so need a pointer to non-const */
> +	rule =3D find_rule_in_tree(root, id);
> +	if (!rule)
> +		return 0;

[Severity: Medium]
Does landlock_append_fs_rule() needlessly allocate and publish a
landlock_object when LANDLOCK_ADD_RULE_INTERSECT targets an inode with no
existing rule?

When landlock_inode(inode)->object is NULL, no rule for that inode can exist
in the ruleset.  Yet landlock_append_fs_rule() still calls
get_inode_object(), which allocates a new object, takes inode->i_lock, calls
ihold(), and publishes inode_sec->object before intersect_rule() misses and
landlock_put_object() immediately tears it down via release_inode() and
kfree_rcu().

Besides risking a spurious -ENOMEM on a no-op intersect and bouncing the
per-superblock inode_refs counter, transiently publishing a non-NULL
inode_sec->object forces concurrent sandboxed path walks off the
get_inode_id() fast path into unnecessary rbtree lookups.  When
LANDLOCK_ADD_RULE_INTERSECT is set and no object is attached to the inode,
landlock_append_fs_rule() could skip object creation and just take
ruleset->lock to bump ruleset->version and emit the tracepoint.

[ ... ]

> +	scoped_guard(mutex, &fix->ruleset->lock) {
> +		KUNIT_ASSERT_EQ(test, 0,
> +				landlock_insert_rule(fix->ruleset, id1,
> +						     tc->initial_access |
> +							     TEST_UNHANDLED_FS,
> +						     init_flags));
> +		KUNIT_ASSERT_EQ(test, 1, fix->ruleset->rules.num_rules);
> +		KUNIT_ASSERT_EQ(test, 2, refcount_read(&fix->obj1->usage));
> +
> +		KUNIT_ASSERT_EQ(test, 0,
> +				landlock_insert_rule(
> +					fix->ruleset,
> +					tc->intersect_existing_rule ? id1 : id2,
> +					tc->intersect_access |
> +						TEST_UNHANDLED_FS,
> +					int_flags));
> +	}

[Severity: Low]
Will a failed KUNIT_ASSERT_EQ() here leave fix->ruleset->lock held?

A failing KUNIT_ASSERT_* calls __kunit_abort() -> kunit_try_catch_throw() ->
kthread_exit(0), which exits the test kthread without running the
scoped_guard() cleanup destructor.  That triggers lockdep held-lock-on-exit
warnings and leaves the mutex locked when put_test_ruleset() later frees the
ruleset.  Moving the assertions outside the scoped_guard() block avoids
leaking the lock on failure.

> diff --git a/security/landlock/syscalls.c b/security/landlock/syscalls.c
> index d6ee8b2f46ffa..07393aa4e4b72 100644
> --- a/security/landlock/syscalls.c
> +++ b/security/landlock/syscalls.c
[ ... ]
> @@ -680,9 +681,11 @@ static int add_rule_namespace(struct landlock_rulese=
t *const ruleset,
> =20
>  	/*
>  	 * Informs about useless rule: neither allows nor quiets anything.  A
> -	 * quiet-only rule (empty allowed set) is legal.
> +	 * quiet-only rule (empty allowed set) or an intersect rule (which can
> +	 * clear all bits) is legal.
>  	 */
> -	if (!ns_attr.allowed_namespace_types && !ns_attr.quiet_namespace_types)
> +	if (!intersect && !ns_attr.allowed_namespace_types &&
> +	    !ns_attr.quiet_namespace_types)
>  		return -ENOMSG;

[Severity: Low]
Should the UAPI documentation for struct landlock_namespace_attr and struct
landlock_capability_attr in include/uapi/linux/landlock.h also be updated?

Both quiet_namespace_types and quiet_capabilities still state
unconditionally that at least one of the allowed or quiet masks must be
non-zero or the call returns -ENOMSG, which now contradicts
add_rule_namespace() and add_rule_capability() when
LANDLOCK_ADD_RULE_INTERSECT is set.

[ ... ]

> @@ -848,7 +879,10 @@ SYSCALL_DEFINE4(landlock_add_rule, const int, rulese=
t_fd,
>  	if (!is_initialized())
>  		return -EOPNOTSUPP;
> =20
> -	if (flags && flags !=3D LANDLOCK_ADD_RULE_QUIET)
> +	const u32 valid_flags =3D LANDLOCK_ADD_RULE_QUIET |
> +				LANDLOCK_ADD_RULE_INTERSECT;
> +
> +	if (flags & ~valid_flags)
>  		return -EINVAL;

[Severity: Medium]
Can add_rule_path_beneath() and add_rule_net_port() now succeed on a ruleset
that does not handle filesystem or network accesses?

Before this change, a zero ruleset->layer.handled.fs (or .net) was always
rejected because flags =3D=3D 0 with allowed_access =3D=3D 0 returned -ENOM=
SG,
non-zero allowed_access failed the subset check, and LANDLOCK_ADD_RULE_QUIET
failed the quiet_access check.  With LANDLOCK_ADD_RULE_INTERSECT and
allowed_access =3D=3D 0, both helpers bypass those checks and proceed into
landlock_append_fs_rule() or landlock_append_net_rule(), returning 0 (or
-EAFNOSUPPORT when CONFIG_INET is disabled) instead of -EINVAL while bumping
ruleset->version and emitting the add-rule tracepoint.

Unlike add_rule_namespace() and add_rule_capability(), which explicitly
check that the category is handled, add_rule_path_beneath() and
add_rule_net_port() should reject !mask with -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221145202.8438=
16-1-m@maowtm.org?part=3D12
