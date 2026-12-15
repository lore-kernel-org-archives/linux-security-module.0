Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364121;
	b=18A722+/T2pCVwF+EWmu8BOXaGVf0M+uFB7tD6LTNWpLoCsmiivEe2j8S5Dfp7BSnZvy
	 ZuBeT3XDU5n8I4rmIa3e20ZpO4M7eIMh9PDdvvoLXn6iRoOIZ2hvMb7412JCvqc4TH6Sr
	 gPyg7S9mq0dAlZ1ZyGxVDCyn1l4hcGiabW01Gxr7cKH9tAAqnCj31Q52gnnf5mKBBw4vq
	 W6oR0lmdQFRlHKrfzOoJuXfItmDce070CJgxu8Mz1IQ4RR8Qpww2591YHUshqmPZkWjfT
	 1McXvqHBUUtXOk4bBImnNniGV0rhvqlJ+Vf6fO8EByGb+76NmPMIomx8CAYLAqIheKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364121;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WXH3Y/fivMvuQkSW+Fq7clmatDrzbUip5SkahNSa4cs=;
	b=py/s5XNutLOif6qKfsk3uOVJBPCYUSzxnJHOVC1LU0GuXGLP0dn3NCA5kz0ObELkbI+r
	 Uc8IXs+TRLBYoVAY3pmOejQk6PhjtE8evstWcsFCc+3hJv6XSWAbioxDIaddMjMZn8uWf
	 1ILLhxWdsSA9D7JyCR4mkgPO9TtV734ZohfY0NNwEbEXuhj/AvfC1GDibmoLG0mC4GlCQ
	 1k2h+kUHsfy/EtBSCwQZVThq66SecfCe3i7aqyIYlduYKhd9WNpOqfxtqqVBRZLXfxAou
	 F8kBGEh/23ZpdRNhDgwQNXj6rykfZ9rJC5TXrbKy8xss+t/yeXHCzRSWCjEv0ro1qkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+DRB1NW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 858E6606A31D
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 19:48:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+DRB1NW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1529D1F00936
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 19:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797364121;
	bh=WXH3Y/fivMvuQkSW+Fq7clmatDrzbUip5SkahNSa4cs=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=D+DRB1NWrui+vV9GOzTnlhbCssux0TaFloARBxgg1rSlyoaEFSp+MhOvri5qhcmRS
	 mVWRHLA1j87ByD/DOuuOhdFljythKU3AWDehHjCZbP5jkRyDxmz/mmsZtMfQJ+o/8b
	 VHedj8hL8teBT93LG6vHk49oJDHDSftNFK7sDYT+Ai/U0tdxiJFecZ/o5hkyZDA/hc
	 CSyPXwo4+fUzGdbr1uNoY16653RV7A+AcFrz75zEqghGngUBEvsQ1RMdjIoPMgmL2p
	 ZGUJ/7pvL9DA/nwtD1j/O0NjGp7sKbMxi72CuSEIDsyWjdks7ak2Xn4ytOLjwuXdTr
	 Eblzu8plndvLw==
Message-ID: <sashiko-outbox-271373@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] KEYS: encrypted: Don't fail module init if cbc(aes)
 is unavailable
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <ayGX-DLLSRHTFDHe@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>
References: <ayGX-DLLSRHTFDHe@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>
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
Date: Tue, 15 Dec 2026 19:48:40 +0000

> init_encrypted() allocates "cbc(aes)" only to read its IV size and
> block size, and fails the module init if the cipher cannot be
> instantiated at that moment. That is the case where the modules
> providing it are neither loaded nor loadable through request_module(),
> as in an initramfs or VM image whose module set was computed from
> modules.dep: encrypted-keys has no symbol dependency on them.
>=20
>   (with CONFIG_CRYPTO_AES=3Dm on >=3D v7.3)
>   (with CONFIG_CRYPTO_CBC=3Dm on < v7.3)
>=20
>   # echo /bin/false > /proc/sys/kernel/modprobe
>   # modprobe encrypted-keys
>=20
>   trusted_key: encrypted_key: failed to alloc_cipher (-2)
>=20
> [ ... ]
> Not tested on real hardware or on other architectures.
>=20
> Fixes: 7e70cb497850 ("keys: add new key-type encrypted")
> Cc: stable@vger.kernel.org
> Signed-off-by: Volker Diels-Grabsch <v@njh.eu>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/ayGX-DLLSRHTFDHe@61=
53f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu?part=3D1
