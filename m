Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139261;
	b=apfgU4h4U9tgAJY+I6XSiQ54Sb2rVTb5mWfaY6mVwMYDC3KFBNRQlXGzkHs/dV1wlwxJ
	 mJf4x9ERer0TaXnut1lnmChwSLzAyD7N4R2a12XcjrV6JI0D9Cxp6CNJ4T4hHhaAKmBxN
	 zEdwDSyX7BHhV+2966QLrKrnrSAvNLvqDr2R/FIr/nJq+7VMMtORba2FngMorFj4BVQei
	 XB+jsv4mrmzjrvP/py3RPEFcT449c/FiirWCJAIVQ7/0Br0ncBpzBhSAjPdNb1usDNoU2
	 QqOdKhTEs0ogroaaaALy/SJhoTRac7mXg9iCNylyLxNO2CEP4cWCTz7kIOq74Zq8txg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139261;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Y1FjqEJHLFQeqheW5nWgtAaWDjbO3NxsChBy48NVu2g=;
	b=OozY9i9ybn6wnUE9QOJrQVEcs1e8HzIiarf/CoggtsJR4Wi8pQwZHdUcY58D8MiHudWK
	 iTMUNIpIDZvvzRDzYoYuXkAeIwojmaur5kt1DlHOuD/u944Mkr2eAGvj55Nut55ePe7XW
	 GsixbKwS0YlBUelhzmgfiQsPERfNkUmEmVdUNKC1JnbrH730A9DtCy/kc2kC5MK9EbDlE
	 IFu/zIeQZLpUNFXgldlVQrB2BgM8UmheP2SPzlk6ASJjKPgQntO8pck+lJiasth0PCDgq
	 Zbx57+RPjW45bOclYjbzArSyNaX+HjPTuPh9laYkoIbfcdttpMHrCEXwRe8nEezJ9qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDt7FzKi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF19606A327
	for <linux-security-module@vger.kernel.org>; Tue,  1 Dec 2026 15:34:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDt7FzKi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C2F41F00937
	for <linux-security-module@vger.kernel.org>; Tue,  1 Dec 2026 15:34:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796139260;
	bh=Y1FjqEJHLFQeqheW5nWgtAaWDjbO3NxsChBy48NVu2g=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=hDt7FzKiaJBOFdlwpyWd4CtDQmrM8axRxdxgUwwUeIuAAyz5mtY4J5MCcOkJ0Dwnd
	 4SypkIjfLE1V/jOg+ryMWpU4YHDsxUlURcmcU9GUICpCSlgZhCiWDTdhYmQGoOVxIT
	 4WGCxA4gIxSVGkIlbDbCeUY0irJmpyo8RXUHp3cU3/uj//QiYAK9i05NISDpsHiAbP
	 GwwE7es+aRcq0vve4ZTwS9wJaaHu091m57fWFMFKlqm8ONKot6gAQFMr88zs8+XSC2
	 vzyC8Gwr8DJ+Jni+CZFVgKsUNHeKgFLQ6edCbBpiYxdg/1dQhKHRo/Jhjb4t3aHK7f
	 bN9L6AY+AMqsg==
Message-ID: <sashiko-outbox-243579@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] apparmor: don't take chroot root refs in
 d_namespace_path()
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261201-apparmor-chroot-rel-v1-1-f075c3d7db40@gmail.com>
References: <20261201-apparmor-chroot-rel-v1-1-f075c3d7db40@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 15:34:20 +0000
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list

> From: Arun Iyengar <aiyengar1990@gmail.com>
>=20
> The unix peer checks call aa_path_perm() under unix_state_lock().
> For a chroot_relative profile, d_namespace_path() then does
> get_fs_root() and path_put(), and dput() may sleep.
>=20
> Snapshot the root under RCU and fs->seq, as d_path() does.
> __d_path() only compares against the root.
>=20
> Fixes: c05e705812d1 ("apparmor: add fine grained af_unix mediation")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-apparmor-c=
hroot-rel-v1-1-f075c3d7db40@gmail.com?part=3D1
