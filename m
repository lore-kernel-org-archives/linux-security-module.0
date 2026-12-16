Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450480;
	b=S3Pm5UjIPV9lDr8GjIKadIgzcCQnygFezj5ipJJdpZyJWAr9jmoExLjaggicZOcm9SV7
	 lja+ta5co9OYCPPTbrKF8RMNugQjdGifj3ppfDgEg+fvtrqgavHpA8Ht2KzXBVLMoBCdI
	 LIbRuII+fRCLnem7FfMH7/WAFJ6D6M4ESgfikdHlOlH0A9Ou16u+433EorB5RGfGyTy0O
	 y0DHwM5MdqhvXUQ94PLuBgAWQwf9MDorMGLTl/YDAgKddHtL0ubp97cHnbZu0is+JM0Jm
	 KRrFQnGgOydCITDEpJAsyh9capDrtS1cEt7WeRwdYLaKwYEY111P6hwLK08agki2uzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450480;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=o9MlqRy20HDwkOASrqfk+m+M7zFiL3NedtSqj9IFekw=;
	b=lgIMDyx8+YVR/KpLepnbyg+w46IkbRUjNskIN72lzdWHSXmfhg5lC+72zVQTqIQzEwkX
	 52a2umG+32YwwjHRLCMlzJFjAzaE5EZQyYj6oeXSPGMauO8MKMp3M49QFf2lAtAuEs+OT
	 x2lsxox8Cls0fXp8m2qzYHndmNTQ/E23kfpVjaayZ9xK7UfeV5a3Yh/293JlfjAZxAFpU
	 1tDkzKwmZfwYNBFFRAGjUUpjZ+2K6RPhTHWUhE0fNaL0WnlTLK3j7w5hSo36CsCfLUfX9
	 zRlzbWegU/sYskF0FihIbkBgaWfM/Lzf+Pi2MVQ2pLS9421ZXLphyNAj3Lb/SJXZ6CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZ3g+SbB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ADA5606A320
	for <linux-security-module@vger.kernel.org>; Wed, 16 Dec 2026 19:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZ3g+SbB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FE281F00936
	for <linux-security-module@vger.kernel.org>; Wed, 16 Dec 2026 19:47:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797450479;
	bh=o9MlqRy20HDwkOASrqfk+m+M7zFiL3NedtSqj9IFekw=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=TZ3g+SbB95cLCUXfvyHgTcazn4ifa8m1pGvYckDj5M1LqpzASTAfZH5aT+ci/xR/H
	 OjgOCA8IAHA9cVqLL1lN5EGpHZxCAM8UBNw5cAZV/SbN8RlPFnoxuqyX60BNIP7ccx
	 z+/apXQnP+nLFaUB4sj7mvNihJHYnifutvCkwcPx7wUdVxS80o8HHeERnpmMCIhXan
	 b1dg3UaOnyZZ2KhY9lAe1iHa7UXeQ3eNdZMoiagsVpg6LE+2pwUq2JpdomO9p5DyUw
	 +6+RuX4B7R7VCxTtuQ4bbeaHCBjO6umQ+VqFmMCbNgSXBZJH0Kqq67r38Y6o6d1iIz
	 pmX7L09dW0wZw==
Message-ID: <sashiko-outbox-273768@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] landlock: Recommend the Rust and Go userspace libraries
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261216194442.413875-1-mic@digikod.net>
References: <20261216194442.413875-1-mic@digikod.net>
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
Date: Wed, 16 Dec 2026 19:47:59 +0000

> A survey of open-source Go projects using Landlock found increasing use
> of direct system calls [1]. Recommend the maintained Rust and Go
> libraries up front so readers can reuse tested ABI compatibility
> handling rather than implement it themselves.
>=20
> Move the best-effort rationale to the compatibility section so it
> applies equally to readers using a library or the system calls. Explain
> when to use strict enforcement without changing the C example.
>=20
> Title the page "Sandboxing guide" to distinguish it from the security
> design page, and retain the old anchor for existing links.
>=20
> Link: https://blog.gnoack.org/post/go-landlock-stats-2026 [1]
> Cc: G=C3=BCnther Noack <gnoack@google.com>
> Signed-off-by: Micka=C3=ABl Sala=C3=BCn <mic@digikod.net>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216194442.4138=
75-1-mic@digikod.net?part=3D1
