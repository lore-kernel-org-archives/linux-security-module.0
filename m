Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965317;
	b=M7wkjHfNsZZMR9dIWqyO1SqapmbZEgvLgKSqHLTCiXcNKlvj4pJ/XgnJIM88BNOcj+w8
	 1PtWgQQViK13cF1vB2viACSUoZI8pSl0WzjiooL3V9WgZrwrjrS4Up+zDLCMrFo6pprTk
	 xpoDlL9n2pJlMZhHL3n8384eGhl7WuLw9wwhLQrcTjxxljWguhdjhDZcjomPaCACqPeCb
	 kHFtwrhWaSuT0sopYcy8S5wOq1wQiZ8mM1ZjMZB/Q4Fv5+s+A333HQa6/HIr1NmZg0qO+
	 je+Mw0ZuwSKU8haNSlqqSCsTITK9AvEHKJtyiMM5DON9ADLOrsLPGwW4aJqdnJHHo8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KBvBCiCQfzgrHdcf3li445kiW2WaM8equkDoDyMaC/o=;
	b=mjnWuf8oh1wO3GYe8CgRKPoqqo2DJMRBSoZVYzXISx1/IoN9UOGgR70dejk3xosK10Y2
	 uqGYryLQTPp29i+chX61T475jH33QPnt4q9OLpfHvZUvQNL/fZDcILfnjW2wsNFULmI/0
	 R0wzyyOIdfSIrJyMMe89Lu22rnz/p7HpbJq0gs9sBcmI8t5VnU8pDSi3sn3HhvqLGN5rU
	 I0FS6kFF57Q7Sjjl7W9eyLH1Mn/GD2+9CYoe73n37WxA7j+5A9Gef6V9PANdb82NqpXx3
	 EvMg4D7XR6fv9AGtnayhbKoexAGsB9qqdPvDM4UgnokJNLgZjvmBxXQpRSK5AoLz8mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H8TUYILy;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62662606A337
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 18:48:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62662606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H8TUYILy
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b8fcc245baso10893067b3.0
        for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 10:48:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797965316; x=1798570116; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KBvBCiCQfzgrHdcf3li445kiW2WaM8equkDoDyMaC/o=;
        b=H8TUYILy2YkbKWVBdRcShqKZKktEzv05/MD3FMWtWqQX+aks55yScVEHfl03LXJ1eO
         v7J+GDBoQf8PfloDrJjbPjpMujDiN9DQbzeUoXsssGzhr65emq/yEeASYlKGG/03vvR8
         PUA6JKPXnnbL86k+L3vGaBS5ZwkkjbQKnPaIxA0Zm1Bm2ZE4O0O3yvlOoReZEIKs8eAi
         XrDxihbQUDsktdz9KWVGb7kcm9nvQyV9MvNpDxW3lkwn4Kr77LhgsFqCd9Onkucr9+6b
         jY02M44r4dG9udk9dPgTHJPsxRxQA4hqtL/4D7H4/gYvl5vGLTIm+/ePMH2aHiw7tyb2
         SKzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797965316; x=1798570116;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KBvBCiCQfzgrHdcf3li445kiW2WaM8equkDoDyMaC/o=;
        b=Wsuprgpf/swUZCnMCaVYW4p+nxyRx2CCxEDF0ygUVXX6LLSwyE8hc/XHuAzmXSBQ8s
         9cKrW53iL0GYnbbAdas9y7zqWCECKk8YeYSCdsNv1u4J1jrYyI/ueM3UsdXtHpcnef1o
         Ey0ziexLLijJtk4XVmO3wLLe4eQx7PUaGX/O3YzsJZXwTr4u1k+DFZwaHxvzUvKNZOCC
         +QFLVUHurIw5WjDxaXNstOqJMHhjmkewlbqIXGZ6/TDY3rzA68rBuMv5XTGON2GQwJlz
         TsPzvW07JQFDyHG8IkaR/smoJ25165pIWMI2PJgxeBUy84tPO1fCYKUieQvAWZQ1nQhl
         z0AQ==
X-Forwarded-Encrypted: i=1; AL+hErGld6qR1M8tX1WNlnwzRIY9iWBcAL9N+9w73nrcbF9yE41rwlrzXYnNNoliZEaAwT7AArwZxW1rrq0+djjxxJ2SWobdVjg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoHy6+Jae9oYJEAAvWM5gv7o8X7afvNqdD8MtSM1LY8xhVBXPT
	aKu1LZf7bFi3fMFlvPDbzqpX0ZFMZA+ePFbDViV1naMpSjn9IPJNTNvQ
