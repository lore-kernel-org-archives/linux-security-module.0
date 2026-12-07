Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642979;
	b=J+akddyETcBdH9I85/s5+qJ9RRCxYv4SQf08dnEmIklh/FPaDqlQBQ4S9B1AvtFpsOu9
	 3yKf5tZy75o1auQTO07qCzftPt2Xo8Uoaiq93fugO0azG9qXOZ4RFQRJK16zHRf5u7JkI
	 bex7K8RsS/CG3lBmJiyryNzbPdpRAwU8nLxK+H0xeBSrQkiNMj9rjnNLhVpEOktmw9bxn
	 05O05cJVxwSH3fZ7WRRE8hT7kPWmhM0wN6sRi7Y5isJzaPgaa2qOvXdhFTpLv/N1S0ISR
	 Bm1sqcmEuS/x5vXBpZGeORWLXPH7XEEFS4ocCM+WcSuGYSrAHonJjqDuPom+y6A/8vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642979;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=N86Fn8tbi4Z3UK/plyJiHoxe0nrSiabiBNBSujFqq84=;
	b=jdxpJmUscffWBoM2FYRlXuqJzQ6UvMen9Cxy8N2ybdyhm/ZGnY9Ono9VGVHjTSFvHvvC
	 LN3N+BIvwRn6bT8P1VygsMX1ylEXWyMuzLQQ/4aVPvWPtpzCoi49PlXGKJ1DZckHynC5o
	 4mGVdoAa50tTt39jfV3ny5nu1KC8muzUqbTdJfH7POyDF8tNDWfAdBGBa8O6syU+XU/qN
	 +oqns0/+eM3uG4nlj3EZZmmo8//qO0ygQnTgrwutbqACwANDynYMp9t+ttYVaDwpNqjIS
	 UlFwBt21bLiMQuQSxONfm/3A27pQJvNb8HNfDuA5duYhfCmhkUTnWPgapERkroJ3i2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8XbKNlR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C993B606A31D
	for <linux-security-module@vger.kernel.org>; Mon,  7 Dec 2026 11:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8XbKNlR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 811C21F00936
	for <linux-security-module@vger.kernel.org>; Mon,  7 Dec 2026 11:29:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796642979;
	bh=N86Fn8tbi4Z3UK/plyJiHoxe0nrSiabiBNBSujFqq84=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=g8XbKNlRf2iTZ8fFP6viauEe3tApVs7omyG8hNm/EQs5C7ow0ESv04rNGPyDqnV37
	 shXgfWmW6FEbHG+AGwdINM0wQE6G/N3UrlSxoY2cjt/QDNhmLHBWTGslsbifU6KQKs
	 sQdGn71RGmXNvcgbcZP4iWs01EZfSkKmbgsjiNA1odYDG4EIN9MKDBHL5WakuWSM3Z
	 Rvx5YKv/tesMNVSOJPonT6vA7mX390d9RLybMfh6FpzUVRaz07vyJ1WttdQdyn8PLb
	 X/OLDEPW+D5+KH6/rqBlq3Sm2Le1Yn3HK7y5Jjg1o37S3GwApjOgGOynCbcAGTmG5t
	 TEnZWChs8ulJw==
Message-ID: <sashiko-outbox-253905@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/8] lockdown: fix the securityfs interface and add
 tests
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261207114433.2340643-1-caixinchen1@huawei.com>
References: <20261207114433.2340643-1-caixinchen1@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:29:39 +0000
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 8-patch series:

- Patches 1-3, 5, and 7: no issues found.
- Patch 4 ("lsm: remove unused lockdown audit data"): 1 potential issue
  (1 Low)
- Patch 6 ("lockdown: bound the status string with scnprintf"): 1
  potential issue (1 Low)
- Patch 8 ("selftests/lsm: add lockdown securityfs test"): 2 potential
  issues (2 Low)

Detailed reviews have been sent as separate replies to patches 4, 6, and
8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207114433.2340=
643-1-caixinchen1@huawei.com
