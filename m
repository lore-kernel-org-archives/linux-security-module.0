Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865338;
	b=zFM3n22SC6w0F07a5NfLQQ/zrI7URIwBMXYgneI9iveNTvRCkJooIdE4NB+mGgP+FDKO
	 8T6FYwTOZbXWqUJC6Zcew+UQrgeKOQT7Xrsy3j81JjNkf6PuNtwSMKTgcnECzdbffkVJz
	 DXCiMAcuRIsdohxvj8cq2LLdr4ZXgUWcL96xF82rT+veZyhLPUKUQRgmZnEJZbSIwRTPP
	 c+Pnz8EgGOwsjWaS5JmOeSghHEzTYrygxX/CjLfmcLqOxs4VP8t8ochh8q3H64jYFbNTk
	 XzHY8l0VInOEvzpNpuWM7vToeq9oOdOOgPBLoYpaxdonkwjOuTmljDFx52IYxMWaHmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865338;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wlHGVgnCRbU4ZcCIIf6gQy4F9tpE41fYjbIKSYVpYi8=;
	b=36JCGRLilFO7bY7A/jtISuv8NZ51cJPxBob+DCcoo1QlFWNMMUFU8581kXzY1sOc1JLi
	 ywgqcwN5ftTxiWpeDBofKKYsggLAR2Am/FrUFH7O6RYJEvFX9+x1MCDdapAYvIwt09M0t
	 BCWoCiaZpTr1VsAe4T/OejjVZ1I0gYwaLrTysffSryDqoVz75azy3EQprYjmMQYKlX73u
	 zzK22VI4H1Rj4GnkR1ZSTJc4wVLT+ZVayp8B+XnnXcQAXFAlw62MD9oKsvschUzOBNcg2
	 598Haer6WqIEE281KaP2CD4iftR2/GFa53y+xj+nj7DB9ywVAOAhU9Lf13+a8rH3dxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XOaH8MNg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3800E606A338
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 15:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XOaH8MNg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D547F1F000D9
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 15:02:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797865337;
	bh=wlHGVgnCRbU4ZcCIIf6gQy4F9tpE41fYjbIKSYVpYi8=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=XOaH8MNgusQGDCBQ4oSP/GFKzSMgP92idUP7Eznh3IrJ4rZvCd1VupjVRHKePlpqQ
	 p70dJ07AHULe0OhN4qLYZAlO9Gi6wso99ZPEmUvFoCi9aO22a74pdGL2PAp9G9XV49
	 fEkz+pAq+P3HdmalqcABcxp/fwJr/r3u1P5x7yzTY5ZX+cYARD5zeOq2RGeDkScmni
	 CDpUCOw71TNgoJh5CYB19Q8KzAbgBiU/V8+UWccS/Gi0CzHR1AbhH5SsrO4F2j6P0A
	 Op3dnlS5Vo1l6eCB6xgKyqslhApIlpVHzFQWtOT1p01SU9Ok/lGjl+yWi5LQ3CoMY1
	 WPbZp8FzfkbbQ==
Message-ID: <sashiko-outbox-281849@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 11/19] landlock: Check supervisor ruleset for cap
 and ns permissions
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261221145202.843816-12-m@maowtm.org>
References: <20261221145202.843816-1-m@maowtm.org>
 <20261221145202.843816-12-m@maowtm.org>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] landlock: hierarchy false sharing in
  landlock_permission_is_denied()
- [Low] landlock: torn RCU read between permission denial and quieting
--

commit eb289878233a99c4678eddb3e61b76f088e843a3
Author: Tingmao Wang <m@maowtm.org>

landlock: Check supervisor ruleset for cap and ns permissions

This commit extends Landlock's capability and namespace permission checks
and denial quieting to consult committed supervisor rulesets, and copies
permission masks into the committed snapshot in landlock_commit_supervisor(=
).

> diff --git a/security/landlock/domain.h b/security/landlock/domain.h
> index f3bf3e256e108..54a3cba61d668 100644
> --- a/security/landlock/domain.h
> +++ b/security/landlock/domain.h

[ ... ]

