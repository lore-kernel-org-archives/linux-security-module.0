Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865640;
	b=a3NqYV7DARHJrGazp/RPsvf6mmUV7XMdJYh9PQmIPHHTnyJLKyty1T+sTQagjsZnYw62
	 Uim5ujatQgGs7X1NGc/YguVHPAP636j9yDpQVVCzZzFuDR9NFnG74hwDXN7cNI8pyl3D5
	 Ci9Fq6Oliq7M0nLVXuPRPISfBt9PhSiA57MI1N8xklOt1ZA85AMZbGoOH20yNmGq6kNJZ
	 1cpBu1Jhnw8ccRRzT5UigYrETjNXpfBpYpCg6DRIWj+gkWDX4OWQgJQehabrlDaBM0phd
	 eE/IbBs/RmK0eC9+gBr5zOC0s/OwHIpd1lOPAIl9HExtazh21uHjOA5kLO8J+dQMJ5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865640;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vmd5ksMthQG0WuvDNACe7Fc/rAqS7JOLpDHRS2ukG6Q=;
	b=zZOd6tYhbD6xRSg/t2SjV3bE2WvdreyKye++R4osqv5DWqwuFdE1ZVsdbiRl0y1xSu9o
	 2MpheWqwJzBdZliiOGMnypPWA45EP+PBFiOP8wor0YKoad/DknZrhmWiRN+mvEjZSzjD8
	 Q5bZr/cjdRQ7FbozuTtvopnT4u5tG/JZCnCrIcU6YZtrjA6buq+/PwlhRSJKQbdYFT7ij
	 6zMoJNn1J5RCjWh2tgf5s0k2zc0SiH5yk73Edxnx0htN8yGbyY5k5Nq7rh8hpo6B7X/sZ
	 iYztBY8EFl2zuDpQtO4wCAAjZBsYmffdpk9q6qU+sEZgv4SI0D5a7HUbyUs1DWr5xOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAoCbps7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D5D606A682
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 15:07:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAoCbps7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 802A91F000D9
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 15:07:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797865639;
	bh=vmd5ksMthQG0WuvDNACe7Fc/rAqS7JOLpDHRS2ukG6Q=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=kAoCbps7R95380Z68rzPik8xI5zjnQf7vYxz+h1vYSbYPYwqJArdsFKcwTAmkqcA8
	 vq8p3Lh/u9esN6335vMLpOv8B8U43w3Q5uv6AedqE6ZWga1yoVwHbHQ1wpolrdfeXl
	 Y9C+IM+1LSrpZZsa/YbpJ6lGVfDutrmaytDIytKPvlbqD+8og4bTY1Qfwx+OckOpy7
	 vEFUZvD6294WWx6CbyQv3eNs4D3X/ZaAZY++2yFSzA13NC2ofVnfvC8U6UywOrfpDY
	 sY96Sa0hJg45jt5o/5pg1oqNCV6r2V/7Pdb2/Vz/8VioCSL1RLLzrJ9+/r6TEDNn9V
	 wafrdFWaZuV6w==
Message-ID: <sashiko-outbox-281861@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 08/19] landlock: Check supervisor ruleset for
 non-refer FS accesses
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261221145202.843816-9-m@maowtm.org>
References: <20261221145202.843816-1-m@maowtm.org>
 <20261221145202.843816-9-m@maowtm.org>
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
- [High] landlock: synchronous iput() in
  landlock_release_supervisor_committed_cache()
- [Medium] landlock: hierarchy cacheline false sharing in check_paths()
- [Medium] landlock: refcount contention and false sharing in supervisor
  committed rules
--

commit 2cce364b7d4f81bb5153f63c48bdd21561156c3d
Author: Tingmao Wang <m@maowtm.org>

landlock: Check supervisor ruleset for non-refer FS accesses

This commit adds supervisor ruleset checking to non-refer filesystem access
checks by capturing a stack-allocated snapshot of committed supervisor rules
in check_paths_supervised() and unmasking them during the pathwalk.

> diff --git a/security/landlock/fs.c b/security/landlock/fs.c
> index 3653ecf7ccaf8..b476067f7ebc7 100644
> --- a/security/landlock/fs.c
> +++ b/security/landlock/fs.c

[ ... ]

