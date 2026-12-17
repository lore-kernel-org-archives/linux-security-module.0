Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529384;
	b=hD1c5aMYD70NLcv1M9jPT0+ztEDjt22crU83E6CUjejGFZ2ewl5pCtxzah/d4dQgQcCi
	 tuzF/shVgu7OQI15V/op12vKL57r3IIPbeUYOkHCXzMsx/eLZUM+VAoeaSjJy0jnYgbtI
	 JobNSWlxhHRFIuITssxLnfBM1u7xmSNl8qMAXfecmqafX4Y+RjUMmMwfXk6r4I2is/byj
	 wrmeOWBvAkxuohwJX/LRZlLK9GX/ryIQ/QwLCu4+J3vEU/jb1RO9Ma2LHu1hecXLOjzMb
	 qX73T1e+rmypeNpETeHMF/60d19L292wXoThrsHhISiHsczjIYewYS+9emBPQLlvXwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529384;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ArurdW+LPr/xP/m2uFf7jy4GRf/ty0IqlzhLFFI7PwM=;
	b=hFl0u1iq1OcO4URhYzmB0jehvOe++FytRJk53507Z31Im25tuT9ugyxaVQXzXswa1wjK
	 rJBmGD6VfQg0Cb7WHdS3GRASO0QPDgrZllwGwWv/PhQ43vUorHOhzcxQlqfplYCGsTXZo
	 +zQlpBNtw08YtZ/m4jPegl2fRf69xc9XYkoZ8uHeQ8+QkoABuRdNadAY4/tt00NloJDre
	 PQ/ZKA94F8uTqhDXh+O3f65uriZlOHmGo0Pj8q2VSmSNTRHRbkibEjIu6y89Eg/OQXZ07
	 qj3II/3Ea/suHF1UyCkorl/xf6ByCW5FeT1hs26VGBo9MBbn0XnmqRqu4C74+Bc8Izw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zlyn2AS9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DCC7606A31D
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:43:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zlyn2AS9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D80C01F000D9
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529383;
	bh=ArurdW+LPr/xP/m2uFf7jy4GRf/ty0IqlzhLFFI7PwM=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=Zlyn2AS9zQeIXggeI2CrDkIuWtTjqFPcoHwcCAr4ph0a6MQXrjZ4z2y4FkcBEfwNB
	 S6luAtGzop2vZQsdleHm2Pxhd2VtbAvcDeXmIAJNikSWWkFmYCJVb6wTrimwI0U+hT
	 DlvlcqMvlVZRdsDeIwo9LVmSNY9q0SBFNkl2dYTl15TVKh1favjTSun7U5EtS0hVJl
	 ex5LBYemXVSFARhghrRlIuTnIE706SYguuJEy5zubdUauujG17jT2HefZKkz1k4waH
	 vfWJfTJICL+1ueMJjzPenTh6FpV/lVTSp0Z5hXYhILhffPzejXwLIPRo8VI9V/MyHy
	 ChPhm5sUuqvWQ==
Message-ID: <sashiko-outbox-275803@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 05/27] selftests/landlock: Fix the openat() success
 check in fs_bench
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261217-selftests-refactor-v3-5-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
 <20261217-selftests-refactor-v3-5-1293e8d64a05@gmail.com>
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
Date: Thu, 17 Dec 2026 17:43:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/landlock: missing Fixes trailer for openat() check fix
--

commit 52c01079781c52bf20b7ea6aab8fbde491255d98
Author: G=C3=BCnther Noack <gnoack3000@gmail.com>

> selftests/landlock: Fix the openat() success check in fs_bench
>
> fs_bench expects openat() to be denied when Landlock is enabled, but
> only treats a returned FD of 0 as success.  Any other valid FD falls
> through to the errno check, which then reports a stale errno value.
>
> Check for any non-negative FD instead.
>
> Signed-off-by: G=C3=BCnther Noack <gnoack3000@gmail.com>

[Severity: Low]
This fixes the openat() check originally introduced in fs_bench.  Should
this include:

  Fixes: 9adbe8935152 ("selftests/landlock: Add filesystem access benchmark=
")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-selftests-=
refactor-v3-0-1293e8d64a05@gmail.com?part=3D5
