Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882150;
	b=kyMOAKPFACfEER+2s3o6O8FJOpzrnJ/jQeIgcs/thLcEw73rJqz4Uv2Uf34+QDEAwR0r
	 gxvj1eAGwBtL/wKLaUSQmmORx6wqivspKFqNrKhxMZKqrkwbXLynoqwPX/CrzGuAtH8j5
	 0vEcMa/l6ASyCJWMbMziMAYgTOJCYyRHd4fwXw2lE+AcbXidqUnRx4EqKnkru1kK5I84i
	 upTi7VR6eb9fa8Z+dgtsaZ/vPMXfFVT4cvIMPcnLyfir7nQVDcy1eJgWhplJ102CiQSRR
	 bPBASg0fA1av5TpR2WEg0dgeyr5DnhkuiTZk7VNUOvQenp6Wip5DZfKdxDMLAszwV7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882150;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cUrXDX1s4vRrcRwJKltlFMG9ruIpNnNpWoG1PPz5TuM=;
	b=JCADSVsrbz9gVWM8hD7/2d4mwj0esvw170yFs7loIb1VnnUdAqNqVgAU8oCSXVJgkfwj
	 GXqgmOeBzzpbJV8nXtHZUYCdN5ZfkRdbIZVQO+ejJviJW/dBBuTmWVb3waHdW4+zTdf5a
	 Pg9blnbel+b5OuHD1BKAacw5aqzhINDb+WrOcfQJiNtjSjkQYBlImIeuIlaAbEmt9b/X4
	 HWthWgGQZVWcriEPeW2lHtLqhlifCwZiiUbO6hcd/gzvwH8PwT/IKfyR2/IBx2jQUhjab
	 Quzsn7vNrYZY2ExKSpZAUBXg6DMP2qub/bYlD34EqCtlQvmyefDkuSJT+2XVyU09YaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3aWXY8h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42503606A31A
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 19:42:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3aWXY8h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3EDF1F000DA
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 19:42:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797882149;
	bh=cUrXDX1s4vRrcRwJKltlFMG9ruIpNnNpWoG1PPz5TuM=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=E3aWXY8hy+5l9wbH8FRvYwzZ4Vk2xnnM+OIrX6Vnvqe2/CG5Z7aDGzHFWlcTYLr4P
	 8z69MJhzpWHvi9c2pszbV38PI8XFBZLoCRmoWczQ27XIhVx39ZbaBShHSAdt6mNRY9
	 XbfMN7jQE9R/yi/xnHxi4AE90exTnp1qPHeC+f0Flh2O3cr3Z9hoT1qjzZhJX6Z98a
	 KR9ln/MjFFMSpmqWHLqWKFgWdXazPiAxoEYHSsKPd4nuFum6EsA7cjjiiT/3NOv9yh
	 x3f6gy7UhEbxuniaejzLlKdAfdgtbyyvonMlm511xtt1gRkiySM9PE2zA0nASojm4J
	 dZ6YRkykSuiUg==
Message-ID: <sashiko-outbox-282984@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] KEYS: trusted: TEE: Disable sysfs bind
 attributes
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261221171316.1184659-1038-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-1038-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:42:29 +0000

> From: Jarkko Sakkinen <jarkko@kernel.org>
>=20
> [ Upstream commit a361f81c2db79f92e5af145d7728ab757d81f55d ]
>=20
> Suppress sysfs bind and unbind attributes on trusted_key_driver so that
> userspace cannot unbind the driver and unregister key_type_trusted while
> the trusted module remains loaded.
>=20
> Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-1038-sashal@kernel.org?part=3D1
