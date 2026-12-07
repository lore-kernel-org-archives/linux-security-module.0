Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658522;
	b=XfF1AWaAdX6vxMfBrjW4wBnWW/HX4BdV+QTqkK1U2bY8ukrDF3UHlHVkxxzP8U8+iLEa
	 YevQXF5QyG3YyjxJO8f95inExObioe2DJM/zUI2mLNJXZFB82mXItzQ/ti9T0G2zosnzX
	 7+wQRxAtb89Ig45iYgGeg7bYs9WbQJ+EdNEK++CDS0g6LgJdW8BD4N9hf+1gNtGRpPcU+
	 zJf41N9pWszDDNEtc9zefTarc/sxpsnOA7eDGH6aysBfXZvVXLerNSQj8C/kr/kTvnoqF
	 76xOskGxlRPEcPgTxW/dP996WHM/2+EyxVVmAEbvj0SrQKXoqBJQX2//Ot58P/0Ldow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658522;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=zvwrUXAfh2yvRSkuegrXhc6zTTBtXsxGESb3wc7on2c=;
	b=jx6RUxaNHkCXvYk3hKgwM6Y/XZZlcCJMycPrKKo2TJDlocNOvPvzmLz77FuN3mkasv7K
	 nU8eVgY3TpCDehsjo2Q0VhLTtH1SQ5lWsyVNLcLUeGJvDzegCZ8v0IGeSkqO7rqOR0p/d
	 HQENyKVtx1LaQfWuNUOrvfbjZxLbzaY5N9+Q7gVM4Hg6EBRvrtTEJ1gFwMcrhUGfD+hjd
	 sG1+ALqHhYrpAXzBFuF02eSG0R3TMEsnqY5/7uSG0fjBC4nr5SOsDRbmxDradwJPHGf9Q
	 ShUDtDR1wlb2nZ6yWi/u7fQJrHEVeptMWIk/ds+GIsdZ0kvXfvaTbmiAwFgvzpn9dLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J692zNCQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E2FC606A321
	for <linux-security-module@vger.kernel.org>; Mon,  7 Dec 2026 15:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J692zNCQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 226B31F0093B
	for <linux-security-module@vger.kernel.org>; Mon,  7 Dec 2026 15:48:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658522;
	bh=zvwrUXAfh2yvRSkuegrXhc6zTTBtXsxGESb3wc7on2c=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=J692zNCQWoPiXtapNNRipPKCnaIs52HABj/8cGu5htt+Z2QIjEUbXHX0CKCreT/mq
	 u7J+nBH0doJ/dGKS9wKspIOB9wUlBfma6rDJsx2bkUYY4pQVJ2a1jdnF7Gv1ntd1Eh
	 tcHsFCDSvYQxZ4eSUbABwcG8L0o9tXrkk7J/42YhxfB3tL359f6shzJ+6k98vaQzTV
	 2cEFrnGvRjlY4xDIK1dISU3UBNpemLp8NaUuDdQgHF2Tkd/SEBLf3oF9SSuvCUNQJ2
	 3CxpcjcWiH12dhxb20Sm/kwsL+fKsOQ7hBErF+at2NP6rlFE2ESMLMVf2bP/okB01e
	 xfmWHDm/VEioQ==
Message-ID: <sashiko-outbox-254388@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/4] landlock: serialize TSYNC without
 exec_update_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: linux-security-module@vger.kernel.org
In-Reply-To: <20261207-work-landlock-tsync-v2-0-c81abb696388@kernel.org>
References: <20261207-work-landlock-tsync-v2-0-c81abb696388@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:48:41 +0000
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 4-patch series:

- Patch 2: no issues found.
- Patch 1 ("landlock: don't sleep uninterruptibly in the TSYNC t..."): 1
  potential issue (1 Medium)
- Patch 3 ("landlock: serialize TSYNC without exec_update_lock"): 1
  potential issue (1 Low)
- Patch 4 ("selftests/landlock: add a TSYNC test with a sibling..."): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1, 3, and
4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-work-landl=
ock-tsync-v2-0-c81abb696388@kernel.org
