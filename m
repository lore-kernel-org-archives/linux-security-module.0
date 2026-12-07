Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676192;
	b=R2dTMvhcJps1gZauQxV5RAAq9Ktp3z/LIT6nSj5wn67H2LCGlrdkwrtYGspqmHd1Opbn
	 p7R2FaUe9rR9VdiGAsp8HvhXopC2JlpVp0iFiyIegGHAsdvi16DvaV3l1bGyDqgh0mFPd
	 xZ/ff86nBmWmXgcIOYtSmbZMms+Wpy6GvjCZWl5SeKS1qVUOO30JJqIkKaUbKIr1bad2P
	 wWh3o7JtzMlrgyxr41qor5mtH2puAp8l3yotyKAZIgchAsWYx+edDZFt6a4bq0CKXfMgO
	 jYBvTdoIru2TEIKTchvRzG6LiyCIrDL5YJrkzYHrH/+ci9lc+B0LYkb9wmW09GoX0Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676192;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Q+/+FghYEAwn9xexJV3kZNQYF08Tquh1FxbVbcvDDlo=;
	b=Pn5NU0agPrSzW/ZVR5rJa4qO1IyaTvfxK+tmqRig0pNlCvXqMpzKT1mPHBvX8SNQPLW9
	 iW+goqiodps6U4qVr5JLCOyz4RP55NwEGbOyL88MBEyDEeZgt0nJcQyOCEcCfpNCq+wfQ
	 LLj9BMnTvqUpGnzHPfOVnE2d+h2dHgo9VB6hAcaJifhtr49O6EXsUve5tNZJ4aF/NKkIv
	 aMFGu6iKwlXJ9pwIq/wetLoHoH99u2y5aRvAAvcNPNsExd1/keRhCzu99ITJkXrN0BZTt
	 Mi0bQbjJqaK178bfmbDVhTNOJBbtRD3mDu0EhX0OHgUG245wmTvi58oyC46XDAgiW7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPDHWXWX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC1F606A68B
	for <linux-security-module@vger.kernel.org>; Mon,  7 Dec 2026 20:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPDHWXWX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 848E11F00936
	for <linux-security-module@vger.kernel.org>; Mon,  7 Dec 2026 20:43:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796676192;
	bh=Q+/+FghYEAwn9xexJV3kZNQYF08Tquh1FxbVbcvDDlo=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=BPDHWXWXjoAFdRFaGxHkxxjhvpGRg7sB7FYxH1Uu3+UK6hyGI94wkqUvlydSCGGpb
	 LNhlUvJuTZqJMGV5JW3PrBYi7wFgucP5rM/YUStQRHuEzEZgUFEc2FqUOnwJQXff4r
	 lX0URhKLrEKFIxjP7jqPRk0Wab5YQW5+fBLeks/VKiDatI0veC0xfZl+87Cg6i9ngu
	 5p2T/3QdGauPu0ALNvA72HEwi8wtqmTn8C4OfuPQsZQZBW6WnUvNoN6py2qB/emyXO
	 lx7oDPppevDF91r3NWrkMydS2aw2VMIB3f+SufPRM96Xk4wVyEI6XEfexeNdXCivx8
	 RtXhyfsw+fktQ==
Message-ID: <sashiko-outbox-255053@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/14] KEYS: trusted: Embedded TPMKey policy
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261207163555.1045690-1-jarkko@kernel.org>
References: <20261207163555.1045690-1-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:43:12 +0000
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 14-patch series:

- Patches 1-4, 7, and 9-11: no issues found.
- Patch 5 ("tpm2-sessions: Re-orchestrate tpm2_read_public() use"): 4
  potential issues (1 High, 3 Low)
- Patch 6 ("tpm-buf: Make tpm_buf_read*() fallible"): 1 potential issue
  (1 Low)
- Patch 8 ("tpm: Export tpm2_create_primary()"): 1 potential issue (1
  Low)
- Patch 12 ("KEYS: trusted: Verify embedded TPMKey policies"): 3
  potential issues (1 High, 2 Medium)
- Patch 13 ("KEYS: trusted: Replay embedded TPMKey policies on un..."):
  1 potential issue (1 Low)
- Patch 14 ("docs: trusted-encrypted: Describe TPMKey policies"): 3
  potential issues (3 Low)

Detailed reviews have been sent as separate replies to patches 5, 6, 8,
and 12-14.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207163555.1045=
690-1-jarkko@kernel.org
