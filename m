Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220419;
	b=BJ7m42MFLU7pLdtWEfd1jErzs0XPf4MuvKHAeF0Lm0nU/xQl0y2HIAWU+efB3VAGIEKH
	 FiXd5iRw6rXCkh6tDJqy8AnKpity6P7S/QNS/OBRgqgi8GUZx3G/cEHTkjCn2YKO/Tox8
	 0yvObHnDb7LcPlwCnxJist7Mu4NMh6UTrZnd4UmV2fH2aVURUZ24qQdiuE3A6Va1szySe
	 CjehrJnzQEbJiP6XDOhferfdcDZe6ZU9wEnETYuOAAGEzDX41tysEcEMWctVFhQwXs4br
	 CC+5dFTj2KLzPNkVtN5K4xbsN69qLN0tEai0udZQDZ9syG9pHIEPOPRy2KN0mBA1T2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220419;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IIUyu6CZsRfAx93TijX7XDMxKDv1M1boSmK2p5DrdM8=;
	b=zhxuab7STwIchJrcmTcVThMh6kFZoxxeEZQLW77bwIeadKAPGLAWStJbAhGMIsQQ3kIs
	 kMg7wrCAuD6MnV0oJBwRv7UCXeNC20I/AFIn/GJV3/P6QeXEiAC7NOMqku5zPQ8JzWXJO
	 vVUb5KNED8a0XCZdiyXgvJG7BZyeQ/A9LwWWfUVaWTLDeGJuZqeGvq0zxWFWRcz628g/2
	 BgraBoZZLnz4m3rQfF9+Aryc8fIYjySCyQln5zdLRVvM4kr2ZauaPZiLJcX4dA8oxaBhm
	 Ve3eMxxAE7/4WqvM5FTrCviqptmve7oFjrOEFIGWO/EzzdEA99vDlhCmHW7PYuZLTJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N9Y8t2Bg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 233C2606A31D
	for <linux-security-module@vger.kernel.org>; Mon, 14 Dec 2026 03:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N9Y8t2Bg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB4501F00936
	for <linux-security-module@vger.kernel.org>; Mon, 14 Dec 2026 03:53:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797220418;
	bh=IIUyu6CZsRfAx93TijX7XDMxKDv1M1boSmK2p5DrdM8=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=N9Y8t2BgqDenX66g2ANgTuLFCc6lXhJGudUwOYjfx9++O/36fePMS9NCHjKv7KSAd
	 x1/9HGTM9Cp5YrhdVUub35a+BvXpTbSWpSe3CPnTsJxLTzqu8kC5v6j0xllpGrV5Yt
	 BVIHRNU5rGNlUoopdlANkj9EeQCaFUUJ7Eh3BGtuPugray8zYMYHoaJLqADMEVlmGi
	 HBRiUy/ASORO0cX7Hc5eppku+fCBmRVdpphOgmtwVgUEqqRZZK92aw6E47Wr7EU1ss
	 eY3WpRw1OBnZtxyWiKLP9NfRW3yXSIpkA2W7F5kYChdBJjpjpTy7u8sKNITxtVfj7n
	 MiEReEsKHgPpQ==
Message-ID: <sashiko-outbox-267755@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] KEYS: don't stop at a shortcut when looking for
 nested keyrings
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261214034052.28465-1-dingf3ng@gmail.com>
References: <20261214034052.28465-1-dingf3ng@gmail.com>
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
Date: Mon, 14 Dec 2026 03:53:38 +0000

> search_nested_keyrings() scans the slots of a keyring's root node for
> nested keyrings. When a slot holds a shortcut, it descends into it. On the
> way back up to the root it assumes that it came from slot 0 and that
> nothing is left to scan, so it ignores the slots after the shortcut. Nest=
ed
> keyrings in those slots are missed, and so are their keys.
>=20
> About 17 links to keys with similar index hashes are enough to create such
> a shortcut. KEYCTL_SEARCH then does not find the keys in a missed keyring,
> and operations that need possession of them can fail with EACCES.
>=20
> Keyrings are either in the root node itself or below its slot 0, which is
> followed before the scan starts. Skip any other shortcut or node that the
> root points to.
>=20
> Fixes: 4a74da044ec9 ("security/keys: fix slab-out-of-bounds in key_task_p=
ermission")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ding Feng <dingf3ng@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214034052.2846=
5-1-dingf3ng@gmail.com?part=3D1
