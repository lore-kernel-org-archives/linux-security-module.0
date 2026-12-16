Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452934;
	b=nStJgy1/2YN6bNpekSPJc5unFiZEqB+GBqtooMOM0ROEQzWXZez4uI8dnvwhNz+80iym
	 1aWJmiMv1Lok6X9tJ0bI+OztWS+B7lW7851TCXzxagU3FTX3sjOBRoizUZfS/nMMU5hIe
	 Y8F33oThVFJohqhIVXJiVJEoz/vbviv2FlEvktOWXsvvfbyhsi/vFxp+VHb9Hg8oLCq5S
	 LOPm9UJ+chs6T+Z41FSeL/NmTHeLtbthrgld8E5jkDTM+g77Sw/3wh44etQ/43ac4GZN1
	 6o5OiymjoRWRy80YlYS7u4W1JU60rjunrS9owjnK1NCRVAX+gk7qU3tfx6cVU1HlxdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452934;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1CUEKAkI9PDAG3/2nBtlWlsrbvQJW9+YB7hCUxLtt1c=;
	b=Vpdv1SU4DpkrGyaYlryrDHj4fvkMkvqy++cxzJ6jsoYeqQjSW8WYyEz4fB7Djhi8YBU7
	 KE4A6ee4Ku0JBDNauKYVTBfyreBerXneMkD9a6Q8QCRCmfr2DpNTsKrAkzsbx51EacSpY
	 w9FC5AxoJKWkLjQz8Q2FxDh7lncr1+wxrAWhnmUhgOb/RvnnQxQ4W16eUdQQZI3ZciFDi
	 Sff+7hAB3gVEHme1l4C6qHg78SoVjCOBkk6wZjvN6Y2TKj7MjbpihMkWYuXFyAM7LjetE
	 aCtytUG34VOWRkoln8U//LTXq/2sAiiRQV5dBrV0DMe7ZDX6tb+tN20jr4ZV9kTdm1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GBMeCGDG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB838606A69A
	for <linux-security-module@vger.kernel.org>; Wed, 16 Dec 2026 20:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GBMeCGDG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6007B1F00936
	for <linux-security-module@vger.kernel.org>; Wed, 16 Dec 2026 20:28:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797452934;
	bh=1CUEKAkI9PDAG3/2nBtlWlsrbvQJW9+YB7hCUxLtt1c=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=GBMeCGDGNz5T3saC2giJvkgcs9FTOszJX/XmMZUZTOL3MUQojqyFEtHN7DYMfkdaD
	 H/dMUrk50NM2FS/VLqDaYGY8WTA4Re3c3Q+02VnP+XY8SUoIdr5mn8+CPr4QpQAZUK
	 p9LcRmdFf8ep2DnD0NIkVG2rLnoGzdx+h106VkOAmtNAoyG4cdZGGrSn+2+SpxyA2o
	 a/xBrJLjViFOAqD58xPh+5jfhnybo6m6BO7rGCMvnFcP37WOoDDgKrMxGJ82q21fM/
	 OBPSM/0CU+JlsNXvDnCGt1K3wC+w3r4+X0eoPLMTA/gXmzp0g4kcP3AI8UU00oOaIP
	 1twAHJS2XjHZA==
Message-ID: <sashiko-outbox-273829@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ima: don't print the raw value of a kuid_t
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261215-b4-ima-show-ids-v1-1-ab25149a44c5@bacik.io>
References: <20261215-b4-ima-show-ids-v1-1-ab25149a44c5@bacik.io>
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
Date: Wed, 16 Dec 2026 20:28:53 +0000

> ima_policy_show() prints the raw values of kuid_t and kgid_t, which only
> happen to be the ids in the initial user namespace.
>=20
> Use from_kuid() and from_kgid() instead.  No functional change.
>=20
> Signed-off-by: Josef Bacik <josef@bacik.io>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-ima-sho=
w-ids-v1-1-ab25149a44c5@bacik.io?part=3D1
