Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795901826;
	b=DCtwH9VYAubxOMdOcKJpEP9Y8HXjCSbgEaF7cXNa+wzHc7y4Ltdcp5j/mkK3V6Mv2+zp
	 wmxEIQNEAHswDv64UnufxwIn6Hs11uqV1tqeK8Dd2VS098KbnH/VoUnwwW/PJccMqCaps
	 ggM/lBzWDgUSzCQz6+UOb+eOzA9eb0Zue8kNy6xbBBU5vVwsfGbovZ8ciOU+0OWyfrmGG
	 x3nCCYUInZ92Pxc/luhcSC5AzH3GcADrXoKRrXPenqvDGh3GgXVgmZ6narlQYWzGBND4L
	 22rCmuz+9c5kDOZrzkv7MdSB9hTqVGo8vxIuDZz+dvCcpyvod+NW1wtxOpTWX3ZaVNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795901826;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=AX13uP2UeRxpQwzLdJjQQjKqWw/uLBnSCjm3DF2t9OU=;
	b=AYV1Rxu1asYi7nTfW4ck4W/HCty4JiIsYtu4SP/lroKxXoA37XhoD0RLUY5CLYfhKOpF
	 e+9226gZP8VXdpXNgYDp/RkGIFCpNKNNKWcV4683cnPKyvE020o7IGO0he+z+e38lh0BN
	 k3e9gvqkSVpUHTMudfvEa/8Vtz2tflI2qpIfG3z8upzUK2zBMkLyrzxfc7bWZofT4lLXt
	 5wPgUAsJ7HooYc04id76JlhI5PbuWJkSRW/nhLS++XuaxSMwdHL5oHgoqF+r6f5a6XRLq
	 LtwIWbMzrLf+7Kf2dl/co6vX8wEWmnGYTG2LGBoWx4cGzS2PmoFzSiHY6U8gRN4XvdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rr9nj0Ox;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CBE6606A321
	for <linux-security-module@vger.kernel.org>; Sat, 28 Nov 2026 21:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rr9nj0Ox
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E9461F00898
	for <linux-security-module@vger.kernel.org>; Sat, 28 Nov 2026 21:37:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795901826;
	bh=AX13uP2UeRxpQwzLdJjQQjKqWw/uLBnSCjm3DF2t9OU=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=Rr9nj0OxLvoLAXYyyd1FoIrSXwf+M7V1ACTE0WR6QctSJ9s2F1SL1H2K1d06dUihj
	 BTcaZ+/zfz7KSwKfGQnUAqFIRxwhvs8caFmu3jwATr+MbSKlHXsfKs/qvX7FjAN5W+
	 rn+06B2OMVRMWamW3HV/EAaeep3xgDF5cfm/vIeUttd3RwSlvajjcNSUz9MsFtDa0b
	 P4h5PgfwrQ0NBPPSu3nNmAdx8P6WCJm4JLI9vHtDIOMkL/72X/rmChhNa7WM6APD+o
	 DNK2EcqeRC5J4hStWryTR/R/G7OaMB+NsFpeV7T68rQeH4W+sOkgXLRA9/IlnV3KWs
	 QvQiYbLcEtZmg==
Message-ID: <sashiko-outbox-239045@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] selftests/landlock: Test io_uring requests against the
 submitter's domain
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261128-b4-io-uring-v1-1-60c17b60023c@northecho.dev>
References: <20261128-b4-io-uring-v1-1-60c17b60023c@northecho.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 21:37:05 +0000
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list

> From: Christopher Lusk <clusk@northecho.dev>
>=20
> No Landlock test covers requests submitted through io_uring.  Add one
> that opens a file the ruleset allows and a file it denies with
> IORING_OP_OPENAT, on a ring set up after the restriction, with the
> request run inline, on an io-wq worker (IOSQE_ASYNC), and on the SQ
> thread (IORING_SETUP_SQPOLL).
>=20
> Signed-off-by: Christopher Lusk <clusk@northecho.dev>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128-b4-io-urin=
g-v1-1-60c17b60023c@northecho.dev?part=3D1
