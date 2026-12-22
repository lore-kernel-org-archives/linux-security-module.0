Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974799;
	b=sTDqGp/AL/bMj5bIywT28Mk/6Dv8srN6lIvAvr8Btlit5N09Lvz+YjoxXPizmfH6VUvh
	 EW5HAHj+s9QGzy09czIHyvwYyj6agKkMQ/4VJKP1ZGdNWOuZqhjdJBi8u5k/4e9NxKtKx
	 wLsCC0PSSqV/cP7dRLlAa3guer3NWpjMU5LxNroadERDI21FR9AjPKOutQ6QkooJcAcmq
	 mT8IT3T77+VcbqscpfXXU+yKlMDkhXpQCo4BI3lCAKRk1jT/4L329L9eLcsJ+MfO3TeI7
	 9up1Em+0uXSldqymaC+1vtMPJkn+DSvJC7RSy00JDr/kZIY/CKF2nTKt40Goz7ynAKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974799;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zVYVa8Thjkp5j8928u3gBPKniKUolQyy3EjvtbZDyt8=;
	b=g08iwFLGpkFDYRyKK7XkKQSQfKSuscTeoBhhnYIp9zCkiesz8SUmknUvPi4yRT1IJmYx
	 JdfW6vrWYtduuSf1aYnKvqS2pEwKyTO+a7IygVKtwR91tRZPmUEX+ykTiR+cJFr8dFRAc
	 EkwJ3ZAdUdRIMElsBDgU5B/Fl5cUm52TDBmrIpIk02BvMWs8TfFiPt4IOJTVlCsIcQi4L
	 UVmtXebZYvl0tWEJdka13sftWbGbCCPXiOZ1N0uUzn/AXj/ha5/lLzr/TwXD2Iuw6/LyU
	 as3ebRP5VyqrHco7kFOVs5qnpq0twDeQ058ZeYlhjyblM43o0ntT7C8COV6tLEQvRIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maowtm.org;
	spf=pass smtp.mailfrom=maowtm.org;
	dkim=pass header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=Qg2W1Mxl;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=A9UHAQBs;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B76606A31A
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 21:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15B76606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=maowtm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maowtm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=Qg2W1Mxl;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=A9UHAQBs
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailfout.phl.internal (Postfix) with ESMTP id 4AC17EC0300
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 16:26:38 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-08.internal (MEProxy); Tue, 22 Dec 2026 16:26:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maowtm.org; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797974798;
	 x=1798061198; bh=zVYVa8Thjkp5j8928u3gBPKniKUolQyy3EjvtbZDyt8=; b=
	Qg2W1MxlkDNcxzvGElwOgj2nUvO5jeVuzLClgXlsxibPexaP+Y3iXQ3GZBinLHBB
	D8D0B8LU+AfTrdSAkaPV42ETYspUFfabVBriNBAx2LN7XD6lKS5+uod8eYHbnmJV
	3ScTPZofzSUxoRW74ZzdqmAPQMwd9Jqcvq+b0BU7l27QKurKYMbt6Hro2+swjyw3
	kbQKS6DD8BizQkdVcVia7y7uMb+czuxtzV7m6lXDxiO9taXLnZFygkjbllZxNMHZ
	9NK1PVDrz+/H4OaAbA3ccySW9opY5dh5MXnEiJe3kvIWs8+9NVdz74sGjf+TF+Xw
	uqYl9VeF6RjRhOEf6h4zMQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797974798; x=
	1798061198; bh=zVYVa8Thjkp5j8928u3gBPKniKUolQyy3EjvtbZDyt8=; b=A
	9UHAQBsnWbyXfutY2pXFXDLV++hLj2SpKASRrguYd2Rc90K0v1Nuz4hd1GFpLv7s
	7Ct/GxLGjW+W27dEo9rQnYq3mhA/ikbxMBQU2qfN1q6mak9oH9WTjhWuYWsaZxKX
	W7QCpF+vdhe4s1Nt9ZKPJXYNYfVEoYeIuFrht1wkP1m5TzLDzW9J0jAr4eIDKujA
	KLzYQVMyhhYvBmvniKnLuNQP3Ok5DHHaBdXSWS10beqMnyC9MU9TujmZrP6z6tAm
	bgzBadcWZ6TfcNaalVraXcB7zxHJ6SDr68Y3JTcj947LiiLZaDH7opuN6jxfC1rQ
	Bp98ONC6SUG5grWSzdRYg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=maowtm.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797974798; d=maowtm.org;
	mf=PG1AbWFvd3RtLm9yZz4=;
	rt=PGxpbnV4LXNlY3VyaXR5LW1vZHVsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:n8sNAxoQQfkh62CDFxdbGqyjtBdNrxoZOc5IGKntkbs7neO
	rVkyYTyWb8Lc89rzc752L6ZvligCE1VTikNwFIqQSWVrXEWrvTF8S6ikqWV/BY9/
	+NohQmbrMQnep2raMdJLyVCKuJBFAThOHbjcmLEtdWkqYi2HbETFJEVIAN7+8Ony
	A+FthfIVABGAkkRs5+P67ZppTTdFq3gTlZYPC1VxyxXB8Utq69NtoXDQK9Xo/R8E
	VDotf2kQ+EDI5+MhdDMXxKmuxn5oq/N9n29vvQtl3TMNkIvvkXmzbNxcCDRPpc8k
	msmouqth/j9rzNacg7ku0zztY2eP74QfwY6D4Cw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:ZREM/N+QyBIfsJKwCqOe7qJ1feY6VDO0KXJYmhoOnE8=:F3F29omXoWn+gw6ra1Goc+VagTciK2OIU80ZUYlS+Ps=;
