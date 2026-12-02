Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233840;
	b=HRSM0mfgNLsa56R7CqL/It9CIE3hdXKSumykRrI56FN6/TblSCbc2Fyks+pT00WMcuPq
	 0HVGbHxb7uOFZOzRKFo51NCxuecZga+V14HdUvdd2v2QdcPg2BtYN7IIxUNbD3xxlGbxu
	 Cd4LNiahYsfn3dKL5JZ0o3jWbs6rDRIxe0erJGxpQAfRAPmmwsDuRQbbqN1RK+32UmlrN
	 mV1B37X9gaBZ+s+JlUHWmU2gpK7jlaQ/oBetUGgYQIHzMgTCijBR8bPMWwnD9UcgiyfJ3
	 byEWstOS81L08utGrvZxN0QsMmBExyl7Kw+lRue5wIGuFcXCmFiYrsaiHjuRWReVBEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233840;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=h372tpiXqdiqQ7XXvukgcmdhXBtatCR7YbVBlxPZn4A=;
	b=5VOBgZtDUaOJ7ajWFFf4w8p6eQwQXU7p67liQxKmFKm639zdAVHQ7FlQE4mO0v+bmceM
	 OpQyDSQ7GF88e0do6LwStWZDgix+gDWtDNmtmDuzItprOEIAQJLWlto8a9SH6bKHw0yFp
	 MEnp85i2gHU0bw9f6B+lp+5cKsU9W9vrr3upw2+NxBsn5UqdBZe9lSosKeuUiMmkAbamg
	 pqaQJMP72L8mpXyspDbV6EPTyGVH6ld4dGxAcWyFqAeP3PNgka9aBzu5h+XqF4SSmrfj8
	 AMOT0qLfBu3c1KOVfxx4ebD3X+KEv6nxyv1T45F9+g8UMXd7X+1XHGh0ha+Kh0aJxAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FE+PHT+p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB8A9606A322
	for <linux-security-module@vger.kernel.org>; Wed,  2 Dec 2026 17:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FE+PHT+p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E1ED1F000C1
	for <linux-security-module@vger.kernel.org>; Wed,  2 Dec 2026 17:50:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796233840;
	bh=h372tpiXqdiqQ7XXvukgcmdhXBtatCR7YbVBlxPZn4A=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=FE+PHT+pbAXr6N1u1AG5/XX/9Lou+rq2OcbXm1vkobpt+9QxxenG9UCm8IEKeO+DW
	 dGVMNneOn4sHgah1iLBprV417/Mgz4tKiryr2wn7RBVHBNSvy826uQn66cSdwuqX1W
	 ekIATjX5d24aooegkEnX10Ho7A7w+5pPxXKhINSZBtwkdFeYk0L9PjBA7gunYwtsvQ
	 5AtT032MM64locAgThKCZjElyerqfrHGFHE204v3IGd2/QWdOxfQbJFIZEUS15bLMX
	 cYtspd4iJzF8qwAc5KhNWgAdEXiabw4CxptRwrpsQETsu1/YeJKpOkj1ETb3ZafmzS
	 MDVfkkxKoxTtA==
Message-ID: <sashiko-outbox-246392@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] apparmor: return 0 from unpack_tag_headers() on
 success
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261202174721.3676225-1-congnt264@gmail.com>
References: <20261202174721.3676225-1-congnt264@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 17:50:40 +0000
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list

> unpack_tag_headers() returns int, where 0 means success and a negative
> errno means failure, like unpack_strs_table() and unpack_tagsets() which
> unpack_tags() calls next to it. On success it returns true, which is 1.
>=20
> unpack_tags() tests the result with "if (error)", so a successfully
> unpacked "hdrs" array is treated as a failure: unpack_tags() destroys the
> tags, rewinds e->pos and returns 1. Its caller, unpack_pdb(), only checks
> for "< 0", so it carries on with the tags section unconsumed and the
> profile then fails to unpack with -EPROTO.
>=20
> Return 0 on success.
>=20
> Cc: stable@vger.kernel.org
> Fixes: 3d28e2397af7 ("apparmor: add support loading per permission taggin=
g")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202174721.3676=
225-1-congnt264@gmail.com?part=3D1
