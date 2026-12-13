Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797123835;
	b=kpi3hnfb3tdSgJ+EZjPQ0DBYUMArulp8FEzHcyR5/t7ukV0/FED/w5/mVnESwb04r345
	 bDWdrzYQ1mfnTyhGyda63h8UwCyuQCgtzdi4BvY8tIpi3PkCYFiCL0Iuvzx6U6hfFFxuK
	 WxOEHV6WFgCGdDDM+SnZH+meJEwF5cvLfgM9RRZ0qo1Xqul1yi444wFIhJVqgl/bohfsy
	 wtqd0zcNpjsWyj+4Jqu5kRK7lvwdl/vOePvr6YZBwvV1lvN1BtTmIXEg80dJy+n4FtpId
	 1d+1iDiEvp7GtEzPBOf1/P+1EZQ/irkl/5ln/NkWBoXczZaApAsWnqIUK88LxOAOZdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797123835;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5OOlIEcN0WmfWKtxfdQ6oPEEbc5be5omE4wbc4QslW4=;
	b=o1pMHiY/B7ccgPdewZlvucXS3drFKEuYha9bstJ5PG0ZVr4peN1WYMC24qFnFYmsQ9r1
	 FgSJmmkfVlGQPBqNrq1IQNZhQzBIqil/N+uGiOy/K36YI7vZltvf+yWlRC6aOMWzYXgxJ
	 duWyEJ1IoPFHG+rzodcUrrW6ZX1DvcP5czbQclRoyaXI6MR90HjaIbpDdeWP7tHrabKin
	 GyjhpIUEUrWqih70uxBBCDmCL5fDCIJvPYC7L926Szez+Lt59g9etXJf/h4eETs/81sOt
	 aJ8whmFKmssYbbuC65zI5BTQr7gN+bDMlDgPv1YALcxMn7MEPz+CHe0wTg1dZG2TIEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VuuMBLK0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F3E606A31A
	for <linux-security-module@vger.kernel.org>; Sun, 13 Dec 2026 01:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VuuMBLK0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 067A21F00936
	for <linux-security-module@vger.kernel.org>; Sun, 13 Dec 2026 01:03:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797123835;
	bh=5OOlIEcN0WmfWKtxfdQ6oPEEbc5be5omE4wbc4QslW4=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=VuuMBLK0ndS9i6FHq4L9GXqIrzIeRw99Ke+J1AGbkJDbUZUfOlqet4wtGgTdIIjoa
	 r6tHomZLK4D3BAmZ4QmNnS9uLXRwgqv2jw0buprkKktteU4qiilwxqmnSV3q/ivkgw
	 vy/6eMwPypw4gRABRC1GHZXoO3jilO8OjJfJHYCj1zEbneJc6bIF2wm9vO+6MQlby/
	 zYLsoCLaJcXpLaFUk1Z3mNa/guzV9nBAek8qq2M6gAYJYAUVGYqSa3nXFIW57IwD4E
	 51SN7ohs8sRA4RyTWgaEQVzFzIAjk2eN5Jz2eUL2MDbrxMnh6biUOm5EQjZEZtYJW8
	 AFSv9EQHif5cQ==
Message-ID: <sashiko-outbox-266152@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KEYS: don't stop at a shortcut when looking for nested
 keyrings
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261213005534.9426-1-dingf3ng@gmail.com>
References: <20261213005534.9426-1-dingf3ng@gmail.com>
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
Date: Sun, 13 Dec 2026 01:03:54 +0000

> search_nested_keyrings() goes through the slots of a keyring's root node =
to
> find the keyrings linked there. If a slot holds a shortcut, it descends. =
When
> it comes back up to the root, it assumes that it was below slot 0 and that
> there is nothing left to look at, so it ignores the slots after the short=
cut.
> A nested keyring in one of them is missed, and so are the keys in it.
>=20
> It takes about 17 links to keys whose index hashes are similar to get suc=
h a
> shortcut. From then on KEYCTL_SEARCH does not find the key in the nested
> keyring, and operations that need possession of it can fail with EACCES.
>=20
> Keyrings are either in the root node itself or below its slot 0, and slot=
 0
> is followed before this loop starts. Anything else that the root points to
> holds no keyrings, so skip it.
>=20
> The loop descends since commit 4a74da044ec9 ("security/keys: fix
> slab-out-of-bounds in key_task_permission"), because it used to mistake a
> shortcut for a key. Skipping the shortcut avoids that as well.
>=20
> Found with the help of our verification tool and the AI coding assistant
> Claude. Claude was also used to write the patch, the test and this text.
>=20
> Fixes: 4a74da044ec9 ("security/keys: fix slab-out-of-bounds in key_task_p=
ermission")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ding Feng <dingf3ng@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213005534.9426=
-1-dingf3ng@gmail.com?part=3D1