X-ME-Sender: <xms:Dusqa2CRQgIMZgMUoRDUbNDwiFVoclbhBApuGuBmM0J3l3JqnZsivA>
    <xme:Dusqa3jmomyW5dPBDqoRLMrLZR2pAx_j6uXYDnfwcEMIXqG2U-WSLblC4y3Gj5moD
    XPMgDMGFc-yHrgCYM7J9a8Y1RIVsOMVuzLxTAXzGzrkZXYGDPMrS7Cm>
X-ME-Received: <xmr:Dusqa-n-9ZD3ZysyU_h__D_R7tAsmFOOSHhi-6ndCYQYw4fv4AWhJja5gYfc1W8oj_Vfw14izbBCq6o1Dg>
X-ME-Proxy-Cause: dmFkZTEGcHlM9B33mTyFanL73XIxJ8MaRxmMCKUo3AnyiupigFpy9pvNVA9708dYM3vRMM
    9pHhvbP3QnVrg/J4nC6ldg8GRsscPEFCM/BAsXBLog+ODc6B1ntmK9+LrLa0ZishWjSG17
    qorCoYbs6ppmYVxfXWyaUI7vVVUHR3AwOoS4itwWbAf2+vSuMS0Uvpqr1EDTzYX8E7KxiZ
    Jr6vgm6MXVkGpevKILrSqzAr2GF4xIbiB4FUhc9zwgZnNpHe+NiMcuZiU3eruFrXauXRw7
    tWpR3LPa3HuzxG52qsBbjBFkZtRugboxQJ/LO+EJTX244eCqBrWz8+mhkdkpxL7Qeg6DAR
    9dMFhSGhdjtyTfKwycgX3bTzAwA/HE/+5TUn07I6H62fpNP7uQy6WX5/oSHGHursSbACyE
    PVxSRAWKkpwhg5EaIBYXDHWu710zChGNeX43DQd8n6JvCWh6fFs6yWQMhJiVFv1YrJThPH
    yV673sHoOkIS5Z0phgWff9e3/wVAPsD0npAmhHTNdLMc9u98JaLemtwV3d6sYJNZQhWJsg
    yTlst7iJc5CBhlsk5B9ax0yA2qCqABqpXLBOAPrvux5BgWvAmU2sIQhBkwLN1BX6KaxtHp
    abcGdrcSjaPjRpy2BW0A1oUWDsrWV9jvzeKsace9Mzrvnvu1vinLlm+fp1jQ
X-ME-Proxy: <xmx:DusqazrtrqHy4mbwM5HmOhUoYKZ2RnDgISKjq2zNhMGb2A0K-HSa3Q>
    <xmx:Dusqa3FTVqu0DKJqxN6HlmC3dTVjYY5GETWsAVk2CfhiEbZeqDmlKw>
    <xmx:Dusqa_xae7vcmzRfOE14rccuFDSNBl2aIldYQjRSwHAo738ynD_H-Q>
    <xmx:Dusqa8o4f5fgHPOLe7wDxvafwV9q1QWAoP1e8vIfhMLoTyLOiagDIg>
    <xmx:Dusqa1ho5PvFZuoyuBkKmQRIeiIhQPoNaTdAJ-gjZYlkhOYQWN7vHFGG>
Feedback-ID: i580e4893:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 16:26:37 -0500 (EST)
Message-ID: <cf96103c-f134-4c65-a9a9-50bd8f0b27b7@maowtm.org>
Date: Tue, 22 Dec 2026 21:26:37 +0000
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v1 12/19] landlock: Implement
 LANDLOCK_ADD_RULE_INTERSECT
