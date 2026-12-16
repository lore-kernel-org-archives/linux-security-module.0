Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423865;
	b=YQj3HdEQwXImySp3EyRsVXS4/VOmGTid6O5zG4oIf7b0IJtx0g8+6V0+nVZZMwqsCNzy
	 PL5mPngkEAGnDrkPw0T3bc/aDx83ESEXOdDqnWIGe9sIg1Ar/FsRfASGBGw2w06FpKVso
	 gSMBqxT6Idy6V23NNAlSEdkw6u555m5EQ/jQBRo9YNz+sEZICvhXHLXycB10HZVhMh7lC
	 tdb3NwKj208dnxomDtw57nslnJgSJcwwIw8SNDXKH/9RyLzUlQuaxo5RPnwGcLx+wSwTa
	 +E4MBpX4ZSB8HbEP/S2YTfxdMchnITe2TtciFoil6FgTKOCtfwSO5n4Hx4V1tfBrfbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423865;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vbsMC0goiQjssVlISsLHmW32abiSsbSMcAoAT1rcl2c=;
	b=WSVi7/EBJ7r3qClCH2BV0vc3lMtkgOQZ5M6AGxaJAURrclza0Iuo6Qhkp0g/66QhvRzk
	 w3Yq4Zlr3ODGRZlKqiTjFGpw5lRoLo9MImrbndBU1ihnJ60RKCrzM9lAjQSWRtVgL+TdU
	 HH8il2XBhrvb+vn6PpLkscVFJ2brPPBAwDFDvSrjiA7rhStR4VhFuc7djVBJl2GEjAtPN
	 +bD2RdeavDaNx52O8GdQm52OqWxWFelsZ07c4X2YqX9NbdSMxRR+00uzu6CGdh1xDelwV
	 Hv60dmJ6KLM8SW+p9/XwIjHDZwzUYM4X11HCQp+oy+oiuKRjQkUNYEfsCFMQufM552g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ce8L6iJT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E73C7606A31D
	for <linux-security-module@vger.kernel.org>; Wed, 16 Dec 2026 12:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ce8L6iJT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73E321F01566
	for <linux-security-module@vger.kernel.org>; Wed, 16 Dec 2026 12:24:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423864;
	bh=vbsMC0goiQjssVlISsLHmW32abiSsbSMcAoAT1rcl2c=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=Ce8L6iJTFErXjbSNgljEAnx0Pr2fXFXoBhb8wLCUB/YsOMAHgcELMx7jScekpgj5J
	 1rxdIvqNlgokLMcX2l3ClfGUiEWGu/u6lfLs9Ef+hEwnwNRG+0Vl+bVpxdRns67X0Z
	 JWvxM7taF2ZCvNZEAwUuQIoc+f36EYu0FfPE5jGbB87I8i92mSTmTBRLNT4qCB49U5
	 683J5txdOqMpF5d1rRh4Pc/iYWrvbhXSkwyphDZSfBzXkd0I6PVI4BNiu8+uUd47S8
	 KfgPJuMXkMw+DZlehyQxS/axgPGPsyMj5cvZSkClya597Wy07IcdB+nADaAm8gtDkk
	 KcAlnpP9MIiJw==
Message-ID: <sashiko-outbox-273011@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 0/9] Extend PKWM to support user-created wrapping
 keys
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261216105019.981823-1-ssrish@linux.ibm.com>
References: <20261216105019.981823-1-ssrish@linux.ibm.com>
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
Date: Wed, 16 Dec 2026 12:24:24 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 1-6 and 8: no issues found.
- Patch 7 ("pseries/plpks: add HCALLs for PKWM wrapping key life..."): 7
  potential issues (2 Medium, 5 Low)
- Patch 9 ("pseries/plpks: expose PKWM wrapping key management t..."): 3
  potential issues (2 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 7 and 9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216105019.9818=
23-1-ssrish@linux.ibm.com
