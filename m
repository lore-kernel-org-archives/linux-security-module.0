Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529608;
	b=R5cxEWhcftee4GDPknFLWQnXyQ4GLd5snzAtv0ihaGFSCeekJE1dnbfbUSbgg67zKFhH
	 eLf1FncrMY4XkABXv9YLx9jUJ17vKmiPiOa9+KldNSt/4Ru4QMYdpoSFPlYGqMySebmGp
	 rYofH0bF7b1gNycATIGH3e59KVJu5EcLmXexGPJzpYzNRHeGtSmqQWk8YsHGDRQnlhUEc
	 99qkD8P8a/oHBE+HpOFlSpOImF09e1q2rXY4Vb1GUYLty19CDqoBaxhUjpqxnp96yvXEQ
	 VlCufkcAeBiCosUt+96kz3BAuG6S7/mz7B56FfUu4XCQpYQoiEx3E7Nq4rOLsKi/MTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529608;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9bnpjaA1bKnX9CptQrek5tZAbJDCu0sMB9Em4lM7b68=;
	b=DGwQIa5h2pPMMC2s41K8cAIdi9Q1vsKQqSXV2yAr/lAJr4X6kJu7Hmfn1Nwl1uccqOQg
	 h3PC1wo207kMluoJzrX+gwqgcKsG0ss2ULVE+WotmLMiRhfqmarexiVUkjaBrBup7ak+Q
	 WqetSvDe9abwozkUeC/8TW7cDj5BL5Q8byoartvt6COi8LBxiJTj71rlCI5eypTcBShF7
	 tE6Ud7AzsHYdCP4mz+ZBigT4XB7WymNq/E0KvDc3g7KEXTgNBbvf8vPQyv+q+tLl5RBdk
	 S9hqUwmQQNWuYRtJNORPMkb9bmerEyO6eYDcUekPn5+Dk81vhCP3H9cFwnLjHV8AljA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANDEIUaN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05680606A31D
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANDEIUaN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 838FB1F000D9
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:46:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529607;
	bh=9bnpjaA1bKnX9CptQrek5tZAbJDCu0sMB9Em4lM7b68=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=ANDEIUaNYfda3KDm6VpS14CqF0eNv6Ft9XJqJm85Nc6v5WmPuXIBeWPVMtPwSOodJ
	 EciRoT3oWmpc0Kph3ArVTEO6aqvbQgIVochimXrpOKiQ8QFYtmdgwT2gELFWrpEy1B
	 YNrTs2BrX3DtJAY1+aC+DcBVHoIqYYeRV5Put4y9m77zQEsqJyI2iO8TrOYJ/IjrsL
	 1Io0NNZHjkSd7kdiG2GN/d1pfdHzShVKpcLo5fnTVPsBLzYZ+N0aUHVh4LjSRmF91o
	 Do0+cFtljvrPle0l+32d1XealjXfUnHe8qfsR3cLFhlLbt7ZBg1uKV8ls76Kf6i1FJ
	 AXPrr7Ky63muA==
Message-ID: <sashiko-outbox-275812@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 06/27] selftests/landlock: Fix the reported clock
 tick rate in fs_bench
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261217-selftests-refactor-v3-6-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
 <20261217-selftests-refactor-v3-6-1293e8d64a05@gmail.com>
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
Date: Thu, 17 Dec 2026 17:46:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/landlock: missing Fixes trailer for fs_bench clock
  rate fix
--

commit 4fca556770c2694ed709669462e9163ef5a2f125
Author: G=C3=BCnther Noack <gnoack3000@gmail.com>

> selftests/landlock: Fix the reported clock tick rate in fs_bench
>
> Since time is measured using times(2), ticks per second are obtained
> using sysconf(_SC_CLK_TCK) instead of CLOCKS_PER_SEC.  (c.f. times(2)
> man page)
>
> Signed-off-by: G=C3=BCnther Noack <gnoack3000@gmail.com>

[Severity: Low]
This fixes the clock tick rate reporting in fs_bench.  Should this
include:

  Fixes: 9adbe8935152 ("selftests/landlock: Add filesystem access benchmark=
")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-selftests-=
refactor-v3-0-1293e8d64a05@gmail.com?part=3D6
