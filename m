Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797186197;
	b=OlFazVpaNOZyHZAJAVPVfCQn8oogxSJaDXuWXd2nIppxEPZ3+RizBSILx1AHUBft+wMs
	 O72syEu8WXZcVdavW8ke3UTvQ3XONuR9A0yXZMo2fqNg/7ujv/ULojoNMgdBosnVOe11u
	 ZN7KQ3iHZevBksQZWJWjz6kbTHfVpXSW7zCDi54k2jJZ0fDPQ2KOKj3tPFZtIo/MLMJN4
	 7BdHALOdxZej2WLtrCThijVWdyNUtAhm7D8T+pF6Skf16MzZHf+oebn8XoBjpxZlo4tzD
	 HewMf8NAb2Jogcs/nZUHtkqFWWeHyaQ2ItWiFqdjt4VFatetL3oMvFyu90YNg4xo0gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797186197;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zBp6sQa4cABZbhvY1npOuNqGUjBoeNHvjj93UcuQ+EM=;
	b=kjNFcQSF1HFOSjEn2Uq2y2Z1NwhXVJQjy0wowXFmPgv/RZ13r2xFDJIZ1hPxi8u7NPZ6
	 UWqTTw7ZYXVZTKgM3gPNemt+PIxqwcFyUWY8CacEG7Hj/wTZssMfO2G9CQ9nZNwtlGdv5
	 dj1retMdGcVDLcrRDDFynEVKkDqrVsGaKK9Jh5iD413MosR3XNjKnMnoQFl5kKj5JxAyN
	 oUJrmeipbt169lv0LrlFS0ni949Vd2Tmq2GkpnmI8cu7xgPpoJfLjp1WSOGDZKRFucqJK
	 hmTooFTgYhNdi0TbAyqSDTxfynV67fSKmu07jpF4Mwo+yA4kjaL+a0Al2LYgArDgKAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SoVSB3tv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87415606A31D
	for <linux-security-module@vger.kernel.org>; Sun, 13 Dec 2026 18:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SoVSB3tv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 593231F00936
	for <linux-security-module@vger.kernel.org>; Sun, 13 Dec 2026 18:23:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797186197;
	bh=zBp6sQa4cABZbhvY1npOuNqGUjBoeNHvjj93UcuQ+EM=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=SoVSB3tvk1gGuJK5cmQiylHyVxaqeXJHDj5w6heoqlIJ6cjWhU4OM0AuRjYv7LdbY
	 92soQAQe0K0YgyGofJXlLak5LmXBlrbL/yFcuc52qDg/ci5li324yYJLry1kw/gV7z
	 TOcI4yv15+IrLVW2SOQbckLoJezw5Ma8DDfpJGYXjj2iP6BxdrP3zOA4Atvtyv005a
	 +HVgp285ALLplaSbvji6i5hYGA1EmL5cu5YJticHssy9lqwgVK5LmzLZH5AnHxWgmo
	 qZIwh6p4WQt+rNop45iiWNqczBq5OurWA+RFEzCJ1779y6BEhDx3DJogxS0qZ6EDNM
	 dzMxJ9SDdb8LQ==
Message-ID: <sashiko-outbox-267143@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] apparmor: check admin rights on the parent ns in ns
 mkdir/rmdir
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261213181201.1545866-1-fabrice.derepas@canonical.com>
References: <20261213181201.1545866-1-fabrice.derepas@canonical.com>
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
Date: Sun, 13 Dec 2026 18:23:16 +0000

> ns_mkdir_op() and ns_rmdir_op() create and remove a policy namespace
> under the namespace that owns the "namespaces" directory being
> modified (dir->i_private), but they call aa_may_manage_policy() with
> ns =3D=3D NULL. aa_policy_view_capable() then substitutes the caller's
> view namespace, so its aa_ns_visible() check compares that namespace
> with itself and always succeeds. The namespace that is actually
> modified is never checked.
>=20
> The .load, .replace and .remove handlers pass the namespace that owns
> the file, so a task whose label is in a child policy namespace cannot
> load policy into its parent. The namespace directories do not apply the
> same rule. A task that is confined in a child namespace and otherwise
> passes aa_policy_admin_capable() can reach the parent's "namespaces"
> directory through the "policy" symlink. It can then create namespaces
> under the parent and remove sibling namespaces together with all of the
> [ ... ]
> changelog were prepared with AI assistance (Claude Opus 5.5).
>=20
> Fixes: 4ae47f33354a ("apparmor: add mkdir/rmdir interface to manage polic=
y namespaces")
> Cc: stable@vger.kernel.org # v4.13+
> Signed-off-by: Fabrice Derepas <fabrice.derepas@canonical.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213181201.1545=
866-1-fabrice.derepas@canonical.com?part=3D1
