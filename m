Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533742;
	b=Sk1fLGz/BR+PSThv89IE4blPzrUUNRFtbCxofq0+bhJ6zEWKoIGWqXeKEO6yjoofIocL
	 5MGZ1VIBNMZNJ2v3BBhEYmwhbsM5tynAqp5jdwnDr6D6VFac4aIzcLXGN//sUAy9MM1pA
	 4chovKw0JI1Sb7K7i/NPQiwLoyeTDsXFVUnoYrbnrKjvRn4NLUYXu80qFp6pw5+RcuQ2p
	 4H35EA95YHanf0b0VaAviu/2aWerkcUc4E0CbEzUocfnDZbHC7SEfbItXXrpGTZN0tsO2
	 UmWu6ilAblPdptjp88N8sZGQSgEEa8THfvvAQpHSBczW3TAHm4QdDq7yhi6nCIrLyGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533742;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+EgI8boKnJbv56UJ1rTRV1SRLSp9E14VcfWaQZqVseE=;
	b=XHpDvXLd7XxSR5+7GJvCHzEyNUBMP2ffT8SNKuucfr7C0DZJEmM4Lc/Vv8rkFIfupsrc
	 /i7Fxcngh9M5aRwGyj54boCXHqZ5RHhOUVxpbLwkR4OGZwn1JFBPCPnsYzl3cJieR8LuM
	 QO/nHiwQ+DBFTIh5bP9lrFjjyR7T4J1OFhHprvKiy8jKttuxrlLeDALdiFCi82bJy5m2T
	 xLZd7XeiRo2+rlpplvPwT0jwC7fCkM7hHfJkI8VESMqWbM96XINptwbo3JsvoTF41Vt64
	 CCPHhbDbAEPr3WTd2SUb4nCmdKZb9s/sjm1t2I2+rtVcYZ0R8CrWU1xFjuYR9Jhe+gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8O8aYYQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED78606A33F
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 18:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8O8aYYQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13F231F000D9
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 18:55:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533742;
	bh=+EgI8boKnJbv56UJ1rTRV1SRLSp9E14VcfWaQZqVseE=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=b8O8aYYQdx5ryYJWy+fhU+UmOHnN4BuYA9rviVGDcdsJWEOFt3dQDN+oeanv5TXON
	 5hpbhUEfsNsxnxRk0kSRQVUXCw21ZaKAn79UodxtAm4EdCYkpT4BRhDs6iCHjGSv7U
	 f/TbZpylRBfgOV4nRLT2PFNphV+tQwLh/5sCTGvzfE35Zx1BytaozhQVa73FJXVdpa
	 c/2fbiExg2RnsPmAijfRY1YadHftmqP0gkhxvrhTReiGFtyUQzLSdBvpWM0CJxyDnX
	 a8vgOLloZyU3N/L6HLrzghwHT4k1XCfw6FF5f/PNZMr+iqMPdzGl15jItG8weFhTVW
	 mac4Q5Wms9/jQ==
Message-ID: <sashiko-outbox-275960@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 19/27] selftests/landlock: Fix off-by-one in
 regex_escape()
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261217-selftests-refactor-v3-19-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
 <20261217-selftests-refactor-v3-19-1293e8d64a05@gmail.com>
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
Date: Thu, 17 Dec 2026 18:55:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/landlock: missing Fixes tag for regex_escape()
  off-by-one fix
--

commit 0b1054620189cf2835a79de43fbaad311a0bcd96
Author: G=C3=BCnther Noack <gnoack3000@gmail.com>

> selftests/landlock: Fix off-by-one in regex_escape()
>
> The final check in regex_escape() was off by one byte
> and should require one byte less to put the NUL byte.
>
> Signed-off-by: G=C3=BCnther Noack <gnoack3000@gmail.com>

[Severity: Low]
This fixes an off-by-one check in regex_escape() that was originally
introduced in tools/testing/selftests/landlock/audit.h before being
moved to common.h.  Should this include:

  Fixes: 316d06b01130 ("selftests/landlock: Add audit tests for filesystem")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-selftests-=
refactor-v3-0-1293e8d64a05@gmail.com?part=3D19
