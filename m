Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452907;
	b=a0xCQafhNf+tZPBeyIF/Ut7O2hPWNeRtj/DAlJrGFRhyceCxmmJVmTmlflRAQAjeiyME
	 7VVu8YPRYo1WgghZhsRJJL7Y7mn5KxCuNfBD6ZVPVXn3AAUWMg2WKMyNwJyrLGw6eoQEv
	 TwtQy1+iUSq0WWG+8iAoYzIcn4J9rlZB9AXJONIpaWb77F4KtRhX8+gbLRXiyfKYAmdw3
	 qsvA9vEYseBHCCeayOsUkK9eA5DihzewWy0R3NJM0R1JDNFM0wTLe0ZEER5X6pen33VEH
	 C19r63d8+zj6w86YQQq69vMlSHMhj3dz0GoszImOQjLDprQfweC5hpOQsLJnTGjT9fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452907;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vMPE4hOeoxbN1F9+xRBom3XLqp6NDIUCq6chZ/tWde0=;
	b=TN8PEahCJ9MnRAc5wyHI2CVAAqZrZJwjw6ELkvwEy2MVK34y1/lRtZxqmMnrW3QzQYMw
	 FfulqEfQxWFLX+SSt2LjYwZ0/Yg6wtqIVFvOkq1aidDq0Cx0xPHm12Ryfnbhvam7ldRt9
	 AbrCbPy3OlxkYe1fs368jnUzPh3RnBiUoQUcBWDfohFUM/gbVuZHdYNxD/OUvNJWa5weB
	 Eo0gse7852R/oCAsRFcN3nEqGBmU63vKizPdBs/AfH8EgJg7zPijZRj4dK6cX821iRaK6
	 WorXS5NbtvyW5bepT8hJY5qBKv8RPXIVEedq/PXvFa06DZVeytEhmjw6FFaYxpo+AYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ntQi4Jca;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7287C606A6A4
	for <linux-security-module@vger.kernel.org>; Wed, 16 Dec 2026 20:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ntQi4Jca
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 425CA1F01573
	for <linux-security-module@vger.kernel.org>; Wed, 16 Dec 2026 20:28:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797452907;
	bh=vMPE4hOeoxbN1F9+xRBom3XLqp6NDIUCq6chZ/tWde0=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=ntQi4JcaNjsj0V9qIJ+78xpgug8HUxoqqIqbaDxMYIjTcwbbVRpR56+cv5H3W2yx1
	 jSeXbVl2yYztJl3Plz5g+csJ+qfEs1g7GPkPS67zzv4xV6ulac98T0yVQD10xnxJgp
	 Dhg8eXAJ2uGrm1la+1vFWTZ+N8vayN5e+cdEQ3dvhZ0Xt4AeVa+HiTQHjUJSWoCFkR
	 P/QrmU/E+81hJOSkkg3T39q+s4FuPbXH6+CvPzZNU7G58noHiG20Id4L9bm0z3YviK
	 +GdYHZCQ9eh8CdCxM5dKec/SXC4xYrmK3b4KoYlkx1htGJPcbYcEJ5qZ1cLwOvhZNv
	 ubImOmTrzkFzQ==
Message-ID: <sashiko-outbox-273827@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] safesetid: don't print the raw value of a kuid_t
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261215-b4-safesetid-ids-v1-1-17f381ae737c@bacik.io>
References: <20261215-b4-safesetid-ids-v1-1-17f381ae737c@bacik.io>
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
Date: Wed, 16 Dec 2026 20:28:26 +0000

> The warnings of SafeSetID have the raw values of a kuid_t and a kgid_t,
> which only happen to be the ids in the initial user namespace.
>=20
> Use from_kuid() and from_kgid() instead.  No functional change.
>=20
> Signed-off-by: Josef Bacik <josef@bacik.io>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-safeset=
id-ids-v1-1-17f381ae737c@bacik.io?part=3D1