X-Gm-Gg: AZFdTZeu0BvC9kQN59aheuiRCSfJTD6dHuNooznG5e4n77Y+5TioQvYHQCdsfpD/Xaz
	4C44CMkVv9YLUTfufsew4q5LvylPY8wPrm3ySvHRoLYTpsgxZd7sR5bNDK0JAJ/HKEg6dqr+jTt
	pfHSJ/gV+kyHR70D1f/6wX0GtEOBE/vwPVESxzdtDM1eyZtqYMvhFXtDr9nMdPCTmXVVX4CN0Lo
	+DcwyC4axyOWZMIYW8CP33hUvp89dnUyLwSK8QjKuZ2yj1Xeebng23qdIjH3+xVl3vjRKTZoBNQ
	cY8FxEmEcJnlCO6DjPv9mbXhHUdyJwI1hNznxiX/wI79e5NryjabaXPWd7PPWJjFwYlo5Z/fCSd
	4yO4sU6P0YqwtTYA5UDbz7C636uB5z8PELhIN2tDYOH2CTnRV+dm7L8sKM/3K94/YC8DyI12Od6
	pDmLrud3DearEjQocXXXgjmt/WxMqBDHyQAYuocK83e0AFP9Wda2TCMP4l4uCvzkafYavPpmAOa
	YLxErUVbpQ1ZJZBV9QiR/m299rsgd2RlZj1DUJa+gRvDP9FVCJmZCXhviSDFW5JWbDYx4F10Oyl
	m9s6lm5IK+gzq3NqVlxyOvZs76Ey+SQ0GDT8dleNuA0qL4Y2ZkE6HFQ=
X-Received: by 2002:a05:690c:6e83:b0:8b8:f063:b9ef with SMTP id 00721157ae682-8b919297de3mr11475517b3.47.1797965316327;
        Tue, 22 Dec 2026 10:48:36 -0800 (PST)
Received: from suesslenovo ([24.176.128.175])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2efcbc0sm50969997b3.37.2026.12.22.10.48.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:48:36 -0800 (PST)
Date: Tue, 22 Dec 2026 13:48:35 -0500
From: Justin Suess <utilityemal77@gmail.com>
To: Tingmao Wang <m@maowtm.org>
Cc: =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
	=?utf-8?Q?G=C3=BCnther?= Noack <gnoack3000@gmail.com>, linux-security-module@vger.kernel.org
Subject: Re: [RFC PATCH v1 12/19] landlock: Implement
 LANDLOCK_ADD_RULE_INTERSECT
Message-ID: <ayrCfzl74Z_NYLv1@suesslenovo>
References: <20261221145202.843816-1-m@maowtm.org>
 <20261221145202.843816-13-m@maowtm.org>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221145202.843816-13-m@maowtm.org>

On Mon, Dec 21, 2026 at 02:51:46PM +0000, Tingmao Wang wrote:
> A landlock_add_rule() flag that allows removing previously added rules and
> access rights in existing rules.  This is intended to be used with the
> supervisor ruleset, in which dynamically taking away access is useful, but
> this API can also be used for "normal" rulesets too, for consistency.
> 
> The API works by "intersecting" the user-provided allowed access bits with
> the one in the existing rule (if any), and updating the rule with the
> result.  If a rule becomes empty (i.e. no access and not quiet), it is then
> removed from the rbtree.
The semantics here are specific to the quiet flag. What's the intended behavior
for future add_rule flags? Clearing quiet is harmless access-wise, but for a flag
that restricts access omitting it in an INTERSECT call would end up granting more
access.

So either we need to say "all rule flags are intersected" or annotate it
per-flag. I'd lean toward annotating it per flag, maybe with an explicit
opt-in #define mask annotating which flags can be intersected.

Something like:

  /* security/landlock/limits.h: rule flags LANDLOCK_ADD_RULE_INTERSECT may clear */
  #define LANDLOCK_MASK_INTERSECT_FLAGS	LANDLOCK_ADD_RULE_QUIET

  /* landlock_add_rule() */
  if ((flags & LANDLOCK_ADD_RULE_INTERSECT) &&
    (flags & ~(LANDLOCK_ADD_RULE_INTERSECT | LANDLOCK_MASK_INTERSECT_FLAGS)))
	return -EINVAL;

The mask itself could wait until there's a second flag, but I'd like the
doc to specify the intention from the start.

