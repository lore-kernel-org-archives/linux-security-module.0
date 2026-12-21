Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829486;
	b=d7LxyM1qM8b6ZQcr7l/fYATiM47t6bgePJdFU3QfRtSkAR5236+G0VSHMu1DVHxK/uyV
	 vN2V1I9gxQAOx4Kjl4nL2L0co5QtixcphsIk8dSIp8vltszo2Ugr32o3ldBR6X4fXpgps
	 QoCowaznNNqNY0R2RrmqdvEfJPiFwNbLseVwxw6RquZhOQD3FUx9NtCY0DvaDFIGou8ZN
	 1NUjYphnSPJiMnEjuEuiFYOyXkjkKwvMXjr7uAbtNGgg5CN6Vyjh3+kcyGClwXFFo1ORy
	 vuNl4r0NceJmt63iFGJkjmCtVg0WfWORu6IjElDQQN5VHBYcZ/mYojHM3xc2Ad1xn7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829486;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UNK819IaonjU3dz9F1wQiXmbRs9EFlJdMZQNihapnjc=;
	b=bNHXXStfFdKGDmryhtwgbsBbqO4GvvllZOG+DR4IcNLbiFq+co0I667SJp3Nw1lcXxrh
	 +gaMEiEMiCBvbudpoFZEWNSkO2waUtN2WChIafQDdFYK6AS/gsx3gSDFFyPjjf6DYa3R9
	 CPVwWrPXSxRrwekXXHl3cdZZSrVck2CHA8rqPtTtESNJfXY0XlLTznmIWufCUSbDiZ+w2
	 wkPq6GHW+nLu0Y3gPxUIKrw6o+Rqrdk0QBZL9ZX/zfuhvKaEacWKn+W+Seu3erY6AzIvK
	 oCgzCLDXJ6C7RZYb42d7xXt4jGfCQHB9wfpebec8KucrnGceS2jHjIH2mHpPNcJBXFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dieHFR0D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C536F606A689
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 05:04:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dieHFR0D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D92B1F000E7
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 05:04:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797829486;
	bh=UNK819IaonjU3dz9F1wQiXmbRs9EFlJdMZQNihapnjc=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=dieHFR0DXv18a2UG5zeGcHO9DWtqIcLmstjooxrLMVFde9Nf6RqTnoyvhCGpF8hPa
	 rfYEAaifln5JHcnPhdhlz9hGNj76qwQJzymOPM9SkQH1QVM/q70Eh8IS4BmnEHVsOO
	 gWACCK0ybdz6yNPwqOEmCaPHrcsRGWHdEHlcaLmlHaKf6eJAEbeIdPNiu1gwBPCSvO
	 rQT1xDMZFHZ7yT2u2M62XOt3f/aygzmYhMxBsyj9PHAJ2fdaHjQ9yfdUTf4JaF7SLf
	 PMsupetKEOju3dNB64QXssfoPhRfVfF71z1Jy71VVUigAGZQedQp2MYeWoq+7zlEKj
	 jnyzmhe8mxPxg==
Message-ID: <sashiko-outbox-280948@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf v2] bpf, lsm: Reject sk_storage helpers on untrusted
 hooks
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261221044017.2504294-3-bestswngs@gmail.com>
References: <20261221044017.2504294-3-bestswngs@gmail.com>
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
Date: Mon, 21 Dec 2026 05:04:46 +0000

> sk_clone() runs security_sk_alloc() and security_sk_clone() before
> clearing newsk->sk_bpf_storage or initializing newsk->sk_refcnt, and
> sk_prot_free() runs security_sk_free() after bpf_sk_storage_free().
> bpf_lsm_func_proto() exposes bpf_sk_storage_get() and
> bpf_sk_storage_delete() to all LSM hooks, and
> ARG_PTR_TO_BTF_ID_SOCK_COMMON accepts plain PTR_TO_BTF_ID without
> PTR_TRUSTED, so calling them from those hooks hits uninitialized or
> freed socket state:
>=20
>   BUG: KASAN: slab-use-after-free in bpf_sk_storage_get (net/core/bpf_sk_=
storage.c:244)
>   Read of size 8 at addr ffff88800ee8e500 by task python3/127
>   Call Trace:
>    <IRQ>
>    bpf_sk_storage_get (net/core/bpf_sk_storage.c:244)
>    bpf_prog_1d4816f59791fee8_check_sk_alloc+0x43/0x60
> [ ... ]
> Fixes: 30897832d8b9 ("bpf: Allow local storage to be used from LSM progra=
ms")
> Fixes: c0c852dd1876 ("bpf: Do not mark certain LSM hook arguments as trus=
ted")
> Reported-by: <co+c4bff1ab7d214997@bugs.sh>
> Suggested-by: Kuniyuki Iwashima <kuniyu@google.com>
> Signed-off-by: Weiming Shi <bestswngs@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221044017.2504=
294-3-bestswngs@gmail.com?part=3D1
