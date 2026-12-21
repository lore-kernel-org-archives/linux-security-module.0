Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797880465;
	b=ob+7Fn8v+ouMeBgbRtAYZ/AkNsyAOwLAgMtuE5i+XuqG2v+rQPMPhSt5bvwJT/G4H4bN
	 /bTgPOKsxKOmu3NWOve5XpiEaveAUZZMUOia8Ff7kf261ZhhJpAOdplpOLH4hlUDtsqDF
	 sN6zFPdbFbLSxYsr9FzO788WGEuaWRUFMC3RnlIox9jjp2Hs+jxeshRd1NPEobJ5/1UsC
	 7tACkN8Zm3WW8letoZns7yKW6U4PNNObTSgne6O+KfMuK4AWVYDxfKrZXA/j/nINt2ou4
	 vzzkDe53dB+ZrfQqufLVRn5CJ6DvgOZfJ5sw7pBgNBRo7caqPf1/muTc/0GkPnN+kFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797880465;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cIXRHfX+ruW33dNI+3kMxVKQLqHEo+oomRrBXpMS7wM=;
	b=ZL0Nr716ciVbBv0c5IVkuaB224IMI/z+Ii3YUGmONGoIihnCXE0ZJhoXxt9Zo/uHSYFK
	 f4f/FRENuVmms2/ofhrmc+T/bIUPPJUNRS5PTpptV7wQBh7gSiSTOTVo2csxEvorQ/gKJ
	 rXyZ4ofu7TLmdYTHPMqpqG5SlTVRxwFrnCX6gCW9W6/8bxu+oQ7DftzfCaKMCoHfcFhSx
	 WgaGPThAPZ6bwY07wVBqs0wZ+LaD448UeqIKSHnknXv0P73pLq5JoXYXAA74mabHNmCcS
	 3oATwd6jKuHDKT1IO1kooaWPl8fX4v3xilVvnQGDvzVizsN50CifUr7CmQx7JU4cmSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ihc8o8vH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD106606A628
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 19:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ihc8o8vH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F7411F000DA
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 19:14:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797880465;
	bh=cIXRHfX+ruW33dNI+3kMxVKQLqHEo+oomRrBXpMS7wM=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=Ihc8o8vHY0mUtNUNzwkW7X/knjSWxG4hYxCYY70jdW+dNFNBgju0dGsTafkNz3n6t
	 JoUUDGP+VXWhtWn70ofaCP1vfc0MBXW+toYQgxjtAMHP0XHUfQBrQ2sP594TYNNFJk
	 FxVJpfC4q0d3ZhEIfe9+81xnYquTo2GJelUAK2KJDejvNr7kdfsaSxnTIO9yUXTSuz
	 j2aDDqyKOb1n/JrKJrdllDxqkY4QJAnIKEuFBZ7OxbWaZwYwwbeX0iMFpt98d/94Fq
	 pHyZqIlelQq7QC6IBbNxOxUqZFWa5ipxv044/AnTsjeIqaKJoq42RHeVTADnG/csmq
	 iOOALaMIFuaJw==
Message-ID: <sashiko-outbox-282765@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] landlock: Add missing EINVAL case in the
 doc for landlock_add_rule
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261221171316.1184659-816-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-816-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:14:24 +0000

> From: Tingmao Wang <m@maowtm.org>
>=20
> [ Upstream commit 4feb6879b9ab42cacb905f27a44160b7f1f49d85 ]
>=20
> This is another way it can return EINVAL but is not documented.  Document=
ing
> it is useful to help rule out errors.
>=20
> Signed-off-by: Tingmao Wang <m@maowtm.org>
> Link: https://patch.msgid.link/20261116233139.206924-1-m@maowtm.org
> Signed-off-by: Micka=C3=ABl Sala=C3=BCn <mic@digikod.net>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-816-sashal@kernel.org?part=3D1
