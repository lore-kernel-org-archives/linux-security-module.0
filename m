Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597729;
	b=KLJPASuFspYTTyvD/XvpYxwQ57T+M9tkeF21SpE/jqlyvi9ZSG/8/6W86HQdGvxsAGbq
	 qGZAtOemhZdBCYTfW7RdXlndMc4KO5OWnxsfj9rj1DmOgEpHqjEIxjxBLn3mD/9isFwn2
	 qab27FfXUmTWjCihKe5Du3pa+Sr1AWbN4JrjO5VnlE68jLic9uz+Ayx+/fkUnd2kyyZpS
	 jeR4erjV5YZBYyw520zRmHPfXf81ODphFWEnF5RQMEclvjLeiG0/4R9qpaPD4yplDNEz7
	 XYhZKjb9dFNFfAkFuhKMiHsYt9a1EsJj4jbXS1yRdKvQxedpQzSCEVl9t2H3LW2kz8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597729;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=RTP8Wgbd6kAN/k8Zqbo27BKGaiKVGX1Gy0rf/XV1W9s=;
	b=IpXZkicIaQXLLNfdlnTSyQ1OyaRQh82615mmkPjSo6bCr0RPSh+J3RoHGUcw6Z7rXU4h
	 bdgrphKhahcfk3ERf8giN1M28/OCShzgZI9aCZn75BqA6EgA1Qxvhvkotc/1FRJD+9gzW
	 KiSxvH6QK4N0cbeKurNMhRa5HDYLfCEGVcK2IVsNhCMcRMV18G832+kvWcTiv6ATpHRJU
	 SE+EHaXweMfmgUzRPpJSa6OGkar6UWsRO4CU4UM2tnYyiTAcszYOSXrdW/0lqX2KVlKt0
	 wvsl7fHNCB+Ku1A9ut+W/xae73ZoNURAMWZqDBnF8WSUvlI9HIZnXrZN0j7hARMY7Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RATfihGm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABCF0606A324
	for <linux-security-module@vger.kernel.org>; Sun,  6 Dec 2026 22:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RATfihGm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8056C1F00A07
	for <linux-security-module@vger.kernel.org>; Sun,  6 Dec 2026 22:55:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597729;
	bh=RTP8Wgbd6kAN/k8Zqbo27BKGaiKVGX1Gy0rf/XV1W9s=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=RATfihGm2AWIXaPWawmYAxgdHT7lRwCLC4+Ms2aYvA88xySaOxEVscWk4hjqVhubr
	 fR/uOCKfD3Dmp0b5fQU+O8AgLMf5y7F0nDQRw8V1VsSa+UsyC53avW+fCiT6dGR0iv
	 DU9hM2l8u56ICBHQBakEL+21j61fYja5iq76a6EoJPO7XEN0PJyn8F1RWGNAdCdkM+
	 qufEWPy4fmPTpARUR7HJEVZ78tdXq9sVO1gLfU9N6H3eXFP1/szMImXXriNRfXtUch
	 fKek0UbHqsP85Vxsm/+7V2LXV8/vXYDYSTGsmF0Ebx9hcJ3e+aq+VOHJ7whAy+Ti4u
	 8XI07ocifBepA==
Message-ID: <sashiko-outbox-252984@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] apparmor: fix NULL dentry deref in policy_get_link()
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261206-kbug-l1060-apparmor-v1-1-9e7c13239775@illinois.edu>
References: <20261206-kbug-l1060-apparmor-v1-1-9e7c13239775@illinois.edu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 22:55:29 +0000
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list

> From: Yihan Yang <yihany5@illinois.edu>
>=20
> policy_get_link() jumps to the directory of the caller's policy
> namespace with dget(ns_dir(ns)), without holding ns->lock and without
> checking the result. When a namespace is removed, __aafs_ns_rmdir()
> clears ns->dents[] under ns->lock, so a task whose label still
> resolves to the removed namespace gets a NULL dentry here.
> nd_jump_link() then dereferences path->dentry->d_inode and the kernel
> oopses on a lookup of the apparmorfs "policy" link.
>=20
> This happens without any race with nested namespaces: destroying a
> child namespace redirects its unconfined label to the parent's, and
> aa_get_newest_label() follows only one proxy hop, so a task labelled
> in the removed child resolves to the removed parent, whose dents have
> been cleared. It can also happen when the lookup races with the
> [ ... ]
> Found by a static analysis tool.
>=20
> Fixes: a481f4d91783 ("apparmor: add custom apparmorfs that will be used b=
y policy namespace files")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yihan Yang <yihany5@illinois.edu>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-kbug-l1060=
-apparmor-v1-1-9e7c13239775@illinois.edu?part=3D1
