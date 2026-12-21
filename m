Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876501;
	b=epk2cfK0gqyX7HOop/uRlCpzEnMutZRi0GKA85QohTEQ4YAp4NBu0j+ftciwCggcauMd
	 wyB3B4/nJfNAKurx+9kZWj0ctO+rx4ao6Osgc+ukj1zbzgPBLz7lsa9U8MLP7KcM2jg1M
	 dgTIMvmOpLDBie+G3iH23SrckM8/fQIRi8pP6tq5F1G05KABMpaJr5hyWPonxGJ+OTMXE
	 u+TiFpEFcN6KGFJLli5TZClXbxnXAuv/IHogku5m7+NAWdhHTfyeXH0htztQcvANQj7ZN
	 wB/1RkDa4TrBVMguLMg2qODFC5VTbdtZCY88LQAaDnOYTGjm6plfLXWHoalsoXqyMwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876501;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nEOuW1DbFWaYIIDAUZCd9Cve5zjAkW5dHGJezgQDBjs=;
	b=ZYN1r9jzcL97gsk5NxxgPCU5NpztcZR1yzZ2mkBbfLqVcnsryxHzCScMaN3VgSKE1P9q
	 UIcORpP20HTYZovtT5F9UVzI3+z5B35yUTCYbz6/s7f7TkGPnz5zt7YcWZ//Zunhk+goq
	 5qyMxdIEU086pLWjw78hwgUCU44cnG5DRMEGE58RLC+deIJG9cu8+OXBxzUvowDjqsZdM
	 ZLuCDxE5jVh+DxXKTo3xpzEiJ+zOex4lU+f6WFUboMgVD085QtSFYTsDAfgx1KOWHqQf4
	 ZH8LjkUjLNFjQIGQYZXWD0HGYmhGshW7ELicLYDOtocnN6sA/r/R4AOT8SRpHOTvnjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bu+LPVij;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A0C606A659
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 18:08:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bu+LPVij
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 943251F000D9
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 18:08:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797876500;
	bh=nEOuW1DbFWaYIIDAUZCd9Cve5zjAkW5dHGJezgQDBjs=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=bu+LPVijrIOFE1uPnphfAulelbNBsdPFpxYkT6p6xAvJze19l44Tq6z75hRFXC7Dy
	 yj2bS49Kc5sVPmUO01BcwC/HZD2QLTIOyFe1dTG/wXbyNrrEYzkHUJdAG3xSz5D95J
	 EdxX0JBfMWNgNSce4qOFUJun8X7N007M39lcV5sosX4VlF0VHqAwOjU57589iwP1SC
	 waggJRm9Wk+rM2drX4jBW1wvipW12f0PTkI5WzbP46x5XZtiNw8V29iIZLTlbKbWU3
	 q//h4gyRTQLIwf6g3/JwMjVgay+x2Sx4Iead4sTUWjIeJ5AobrU9jWLBs9VhBmnLY6
	 sBRXNhvhlLzYg==
Message-ID: <sashiko-outbox-282285@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.18] docs: landlock: fix ENOMSG condition
 in create_ruleset kernel-doc
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261221171316.1184659-314-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-314-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 18:08:20 +0000

> From: Iv=C3=A1n Ezequiel Rodriguez <ivanrwcm25@gmail.com>
>=20
> [ Upstream commit 2ef355c4e68648b9ba77d39c1b0129d06c0c18a2 ]
>=20
> The kernel-doc stated ENOMSG applies when handled_access_fs is empty,
> but landlock_create_ruleset() returns ENOMSG only when handled_access_fs,
> handled_access_net, and scoped are all zero.
>=20
> Signed-off-by: Iv=C3=A1n Ezequiel Rodriguez <ivanrwcm25@gmail.com>
> Signed-off-by: Jonathan Corbet <corbet@lwn.net>
> Message-ID: <20260831143125.151360-3-ivanrwcm25@gmail.com>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-314-sashal@kernel.org?part=3D1