> @@ -1063,6 +1082,33 @@ is_access_to_paths_allowed(const struct path_acces=
s_check_data *const data)
>  	return allowed_parent1 && allowed_parent2;
>  }
> =20
> +#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
> +/* Keep the snapshot array off the unsupervised call path's stack. */
> +static noinline bool
> +check_paths_supervised(struct path_access_check_data *const data)
> +{
> +	struct supervisor_committed_cache cache;
> +	bool allowed;
> +
> +	landlock_capture_supervisor_committed_cache(data->domain, &cache);
> +	data->supervisor_cache =3D &cache;
> +	allowed =3D is_access_to_paths_allowed(data);
> +	data->supervisor_cache =3D NULL;
> +	landlock_release_supervisor_committed_cache(&cache);
> +	return allowed;
> +}
> +#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */

[Severity: High]
Can landlock_release_supervisor_committed_cache() synchronously run final
iput() while VFS callers hold directory i_rwsem and superblock write
protection?

VFS hooks such as filename_unlinkat() hold mnt_want_write() and parent
directory i_rwsem across security_path_unlink(), and explicitly defer
iput() until after end_dirop().  If a supervisor commits while a pathwalk
holds a snapshot, the snapshot can end up with the final reference:

CPU0                                CPU1
filename_unlinkat()
  mnt_want_write(sb1)
  start_dirop() /* dir->i_rwsem */
  security_path_unlink()
    check_paths_supervised()
      landlock_capture_...(&cache)
                                    landlock_commit_supervisor()
                                      rcu_replace_pointer(...)
                                      synchronize_rcu()
                                      put_committed_supervisor_rules(old)
      is_access_to_paths_allowed()
      landlock_release_...(&cache)
        put_committed_...(old)
          landlock_free_rules()
            release_inode()
              iput(inode_on_sb2)    <-- evict_inode() under dir->i_rwsem

If the superseded snapshot held the last reference to an unlinked inode on
a frozen superblock sb2, ext4_evict_inode() blocks in sb_start_intwrite()
while holding sb_start_write(sb1) and dir->i_rwsem, deadlocking freeze/thaw
or waiters on that directory.  Even without a frozen superblock, this shifts
unbounded rule-tree teardown and eviction I/O onto unrelated syscalls.

Deferring landlock_free_rules() to a workqueue on the final reference drop,
like landlock_put_domain_deferred(), would avoid synchronous teardown here.

> +
> +static bool check_paths(struct path_access_check_data *const data)
> +{
> +#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
> +	if (data->domain->hierarchy->has_supervisor)
> +		return check_paths_supervised(data);
> +#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
> +
> +	return is_access_to_paths_allowed(data);
> +}

[Severity: Medium]
Does reading data->domain->hierarchy->has_supervisor here introduce an extra
pointer chase and cacheline false sharing on every unsupervised filesystem
check?

struct landlock_hierarchy is a separate allocation that allowed path checks
did not previously touch.  Its has_supervisor bitfield shares the first
64-byte cacheline with atomic64_t num_denials (incremented on every denial
in landlock_log_denial(), even when quieted) and refcount_t usage, so
concurrent denials or child-domain churn bounce this cacheline across CPUs.

Storing has_supervisor directly in struct landlock_domain would avoid both
the extra dereference and false sharing with hierarchy->num_denials.

[ ... ]

> diff --git a/security/landlock/supervisor.c b/security/landlock/superviso=
r.c
> index c1d2c84e88ea0..3d4e4bbbe7442 100644
> --- a/security/landlock/supervisor.c
> +++ b/security/landlock/supervisor.c

[ ... ]

> +void landlock_capture_supervisor_committed_cache(
> +	const struct landlock_domain *const domain,
> +	struct supervisor_committed_cache *cache)
> +{

[ ... ]

> +			committed =3D landlock_get_supervisor_committed_rules_rcu(
> +				supervisor);
> +			if (committed)
> +				refcount_inc(&committed->usage);
> +			cache->rules[layer] =3D committed;

[Severity: Medium]
Will refcount_inc(&committed->usage) and the matching decrement in
put_committed_supervisor_rules() create global atomic contention and false
sharing for multi-threaded supervised workloads?

Unlike path_get(), which uses per-CPU mount counts and per-dentry lockrefs,
committed->usage is a single global counter per supervised layer shared by
all threads and descendant domains.  Inside
struct landlock_committed_supervisor_rules, usage shares a 64-byte cacheline
with rules, allowed_permission, and quiet_permission, so every supervised
filesystem syscall dirties the cacheline read during rule lookups and RCU
checks.

In addition, check_paths_supervised() acquires and releases these refcounts
before is_access_to_paths_allowed() handles cheap early returns like
is_nouser_or_private() or empty access requests.

Using percpu_ref or SRCU would avoid hot-path atomic contention; at minimum,
placing usage on its own cacheline and checking early-return conditions
before capturing the cache would avoid false sharing and unneeded atomics.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221145202.8438=
16-1-m@maowtm.org?part=3D8
