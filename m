Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874384;
	b=JqW6VAt3TSx2nWoiysWBuNYoD0QFHy5PHPdVuHn2gFNN4guvWXUu5NOTmS02csOTibmm
	 9mZ6Sfr0dJ428nhngFMmO4q80kCLi6kFmq4HukbUFhObxbyPvwSFcjlwsXd6DtKvIPs+C
	 U68Jv3Ey+uuUEAsfsWhhvdgPBaD57N0KAoHYHTljbXRqjGsTe7p7FaYxgX6fUq2aUH2Br
	 Xg8j0+yfBu9Fur60CLXddcUtlmIfiD+qBUeAK8OxVCZkBfTFIHX1V9QWT6NkuohaR/Dls
	 Bv+ljlSYH9oYMRNoizatKB8XetWoTeu9RhxiSSHXZZpJWrzoot0AdTOIT0hKRUz/qTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874384;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wk3qumYJsc7kTJsY1CYmF2BISlJzeeuxhfsELx0Qm+A=;
	b=KAOysnrN5pFBhQvC701kRlaq+4CAU2+ZiTYK51E7A1E0FmLJSiwv4vf7L8sCMaPGGVfw
	 qIi6834bdWOeMREbEzJM3pwZf0yGtQaggAglFisSxSm+s/gPzMWraA5eW2rPvP17jnPBD
	 GsqsMSRfbLLQAxuuD9SyFgevH5J1gXBQixSsKmLpiz1GDot4fCmKcW2DuQF6Tj3BymbBs
	 jsTxcAQHRFSysYHuLBttAS6QVaBzvTiMW5LxqLQhE+U8LWVubwSuB2VeFTuPbdGRf2V48
	 gfOKEvK1XmyFKpHdjcp1emmODLXsw2FZ7+Ux8NVKBOqwdeg0F9S5rd4xtp98fhopzZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rnt+h5qH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E76EC6111163
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 17:33:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rnt+h5qH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9F7E1F000E4
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 17:33:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874383;
	bh=wk3qumYJsc7kTJsY1CYmF2BISlJzeeuxhfsELx0Qm+A=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=Rnt+h5qHQgVx45cRmtye28OMwNH0aWNJmMJxy3Oizgz8LBbke8PvZ2pIwaMJXLQZd
	 1FHweMd7MvJtKI3vqAcN+35943HlO+d9yPXIlIOVD8Bn8Swu8Pai1N2K7fY/k16yp5
	 1x9Kwzzrs7QfT9/ueI2uc4I7O/r7qcTewj39bA0gLDG9k8EsAZeGexHUQw8XL4RCzR
	 zJm+L4pxR8XN2knNkrs8BZcGzRjcR651ru/9UVEZ6G558Uc4PX/Qo5OjAsUH+lD/fH
	 O8s3mGFAHgmJL66qZlkLP9G1WgkEzo3WLNdaC+SRxodaft40vHQlY/Ggosa6ujTqFn
	 CHcUh+TnVBiLg==
Message-ID: <sashiko-outbox-282101@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] keys/trusted/tpm2: Validate TPM2_Create
 object sizes separately
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261221171316.1184659-75-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-75-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 17:33:03 +0000

> From: Srish Srinivasan <ssrish@linux.ibm.com>
>=20
> [ Upstream commit 9dbaf2346de978331f202d1a700b07af84c5795b ]
>=20
> TPM2_Create returns outPrivate, outPublic, creationData, creationHash and
> creationTicket in its response parameter area. However, only outPrivate a=
nd
> outPublic are included in the trusted key blob. The size of the blob is
> therefore not determined by the size of the complete response parameter
> area.
>=20
> tpm2_seal_trusted() currently compares the size of the complete response
> parameter area against MAX_BLOB_SIZE. This can reject a valid response
> when the remaining response outputs cause the entire response parameter
> area to exceed MAX_BLOB_SIZE, even though the outPrivate and outPublic
> TPM2B structures consumed by tpm2_key_encode() remain small enough to be
> [ ... ]
> Signed-off-by: Srish Srinivasan <ssrish@linux.ibm.com>
> Link: https://lore.kernel.org/r/20260926184203.479203-1-ssrish@linux.ibm.=
com
> Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-75-sashal@kernel.org?part=3D1
