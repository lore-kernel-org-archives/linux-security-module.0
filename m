Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638656;
	b=c7AnJLDQZeDUQY0c2vgwk+pe4F/Enc9mA6HTBNPYXTBnqT0OmY/l49T03V/ba8f9NeXc
	 jJZrwaiJTOEVtpCa3wHJWbuEhTRlwPMYFriz3nfunBwsB0l/EI3/qXPYdkzTrU9robh0n
	 d+os+6lXknAQgs65yjmIliZgTthdghhYdMZxCa06gTOtW3U+uBrZpu9Qmo6fF0XChO2oN
	 x5yORPlmh6sZsfsnBAmzYAxm1FohcEfq1o2o/zS9B2B/laidRQilLIRjLeyBQRFCoaYOp
	 yCP842nRy2sEgrbOTN9uFaCbMJ902Lk9R/rnyX37dIhEYEdMTeBKxoH7F2qNVrTiHWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638656;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9gcaKN/dz/OlGiOZ6AysNNiZPNQxWvUc2m0gwUBJ5wY=;
	b=MFAZlI2FRLNehsOq1urSFuYDZS3pWlIzk8tWg5xX+v7V1wyE0n35L97FyuCbuINcE3gH
	 z0QQtojJt4alRYcLA6wHmm3vUAHJv86PUxHESdJwgJzAmn/El7vkymXprPOSA9wUYNk7d
	 h8n8yqUI1f7puYO9nEnLi6lbVYrPu5JmPp9oIgSHk86O+H17rQG+fHWeK2HR85tIf9tDu
	 wZ9XPcyZgao+TBcQ1Lfnr2aYkpqrDRnG8UiVJLvJqXSiaGZJ7u2OVd1AieIDZUtCwNtLb
	 21YTE3P5bk5oMTeVjTWZ53NPZ+ynCveGlJcj9Heg/aLx3a/HSywzJcQk1d64ec82TLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kDwMImpE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E457606A31F
	for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 13:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kDwMImpE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8918E1F000DA
	for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 13:50:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798638655;
	bh=9gcaKN/dz/OlGiOZ6AysNNiZPNQxWvUc2m0gwUBJ5wY=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=kDwMImpEsqI0KonbesKwApsI9wAlbQnrn0l5BvZED/4qfMLr4Ys6U8F/1cDoP5T8p
	 71Dwe2AC3gQI0m8WDPnSEcSRfMmQWwKGzbTcoe1QmFittZwoLZ3LM86IkdxFcP0/4R
	 crCx1IOH5tSH3IodKsU/f4LeRsat7iPKwkdN6KOXdmzF44zNAWKyaJvQDUjGBmX6y+
	 YJiI1jK5XHV27ganWyUY8K0JVEJDa5JK3sVHRynL73MplxJ/vlv225m//xU+LPN1i1
	 AZvJRnVoM2izHpC/b0i6Sabr4mY/34/8mF/KH/nnMtzvE0AifjUTXBn6FHAqHbQba8
	 eRsAj0LCrShYg==
Message-ID: <sashiko-outbox-292888@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] apparmor: release replaced peer_lastupdate labels
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261230134102.113967-1-l1za0.sec@gmail.com>
References: <20261230134102.113967-1-l1za0.sec@gmail.com>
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
Date: Wed, 30 Dec 2026 13:50:55 +0000

> From: Haocheng Yu <l1za0.sec@gmail.com>
>=20
> peer_lastupdate owns a label reference. Both replacement paths take
> a new reference but lose the old one. Save and release the previous
> label under the socket lock when publishing the replacement.
>=20
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 6d25e7b47616 ("apparmor: fix refcount leak when updating the sk_ct=
x")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230134102.1139=
67-1-l1za0.sec@gmail.com?part=3D1