To: Justin Suess <utilityemal77@gmail.com>
Cc: =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>,
 linux-security-module@vger.kernel.org
References: <20261221145202.843816-1-m@maowtm.org>
 <20261221145202.843816-13-m@maowtm.org> <ayrCfzl74Z_NYLv1@suesslenovo>
Content-Language: en-US
From: Tingmao Wang <m@maowtm.org>
In-Reply-To: <ayrCfzl74Z_NYLv1@suesslenovo>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/22/26 18:48, Justin Suess wrote:
> On Mon, Dec 21, 2026 at 02:51:46PM +0000, Tingmao Wang wrote:
>> A landlock_add_rule() flag that allows removing previously added rules and
>> access rights in existing rules.  This is intended to be used with the
>> supervisor ruleset, in which dynamically taking away access is useful, but
>> this API can also be used for "normal" rulesets too, for consistency.
>>
>> The API works by "intersecting" the user-provided allowed access bits with
>> the one in the existing rule (if any), and updating the rule with the
>> result.  If a rule becomes empty (i.e. no access and not quiet), it is then
>> removed from the rbtree.
> The semantics here are specific to the quiet flag. What's the intended behavior
> for future add_rule flags? Clearing quiet is harmless access-wise, but for a flag
> that restricts access omitting it in an INTERSECT call would end up granting more
> access.
> 
> So either we need to say "all rule flags are intersected" or annotate it
> per-flag. I'd lean toward annotating it per flag, maybe with an explicit
> opt-in #define mask annotating which flags can be intersected.

I think it makes sense to say that an INTERSECT will clear any flags not
provided in that attr of that call.  Persumably more flags can only end up
in the ruleset if the application actually provides them, in which case the
application is already aware of the other flag, and can just remember to
provide it to INTERSECT should it not want them cleared.

I think then maybe I would prefer to go with:

     * %LANDLOCK_ADD_RULE_INTERSECT
     *     Instead of adding to the existing access rights or rule flags for a
     *     rule, intersect the existing access rights or rule flags (such as
     *     quiet) with the values specified by the caller.  If the intersection
     *     results in an empty rule (i.e. no access rights and no rule flags),
     *     the rule is removed.  This can be used to remove rules or reduce
     *     access rights on supervisor rulesets.

> 
> Something like:
> 
>   /* security/landlock/limits.h: rule flags LANDLOCK_ADD_RULE_INTERSECT may clear */
>   #define LANDLOCK_MASK_INTERSECT_FLAGS	LANDLOCK_ADD_RULE_QUIET
> 
>   /* landlock_add_rule() */
>   if ((flags & LANDLOCK_ADD_RULE_INTERSECT) &&
>     (flags & ~(LANDLOCK_ADD_RULE_INTERSECT | LANDLOCK_MASK_INTERSECT_FLAGS)))
> 	return -EINVAL;
> 
> The mask itself could wait until there's a second flag, but I'd like the
> doc to specify the intention from the start.
> 
> It should also mention that they need to explicitly pass QUIET again
> when intersecting to keep it, which I feel like will be a common
> mistake. (Intersecting to remove accesses but forgetting about the rule
> flags)

I will leave the explicit warning unwritten for now since the result of
losing a quiet flag is fairly easy to see, but probably when you implement
the no_inherit flag we can have an explicit warning about not accidentally
allowing accesses by forgetting to include any previously set no_inherit
flag in INTERSECT calls.