> @@ -376,6 +401,10 @@ landlock_permission_is_denied(const struct landlock_=
domain *const domain,
>  			      const u64 request_value)
>  {
>  	ssize_t layer;
> +#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
> +	const struct landlock_hierarchy *hierarchy =3D domain->hierarchy;
> +	const bool check_supervisor =3D hierarchy->has_supervisor;
> +#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
> =20
>  	BUILD_BUG_ON(sizeof(permission_bit) > sizeof(u32));
> =20
> @@ -384,32 +413,50 @@ landlock_permission_is_denied(const struct landlock=
_domain *const domain,
>  		return domain->num_layers;
> =20
>  	for (layer =3D domain->num_layers - 1; layer >=3D 0; layer--) {
> +#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
> +		const struct landlock_hierarchy *cur_hierarchy =3D hierarchy;
> +		const struct landlock_committed_supervisor_rules *committed;
> +
> +		if (check_supervisor) {
> +			if (WARN_ON_ONCE(!hierarchy))
> +				return layer + 1;
> +			hierarchy =3D hierarchy->parent;
> +		}
> +#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
>  		u64 allowed;
> =20
>  		if (!(domain->layers[layer].handled.permissions &
>  		      permission_bit))
>  			continue;
> =20
> +		allowed =3D get_permission_member_mask(
> +			&domain->layers[layer].allowed, permission_bit);
>  		/*
> -		 * Current callers pass only permission types with an explicit
> -		 * case below.  The default catches a new caller missing its
> -		 * member mask.
> +		 * We immediately check if allowed & request_value without OR-ing
> +		 * it with any supervisor-provided values, as it is fast to do and
> +		 * allows skipping fetching of the supervisor rules altogether if
> +		 * the non-supervised ruleset already allows the request.
>  		 */
> +		if (allowed & request_value)
> +			continue;

[Severity: Medium]
Can reading domain->hierarchy->has_supervisor up front introduce cacheline
false sharing on hot capability checks?

On 64-bit systems, has_supervisor shares the first cacheline of struct
landlock_hierarchy with num_denials, which landlock_log_denial() updates
with atomic64_inc() on every denial.  Hot check_cap() calls will now bounce
that cacheline across CPUs even on non-supervised domains.

Eagerly walking hierarchy->parent before checking handled.permissions or the
static allowed mask also defeats the fast path below on multi-layer
supervised domains.  Deferring both the has_supervisor check and the parent
walk until a layer misses the static allowed mask would avoid both costs.

[ ... ]

> diff --git a/security/landlock/log.c b/security/landlock/log.c
> index c132b343f0ee0..f58f55fcb4259 100644
> --- a/security/landlock/log.c
> +++ b/security/landlock/log.c
> @@ -457,6 +457,41 @@ pick_access_mask_for_request_type(const enum landloc=
k_request_type type,
>  	}
>  }
> =20
> +/*
> + * Check whether a permission is quieted by either the domain itself or =
any
> + * supervisor rulesets attached to it
> + */
> +static bool
> +is_permission_quieted(const struct landlock_hierarchy *const youngest_de=
nied,
> +		      const access_mask_t permission_bit,
> +		      const u64 request_value)
> +{
> +	u64 quiet =3D get_permission_member_mask(
> +		&youngest_denied->quiet_permission, permission_bit);
> +	if (quiet & request_value)
> +		return true;
> +
> +#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
> +	if (youngest_denied->supervisor) {
> +		scoped_guard(rcu) {
> +			const struct landlock_committed_supervisor_rules
> +				*committed;
> +
> +			committed =3D landlock_get_supervisor_committed_rules_rcu(
> +				youngest_denied->supervisor);
> +			if (committed)
> +				quiet |=3D get_permission_member_mask(
> +					&committed->quiet_permission,
> +					permission_bit);
> +		}
> +		if (quiet & request_value)
> +			return true;
> +	}
> +#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
> +
> +	return false;
> +}

[Severity: Low]
Is there a torn RCU read between landlock_permission_is_denied() and
is_permission_quieted() when a supervisor commits a policy update?

landlock_commit_supervisor() publishes allowed_permission and
quiet_permission together in one snapshot, but the denial check and the
quiet check read committed_rules in separate RCU critical sections:

CPU0                                    CPU1
check_cap()
  landlock_permission_is_denied()
    rcu_read_lock()
    reads R1 (allowed=3D0, quiet=3D0)
    rcu_read_unlock()
    returns denied layer
                                        landlock_commit_supervisor()
                                          publishes R2 (allowed=3D1, quiet=
=3D1)
  landlock_log_denial()
    ...
      is_permission_quieted()
        rcu_read_lock()
        reads R2->quiet_permission  <-- suppresses log for R1 denial
        rcu_read_unlock()

A denied capability or namespace request can then be silently omitted from
audit and trace logs (or spuriously logged if R2 clears quiet while allowing
the permission).  Passing the quiet bit captured from the same committed
snapshot out of landlock_permission_is_denied() would keep both consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221145202.8438=
16-1-m@maowtm.org?part=3D11
