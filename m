Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798603070;
	b=fQHIHDDCXSp8i6VMTLkrnq6mkZQBaUQsX5oVh328dPzs8cQv6gBJQvc8A1NOKJTjXdd+
	 wS62f3AbVNTiJcD7Z+pD1YVSX+auY2VH2SEhTQrw8+fK9uVvXnzofjVeauWAechjgGAbh
	 kj1Dx14eaJoghnU+lqrjfOJxZO+TL01BTm5lRYjdKDnQghPJOinxz9IRV88nfszVp1KVt
	 +7kDAj873f9kYAEBhZqscKWtsY45ANL0YL+hGGs07g6BEoJ5RNRaZGYAfOKS2GiMsjenz
	 iVak1Eclwhiyc0oBzYgZYZg3sQ66Q+f8AZGSxk4AR5KQI7TAM6M7f0LGwk6xTwU9J4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798603070;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QEZ0CGrSStQ+1UGqowXlRSRrEVs/iEAIGvQaKDX43QM=;
	b=s81RD+OZBqRqTszq0rIBKyNA9yh2gulgVRiLGdP8Kjv1L+pPRY7w4tYkT704PlYSwnJb
	 YoVCA0BQyiUtVWuMx/ILCHyKQKPV6SOOUFg4VuPMVf/mWpVew5ZqeLd7+5fHfpr7IXge0
	 +vU22vyPtKGKjWJvYa9hk/M0Xomp5aIlC5cW2RnGPDdqlDeTlVu0kOK7JXIzfEkz/SFbV
	 vh/FvdRJ7BjFFCctsOHh33zN5rDNYGrRtuyUohdmHa/9F6RP17UavNtjxldLDmPeWBuHy
	 BH/Jj3I7jIgvJ6sO39QRd9Md/KpvHID6ZkMQrYiH3MHlqRB98xHV8wDTTNtR6ZzlDjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dPAjEDXc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6844606A31F
	for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 03:57:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dPAjEDXc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C6A21F000D9
	for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 03:57:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798603070;
	bh=QEZ0CGrSStQ+1UGqowXlRSRrEVs/iEAIGvQaKDX43QM=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=dPAjEDXcRskXDT2ZA7F5W+Kf8atzWaLDRN4nCscO+vEHmCL0crzIj5D/+fO1uQN3y
	 r8K/Hh1navNDowY1f52Obwt6FUoD3ueiPdjJujkPy6B/9ZJ8NrzuDkp488T//rj/GS
	 0LlyV+AZyUwD0KGleExdC3LeJIvGa6fOm11m1YcLHrr/DwWH/w6V17C+fYPL4N8RSM
	 JTVuKpSXKKLyElWiImkh3fpmq5QJyONeukUXLRDDrQUJsGao3rsYv1QdN6gvnmThXL
	 14JsuiIPmETD34MEWELTOr4qmJU4AP2C3pYgvtDTROUZMTD/9XJW8+2MkvqdGCkSU6
	 +6vitBXh2GVlA==
Message-ID: <sashiko-outbox-292284@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ceph: don't treat every LSM as one that uses security
 xattrs
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261230-ceph-security-xattr-wanted-v1-1-f121a04a4e47@clyso.com>
References: <20261230-ceph-security-xattr-wanted-v1-1-f121a04a4e47@clyso.com>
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
Date: Wed, 30 Dec 2026 03:57:49 +0000

> From: Xiubo Li <xiubo.li@clyso.com>
>=20
> ceph_security_xattr_wanted() and ceph_security_xattr_deadlock() take a
> set inode->i_security as "the LSM reads a security xattr of the inode in
> d_instantiate()". Only SELinux and Smack do that, but i_security is set
> as soon as any enabled LSM asks for an inode blob, and Landlock and the
> BPF LSM do so as well.
>=20
> With Landlock enabled and SELinux and Smack off, readdir therefore does
> not link a new inode to its dentry ("security xattr deadlock"), and the
> inode and its caps are dropped again. "ls -l" then has to look up every
> file and get its attributes from the MDS in separate requests. If another
> client has just written the files, those requests can also wait for the
> MDS journal, up to 5 seconds each on an MDS that does not flush it for
> them.
> [ ... ]
> runs without, 28 of 247 with it).
>=20
> Fixes: 315f24088048 ("ceph: fix security xattr deadlock")
> Reported-by: Zhipeng Li <qiuxinyidian@gmail.com>
> Signed-off-by: Xiubo Li <xiubo.li@clyso.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-ceph-secur=
ity-xattr-wanted-v1-1-f121a04a4e47@clyso.com?part=3D1
