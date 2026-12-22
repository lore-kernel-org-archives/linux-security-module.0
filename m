Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797964082;
	b=2VFgCuhvFKq4SGyfF0lbxbDwGdXzKORDV/cEJsKjXt1/A17hpTXFZa4nrITN3I/hSczU
	 KZae4mrEa2whtAHr1pTde7jL7LVFPXaE7njHbOeAhmp9Ga0GnoEkIZTAAW0wQYp0E0ppn
	 eQxVsIYksBeIle0RyZQwh7lnkkljkS+qgDp8GZ6u/Jf2BbQoUw0q9JtJGOu2i4soZX6Lq
	 TO0mIa5THK0LPlBcU0oFBi0xGJEK5eaN3ijdW9cU0lVEyfZDF4cjaCLP80ZPVW1LZYy9J
	 Jx3BfKwjBqQzIR+srSEg2OpR12XMku+Ceile4y0FCHMn6l3Ic6ulsRRUHWF40rkBkYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797964082;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jDcpKRl6ZCebsHzjAEwICXnMJVavVfZpb2J2L+PPZek=;
	b=AxdLl1ZmUuaEw0Up5bGIuGGCueONb6Jtd723E6KiJE0PQWg+JPCQ/ylMrF4tJwdX2JCi
	 c6flin9qYVjH+r1yrooGg1RT3skOqr0JX2PXD6b5J0Aq1DXi5HkYTb2xNQ1uRiihrPtq2
	 b/HJdVLyi1ej1hNKtvqJEDjO2L01ExLmYNhJgpS+2+D9sgKqJoIu/bYhFgRcMYa7VqlsD
	 bqYutg9Dyna0yZ+iW4kiYSm2ucjlY5Wrgx0fpqZgrcMtesDSETYuuIPPC4+8a18r7I2Y2
	 1ZPk5rcLi5XKPc1WzP9adUEqBYbkjkN4vJic9LbDVq0nK0Yvp8B42bTDOFk0JaTxQnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DL8I5BwG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172C5606A31A
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 18:28:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DL8I5BwG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 338561F000D9
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 18:28:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797964081;
	bh=jDcpKRl6ZCebsHzjAEwICXnMJVavVfZpb2J2L+PPZek=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=DL8I5BwGeuE5hYAi6ZJLcBDrfvC65KEkW21/UVtlmY650BrHSIVGIvajtvXQBDxoI
	 R4GYbLPE9lzbIcLQ6xQwaHEIYzW6zkcLn7v3VzhwiXE4VcUXoIfFuTi9HNqVDVS5DH
	 e+pxlkenDLjH/50Gy4XRRe1/fAoBDHCbmGBBmrKoebvYU4f0q6iL8mMENq39KosfdB
	 lr2K9I2uHRLx/EEnuNDCw5e4uyu3Bd5Gf2DQQ6EBELT9BDIsWULnzoPIYuDGkQGNAH
	 AuvEcHNfwQuTjOM5h9WqOo8eYNNcyLY69mHWYliU6/83MoHxAut+f6y8UVG95BnRzh
	 wvFrBVLs0ZHtw==
Message-ID: <sashiko-outbox-284812@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/7] landlock: Selftest fixes and cleanups
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261222-selftests-refactor-v4-0-b1eced66ad41@gmail.com>
References: <20261222-selftests-refactor-v4-0-b1eced66ad41@gmail.com>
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
Date: Tue, 22 Dec 2026 18:28:00 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 6 and 7: no issues found.
- Patch 1 ("selftests/landlock: Assert helper results that are u..."): 2
  potential issues (2 Low)
- Patch 2 ("selftests/landlock: Assert audit_count_records() bef..."): 2
  potential issues (2 Low)
- Patch 3 ("selftests/landlock: Use ASSERT for syscall failures..."): 3
  potential issues (3 Low)
- Patch 4 ("selftests/landlock: Assert waitpid() and WIFEXITED()..."): 1
  potential issue (1 Low)
- Patch 5 ("selftests/landlock: Use EXPECT for closing FDs and s..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1-5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-selftests-=
refactor-v4-0-b1eced66ad41@gmail.com
