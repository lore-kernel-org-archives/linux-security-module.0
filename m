Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668322;
	b=hPfWJ9Uer2FLuJwnnaACUMgQK7xAOMkWhhgw3ohqF2nMy3jzoGXG7HUXhq0z1ZIz7Z33
	 Sp0B9zGmwZIuOmE4otN2RxdsPeBRjQHn6YJzq+6rwD8HelsHz4XGqUeLzlS11670MBJia
	 T8ZujRtD1uwcTbM4ISAOwcLV3637yJ8awvCKKouOGJJGJw3uyvumAkUGgNw+mFs7U7l9w
	 JjGGyXf6s4pz9VoJ1KQZ/1NUGw7fqeUu6kehE3qDM5+EugpA88M8h3Z5Y5Tt9RnJoFPbH
	 SRrxmsDXlIGk8IhEyRu8cnkC3Ke2IscW2znXPOhOhZCKk899V8CqbcTFcs1W17uVEuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668322;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=L1LpuIflN8J7D4ZXWi+GkGXjBTXbMP/V0tq8h969pAw=;
	b=f6UEMssC3Z/rs9SgSQ3TUyBar3Gfn2SC9IHaxYOLO6iwI9hcnq/SzlKhCAvmkNiJNhR9
	 qH40l3pq3cQF0WEnRUBraAbyiLET6IzvkJfKi190dri5Xjdagt8ROcjuriDaQ9MKL1DpQ
	 bALt+nugqonGhku7dOyAsmF2BkzVVcjiIzwKIoW/6Z5qVKlK5s2BxyqG//sk/yWIbsoTw
	 DiGpfLMI4sEa8cyFVwMfTSkDdFAf8UhQGUlbXOFu0HUGfxu3mFpOKBW7CNruZCCVHEmDy
	 pmSE4PvB4tPW4S3OSURAEtJ0FniRq0TrpjYv4uZ3HD8Pi90rT8Qx//PsZgHl9D+Xclg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkXBp4zx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED26D606A32F
	for <linux-security-module@vger.kernel.org>; Mon,  7 Dec 2026 18:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkXBp4zx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C84B1F00A04
	for <linux-security-module@vger.kernel.org>; Mon,  7 Dec 2026 18:32:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796668321;
	bh=L1LpuIflN8J7D4ZXWi+GkGXjBTXbMP/V0tq8h969pAw=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=jkXBp4zxD6Khco2E4C5tmlPijp2o5oBdsGBCA2akNG89q9z98eW4GbnVf2KfLubsc
	 eUKwyvnRoBwEL25K2HxcU4DwWZrA7oVjgVDD90kU5BDD7IPwP7RqsDO+97vk1XWS4x
	 iMMX4qkw23EwkLGw0k/gsZUJx5X/X5kapCxjPYzAQa/lcFop+08W25eie9U++E4d3e
	 LKnfaHrHHi/zLmD/DjqC1mBlTC81XpchIOCzC2ntNbwNFLNEVq1uZOn1U5eKmOWzMl
	 egTAhsbM9gEbPhdcf+IOmhLs8IWXJDpsEXnz0p7sfzSx3MjiJE7vksUnMkdZcbqf1F
	 eFbMYZiUNXVQg==
Message-ID: <sashiko-outbox-254739@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] landlock: Document the threat model
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261207171850.2666336-1-mic@digikod.net>
References: <20261207171850.2666336-1-mic@digikod.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:32:01 +0000
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("landlock: Document delegation through io_uring perso..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207171850.2666=
336-1-mic@digikod.net