It should also mention that they need to explicitly pass QUIET again
when intersecting to keep it, which I feel like will be a common
mistake. (Intersecting to remove accesses but forgetting about the rule
flags)
> 
> The slightly involved KUnit test verifies that the intersect operation
> results in the correct rbtree.
> 
> Signed-off-by: Tingmao Wang <m@maowtm.org>
> ---
>  Documentation/userspace-api/landlock.rst |   4 +-
>  include/uapi/linux/landlock.h            |  11 +
>  security/landlock/ruleset.c              | 370 ++++++++++++++++++++++-
>  security/landlock/syscalls.c             |  74 +++--
>  4 files changed, 421 insertions(+), 38 deletions(-)
> 
> diff --git a/Documentation/userspace-api/landlock.rst b/Documentation/userspace-api/landlock.rst
> index 25c834f066d2..b1648a21e1a4 100644
> --- a/Documentation/userspace-api/landlock.rst
> +++ b/Documentation/userspace-api/landlock.rst
> @@ -431,8 +431,8 @@ A supervisor ruleset is created with the
>  
>  Rules are added to the supervisor ruleset using ``landlock_add_rule()``,
>  and must be explicitly committed using the ``LANDLOCK_IOCTL_COMMIT`` ioctl.
> -Any number of rules (including zero) may be added before a commit
> -operation:
> +Any number of rules (including zero) may be added or removed (via
> +``LANDLOCK_ADD_RULE_INTERSECT``) before a commit operation:
>  
>  .. code-block:: c
>  
> diff --git a/include/uapi/linux/landlock.h b/include/uapi/linux/landlock.h
> index a21c83dbf598..48de3d449805 100644
> --- a/include/uapi/linux/landlock.h
> +++ b/include/uapi/linux/landlock.h
> @@ -145,10 +145,21 @@ struct landlock_ruleset_attr {
>   *     allowed_access in the passed in rule_attr.  When this flag is
>   *     present, the caller is also allowed to pass in an empty
>   *     allowed_access.
> + *
> + * %LANDLOCK_ADD_RULE_INTERSECT
> + *     Instead of adding to the existing access rights or quiet flag for a
> + *     rule, intersect the existing access rights or quiet flag with the
> + *     values specified by the caller.  If the intersection results in an
> + *     empty rule (i.e. no access rights and not quiet), the rule is
> + *     removed.
> + *
> + *     This can be used to remove rules or reduce access rights on
> + *     supervisor rulesets.
>   */
>  
>  /* clang-format off */
>  #define LANDLOCK_ADD_RULE_QUIET			(1U << 0)
> +#define LANDLOCK_ADD_RULE_INTERSECT		(1U << 1)
>  /* clang-format on */
>  
>  /**
> diff --git a/security/landlock/ruleset.c b/security/landlock/ruleset.c
> index 3f1d06620e78..99bb483b15d9 100644
> --- a/security/landlock/ruleset.c
> +++ b/security/landlock/ruleset.c
> @@ -197,7 +197,7 @@ static void build_check_ruleset(void)
>   *
>   * When user space requests to add a new rule to a ruleset, @layers only
>   * contains one entry and this entry is not assigned to any level.  In this
> - * case, the new rule will extend @rules, similarly to a boolean OR between
> + * case, the new rule will extend @rules, similar to a boolean OR between
>   * access rights.
>   *
>   * When merging a ruleset in a domain, or copying a domain, @layers will be
> @@ -241,7 +241,11 @@ int landlock_store_rule(struct landlock_rules *const rules,
>  			continue;
>  		}
>  
> -		/* Only a single-level layer should match an existing rule. */
> +		/*
> +		 * If we match an existing rule, we either are extending a ruleset,
> +		 * or we are merging a ruleset into a domain.  Either case, we
> +		 * should only have a single layer to add.
> +		 */
>  		if (WARN_ON_ONCE(num_layers != 1))
>  			return -EINVAL;
>  
> @@ -264,8 +268,9 @@ int landlock_store_rule(struct landlock_rules *const rules,
>  			return -EINVAL;
>  
>  		/*
> -		 * Intersects access rights when it is a merge between a
> -		 * ruleset and a domain.
> +		 * Add the new layer to the existing rule (effectively intersects
> +		 * access rights) when it is a merge between a ruleset and a
> +		 * domain.
>  		 */
>  		new_rule = create_rule(id, &this->layers, this->num_layers,
>  				       &(*layers)[0]);
> @@ -343,27 +348,111 @@ static void build_check_layer(void)
>  	BUILD_BUG_ON(layer.access < LANDLOCK_MASK_ACCESS_FS);
>  }
>  
> +/**
> + * intersect_rule - Intersects with a stored rule in place, removing it if
> + * it becomes empty.
> + *
> + * @ruleset: The ruleset to operate on.
> + * @id: The target rule to intersect.
> + * @access: Access mask to intersect with the existing rule.
> + * @quiet: If false, clears the quiet flag on the rule.
> + *
> + * @ruleset must be locked by the caller.
> + *
> + * Return: 0 on success, negative error code on failure.
> + */
> +static int intersect_rule(struct landlock_ruleset *const ruleset,
> +			  const struct landlock_id id,
> +			  const access_mask_t access, const bool quiet)
nit: regardless of what you decide for the above questions, this should take
flags rather than a quiet bool to make it easier to extend.

Thanks,

Justin
> [...]