>>
>> The slightly involved KUnit test verifies that the intersect operation
>> results in the correct rbtree.
>>
>> Signed-off-by: Tingmao Wang <m@maowtm.org>
>> ---
>>  Documentation/userspace-api/landlock.rst |   4 +-
>>  include/uapi/linux/landlock.h            |  11 +
>>  security/landlock/ruleset.c              | 370 ++++++++++++++++++++++-
>>  security/landlock/syscalls.c             |  74 +++--
>>  4 files changed, 421 insertions(+), 38 deletions(-)
>>
>> diff --git a/Documentation/userspace-api/landlock.rst b/Documentation/userspace-api/landlock.rst
>> index 25c834f066d2..b1648a21e1a4 100644
>> --- a/Documentation/userspace-api/landlock.rst
>> +++ b/Documentation/userspace-api/landlock.rst
>> @@ -431,8 +431,8 @@ A supervisor ruleset is created with the
>>  
>>  Rules are added to the supervisor ruleset using ``landlock_add_rule()``,
>>  and must be explicitly committed using the ``LANDLOCK_IOCTL_COMMIT`` ioctl.
>> -Any number of rules (including zero) may be added before a commit
>> -operation:
>> +Any number of rules (including zero) may be added or removed (via
>> +``LANDLOCK_ADD_RULE_INTERSECT``) before a commit operation:
>>  
>>  .. code-block:: c
>>  
>> diff --git a/include/uapi/linux/landlock.h b/include/uapi/linux/landlock.h
>> index a21c83dbf598..48de3d449805 100644
>> --- a/include/uapi/linux/landlock.h
>> +++ b/include/uapi/linux/landlock.h
>> @@ -145,10 +145,21 @@ struct landlock_ruleset_attr {
>>   *     allowed_access in the passed in rule_attr.  When this flag is
>>   *     present, the caller is also allowed to pass in an empty
>>   *     allowed_access.
>> + *
>> + * %LANDLOCK_ADD_RULE_INTERSECT
>> + *     Instead of adding to the existing access rights or quiet flag for a
>> + *     rule, intersect the existing access rights or quiet flag with the
>> + *     values specified by the caller.  If the intersection results in an
>> + *     empty rule (i.e. no access rights and not quiet), the rule is
>> + *     removed.
>> + *
>> + *     This can be used to remove rules or reduce access rights on
>> + *     supervisor rulesets.
>>   */
>>  
>>  /* clang-format off */
>>  #define LANDLOCK_ADD_RULE_QUIET			(1U << 0)
>> +#define LANDLOCK_ADD_RULE_INTERSECT		(1U << 1)
>>  /* clang-format on */
>>  
>>  /**
>> diff --git a/security/landlock/ruleset.c b/security/landlock/ruleset.c
>> index 3f1d06620e78..99bb483b15d9 100644
>> --- a/security/landlock/ruleset.c
>> +++ b/security/landlock/ruleset.c
>> @@ -197,7 +197,7 @@ static void build_check_ruleset(void)
>>   *
>>   * When user space requests to add a new rule to a ruleset, @layers only
>>   * contains one entry and this entry is not assigned to any level.  In this
>> - * case, the new rule will extend @rules, similarly to a boolean OR between
>> + * case, the new rule will extend @rules, similar to a boolean OR between
>>   * access rights.
>>   *
>>   * When merging a ruleset in a domain, or copying a domain, @layers will be
>> @@ -241,7 +241,11 @@ int landlock_store_rule(struct landlock_rules *const rules,
>>  			continue;
>>  		}
>>  
>> -		/* Only a single-level layer should match an existing rule. */
>> +		/*
>> +		 * If we match an existing rule, we either are extending a ruleset,
>> +		 * or we are merging a ruleset into a domain.  Either case, we
>> +		 * should only have a single layer to add.
>> +		 */
>>  		if (WARN_ON_ONCE(num_layers != 1))
>>  			return -EINVAL;
>>  
>> @@ -264,8 +268,9 @@ int landlock_store_rule(struct landlock_rules *const rules,
>>  			return -EINVAL;
>>  
>>  		/*
>> -		 * Intersects access rights when it is a merge between a
>> -		 * ruleset and a domain.
>> +		 * Add the new layer to the existing rule (effectively intersects
>> +		 * access rights) when it is a merge between a ruleset and a
>> +		 * domain.
>>  		 */
>>  		new_rule = create_rule(id, &this->layers, this->num_layers,
>>  				       &(*layers)[0]);
>> @@ -343,27 +348,111 @@ static void build_check_layer(void)
>>  	BUILD_BUG_ON(layer.access < LANDLOCK_MASK_ACCESS_FS);
>>  }
>>  
>> +/**
>> + * intersect_rule - Intersects with a stored rule in place, removing it if
>> + * it becomes empty.
>> + *
>> + * @ruleset: The ruleset to operate on.
>> + * @id: The target rule to intersect.
>> + * @access: Access mask to intersect with the existing rule.
>> + * @quiet: If false, clears the quiet flag on the rule.
>> + *
>> + * @ruleset must be locked by the caller.
>> + *
>> + * Return: 0 on success, negative error code on failure.
>> + */
>> +static int intersect_rule(struct landlock_ruleset *const ruleset,
>> +			  const struct landlock_id id,
>> +			  const access_mask_t access, const bool quiet)
> nit: regardless of what you decide for the above questions, this should take
> flags rather than a quiet bool to make it easier to extend.

Good point, fixed, thanks.

> 
> Thanks,
> 
> Justin
>> [...]
