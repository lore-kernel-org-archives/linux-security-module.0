Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182265;
	b=Z4CmKmFmjr4z6Wdru2B19pBpttGpTJ+GHa/lJKEesK5bj2VPg6ET+bH795umvtoYfPWM
	 2yyxHt+vSC4FMQPz8X5HU74S1pAyBh6W2mIM86//YT9PtMkDxYi0yxClRY9gWknx+VKTJ
	 d9dkQf+GvCFdNHlyZ1oP+oeIM4WPUsL5sCbb8Lw5r4HHEvgzIp+zZjaP46hhv82UYX2O8
	 0DMUuofRjGRwcToZcVrIcrHS/JTxgDmsV768Z+AkRBX+5Sx6HCTnAP/ntxJaqrXq2c0Zu
	 ahnCGoI8SssgFVIsQl7twqNODbZM2E2a2iYe9RNL6x+nIx8Kx77dFy2P1eZ8oxbsOww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182265;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yJRxyWxm2jSSQU+fRLEbqgQ+Eumq7S5txCMVkcR9/J8=;
	b=nhp+X0y4z9Kor53TRF/ZuZKZLe12DMucQrU9oBcoVt5NaiRxnIsvitdeHQ52KWjD/moB
	 oJVkSipTI/p025Sh8ufwYjX3A1zifblRaZB+zdE3Iy0jyh+dFyj58XzhNgesX7UyPWjiN
	 2HUhNd/V/8sa+Ni0UWnoRb5mTWXx8LDkAnNm4MAN5URabElfXcgE43B59YM4kJaeXqizA
	 +MXMP/2GShwYb61aOxzk5c8tKNdk5Mk3t+hYzBZAQX25vl7lpqLRnd4ymZmYqUxzYT6WZ
	 ffw/7JCygCJoY2es32TH2qOymzR4Bparsife2KThiGlWZLAOc5M8oMPz8jvxc5vGXpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HbqPjCc8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 556BD606A688
	for <linux-security-module@vger.kernel.org>; Sun, 13 Dec 2026 17:17:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HbqPjCc8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0A2F1F01562
	for <linux-security-module@vger.kernel.org>; Sun, 13 Dec 2026 17:17:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182264;
	bh=yJRxyWxm2jSSQU+fRLEbqgQ+Eumq7S5txCMVkcR9/J8=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=HbqPjCc83aTPltiE52FQ1O3QUgX6LWCRZZA0G5X/z7E6ddt+7XsUVRswEHTSaBSMu
	 iJeFPrGhoN28OVhlJxTIufqimwYnWjt3KFnZ+Pi6NgKgXtbaWN1UYVAxNGjQN18Dm0
	 xVvMLXfJA5juYP4kUVVtvnWCmQVpT2Rw+3AWokgsy4JbWP9d5gBwJ7EOxJXj+FXyQR
	 b2Fh5vNxVyot1LfE5aV3nSkMIf0MAbAeiNTiwdrJHw91PPJJBALHacHH+qZINvuAht
	 1KkJkDX//VCglJn3KW2MbPMVCstOqeUAwKxCL0l2kH4wl4RKwk+4OABjDPbmjy/uU4
	 AhAfpg0VzC65Q==
Message-ID: <sashiko-outbox-267051@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tomoyo: check execute policy for AT_EXECVE_CHECK
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261213170421.632134-1-shawnq1@163.com>
References: <20261213170421.632134-1-shawnq1@163.com>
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
Date: Sun, 13 Dec 2026 17:17:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] tomoyo: AT_EXECVE_CHECK mutates policy state and leaks phantom
  domains
--

commit b41b5214a379fb146e42cedbb05ecab36c623dcb
Author: Shawn Shao <shawnq1@163.com>

tomoyo: check execute policy for AT_EXECVE_CHECK

This commit invokes tomoyo_find_next_domain() from
tomoyo_bprm_creds_for_exec() for AT_EXECVE_CHECK requests and skips
updating the current task's domain pointer when bprm->is_check is set.

> diff --git a/security/tomoyo/domain.c b/security/tomoyo/domain.c
> index eeaad421f15ba..4e61581b85dd8 100644
> --- a/security/tomoyo/domain.c
> +++ b/security/tomoyo/domain.c
> @@ -875,8 +875,8 @@ int tomoyo_find_next_domain(struct linux_binprm *bprm)
>   out:
>  	if (!domain)
>  		domain =3D old_domain;
> -	/* Update reference count on "struct tomoyo_domain_info". */
> -	{
> +	/* Check-only requests must not commit a domain transition. */
> +	if (!bprm->is_check) {
>  		struct tomoyo_task *s =3D tomoyo_task(current);
> =20
>  		s->old_domain_info =3D s->domain_info;

[Severity: High]
Does routing bprm->is_check through tomoyo_find_next_domain() permanently
leak struct tomoyo_domain_info and struct tomoyo_name objects into
tomoyo_domain_list?

Before out:, tomoyo_find_next_domain() still calls
tomoyo_assign_domain(ee->tmp, true), inserting a new domain with
is_deleted =3D=3D false.  Since bprm->is_check skips incrementing
domain->users, tomoyo_collect_entry() never reclaims these entries.

An unprivileged user calling execveat(2) with AT_EXECVE_CHECK on distinct
paths can grow kernel policy memory without bound under the default
zero tomoyo_memory_quota, or exhaust a configured quota so real execve()
calls fail with -ENOMEM, while permanently slowing tomoyo_find_domain().

Check-only requests also keep two other policy mutations: if
tomoyo_assign_domain() fails in non-enforcing mode,
old_domain->flags[TOMOYO_DIF_TRANSITION_FAILED] is permanently set,
suppressing future real transition-failure reports.

In learning mode, tomoyo_execute_permission() and tomoyo_environ() still
call tomoyo_supervisor() -> tomoyo_add_entry(), appending learned rules
to old_domain and to phantom domains that no task will ever enter.

For bprm->is_check requests, tomoyo_find_next_domain() could evaluate
execute, domain transition, and environment checks without creating
domains, mutating old_domain flags, or adding learning-mode entries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213170421.6321=
34-1-shawnq1@163.com?part=3D1
