Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865386;
	b=qpBvdPeA+i5+Syy+nau0UPPBzu8M5jl8JudXFUOuqGbqYqgob8zVipEPg/EMSDL0UOfN
	 v341a8p6RTqC2iPqdtQ8fkbZXXHXvEEAXQpJw+Rq3L2vA07fw9+KzILdUQij6R+FIMS2E
	 tY+619Q6dtrMNtvtmZ422zTu5zFkV48eu/uZ0oDgXORX+8D8GJmaJ/HV7K0g7oSfpT1Hp
	 rurYmz/1VGCWO9ND/bNqkicUL7GfCao2HEmitS6zLs1Mcj6Fa279DDk2Vru1f+RF9CabV
	 eWgYrxLTCGGwYxuxrF3z2zFyUUDGW2++66vde4kIY/Vki74ycwA46/re060bg+K2ohw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865386;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qCjhkYiyZoeTKmvWmODoV+0UlTdw8qT2Olke/d4XVjU=;
	b=FYAlA6eTa9xvMuGBDx4+Q2WQVvTIyns8s8qgv0IMskC/pkBFvrVwyd/KKaZ3QTwTflJ1
	 QisYUzRyjuvs/6P5cVoJ7B5XVk6gGdloMW9i6j+UqqW7OeiUOsGHjnzAWBPrgHDJJZqRT
	 S2WcDPoZaKrNksFxnlyFG9GIePkCIMN59jhC/5gNDBlzJz5EzQmEFUSvbKyunDgi5p9a9
	 sWLGaUf4Hor1bozuB1+/B6GU2GnoV5N3iTwM0p57hqSN5cz++WaJTmccKmVRs21NZhXr8
	 EbFGnx0CuFWVU13K5vySyepHlZdT9naAYQzzqNR1Cv0lv2n00PAzVBSBHlO6WpB1V1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NKyU/PT/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5650606A31A
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 15:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NKyU/PT/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A97331F000D9
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 15:03:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797865386;
	bh=qCjhkYiyZoeTKmvWmODoV+0UlTdw8qT2Olke/d4XVjU=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=NKyU/PT/gRXUG0zSyaovxZU/Ndhf/KecHnmtDNTBChV3wN/hTxxB8zh2C1rr6FZAH
	 Fm8QlM8PQlR2NQLGlKDoU4ZI7DfXSbkrjOzwzl9xpQbsJtM/NsaNy34GXTqDgPN30l
	 PXjG/xNK9OKO+5cyDWI0W0RlLvwOgdFs0Zo+LkUNCzjQHKeVxPMxjzsbSvgc5RC7/B
	 5u9z3f4062Pj85tHJcs4wLMQjyPoUEohLzMHe13IMf0O0rsvcb2Ll/JMOzGKnfN+s1
	 q1lzfK0CZLWMkQHwi+dnoz+kN7vTd7ttQyj23uxgZM9D0yDPhgfwqOzX2kClqflcn/
	 iB7R4VpruEh1g==
Message-ID: <sashiko-outbox-281853@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 13/19] landlock: Add tracing for the intersect
 flag
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261221145202.843816-14-m@maowtm.org>
References: <20261221145202.843816-1-m@maowtm.org>
 <20261221145202.843816-14-m@maowtm.org>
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
Date: Mon, 21 Dec 2026 15:03:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] landlock: TP_STRUCT__entry padding holes in namespace/capability
  tracepoints
--

commit 6b99acd9c11f014c00fb26e48e74ed5cfd543b4b
Author: Tingmao Wang <m@maowtm.org>

landlock: Add tracing for the intersect flag

This commit adds the intersect flag to _LANDLOCK_ADD_RULE_FLAG_NAMES,
exposes the flags field in the landlock_add_rule_namespace and
landlock_add_rule_capability tracepoints, and updates the Landlock tracing
selftests.

> diff --git a/include/trace/events/landlock.h b/include/trace/events/landl=
ock.h
> index 5892fa384264a..b5a391e7de18d 100644
> --- a/include/trace/events/landlock.h
> +++ b/include/trace/events/landlock.h
[ ... ]
> @@ -547,6 +548,7 @@ TRACE_EVENT(landlock_add_rule_namespace,
>  		__field(	access_mask_t,	permissions		)
>  		__field(	u64,		allowed_namespace_types	)
>  		__field(	u64,		quiet_namespace_types	)
> +		__field(	u32,		flags			)
>  	),
[ ... ]
> @@ -595,6 +599,7 @@ TRACE_EVENT(landlock_add_rule_capability,
>  		__field(	access_mask_t,	permissions		)
>  		__field(	u64,		allowed_capabilities	)
>  		__field(	u64,		quiet_capabilities	)
> +		__field(	u32,		flags			)
>  	),

[Severity: Low]
Should u32 flags be placed immediately after access_mask_t permissions in
both landlock_add_rule_namespace and landlock_add_rule_capability?

Because access_mask_t is u32, appending flags at the end leaves the 4-byte
internal hole after permissions unfilled and adds 4 bytes of trailing
padding, growing both tracepoint entry structs from 48 to 56 bytes.

That wastes 8 bytes per event in the ring buffer and leaves unwritten
padding bytes in raw ftrace and perf records, since perf_trace_buf_alloc()
only zeroes the trailing 8 bytes of its per-CPU buffer.

Moving flags right after permissions, matching landlock_add_rule_net_port,
packs both entries into 48 bytes with no padding holes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221145202.8438=
16-1-m@maowtm.org?part=3D13
