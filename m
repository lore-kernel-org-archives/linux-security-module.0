Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798816994;
	b=O+xYD+yQKTL6H9y8iEs/LiOGzCxrt3trjr0Vuam+jCePEJDuhbq76UsFtmbBzV1AKzov
	 u0iG4b3gR8ImJ9qqQlYr9/ALARzugnPUWeX5TMtMnZ4tgZfC445CTAZ67jqWgCZhm0g5z
	 8/6BstxKbLHB+PC74KfEX5dgmPP2yZg4RXvPKerv986we6v/x/S3RNd/bwP6PHfy7I/jG
	 44rb1rUDwrId0w32w81PoPH/rHMsI4Y37JKLX8mVOOpNri3Rbks9tR4vXBTOLCkROktyt
	 d4ISQhjhrqzB/UVVNzFfcRSOrS+Yo7HhHbYCKLDWsvhValBohlx512sQwhPSgZjxiYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798816994;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YrCpkiz0zSql8J/t50qAMl1flUBjJuHEgN10NdWiOBc=;
	b=gcY5v9QAwCVkxXIaqt5DckqKyQaXdmsDtcUsQr2+awzxSypqQuCndumZ5PwN5fUavM0h
	 xdMc5riNAVn8sGW1ms9nXI0qkAldkAw0rI3HFUTPuNRjjq+jO3jWUzgxA8pmrFspo+d3q
	 M1lxF6a7BtiJYJjetWoTsT2pAVHOcC/oukQp4PX7BKE5nZS1JrDsyDGX1dEaGFT0bCCeN
	 Zce7DtHQiqWAkMVh6uCUnWbmieNQrQ8e39OC08kDDGGFY3hPfDXGJxlagz5lD/2su9bhd
	 amWsNiGJIBcpq8Fp+s2PBQ4CYYMG1haT5NGOwFBh8Pyd3bk4Cbr+eilqUIP6f5+SRCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5nV8Qv0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B59D606A31F
	for <linux-security-module@vger.kernel.org>; Fri,  1 Jan 2027 15:23:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5nV8Qv0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3F8B1F000C4
	for <linux-security-module@vger.kernel.org>; Fri,  1 Jan 2027 15:23:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798816993;
	bh=YrCpkiz0zSql8J/t50qAMl1flUBjJuHEgN10NdWiOBc=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=f5nV8Qv06fRdSBkOIVSdzWXFKZxWazX9VDuuyM2Saw/uTblQvxMewUkn04/Esko8i
	 AlG4MDb70EUe+xkDfUfibq7B7UCHNczPUc/PLg1DwaJQRTu+LXbYayVG69e/NUFfch
	 bZEcAn9+TwHhDx9NW5KiaoQJUIa9gI8hCQdr27k+LpcRMY3uEGsFWnNvZdLU7uyl3N
	 zEdoXZhrfoOsEcrQbbkIul40yDNU0ESLT0NJ0G0hY2cUgw2/I1folJkSxpnhuJnRtg
	 TDo8cGpPAvGjA+nRIIkT8GKIoENs3nECz1JJ4Hze6Eka3sjNjiTH1qPNIwM8T56EgN
	 5AC59LWAI+ETQ==
Message-ID: <sashiko-outbox-294813@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] apparmor: revalidate namespace linkage before removal
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20270101151254.3493085-1-pointerliu@126.com>
References: <20270101151254.3493085-1-pointerliu@126.com>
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
Date: Fri, 01 Jan 2027 15:23:13 +0000

> When removing a policy namespace (":" followed by a namespace name),
> aa_remove_profiles() looks up ns with aa_lookupn_ns() outside
> ns->parent->lock, then acquires ns->parent->lock and calls
> __aa_bump_ns_revision(ns) and __aa_remove_ns(ns) without checking that
> ns is still linked in ns->parent->sub_ns.
>=20
> A concurrent namespace removal (two writes to
> /sys/kernel/security/apparmor/.remove on separate file descriptors, a
> .remove write racing with rmdir in ns_rmdir_op(), or removal of an
> ancestor namespace) can unlink and destroy ns before the second remover
> acquires ns->parent->lock.  Calling __aa_remove_ns(ns) a second time
> then invokes list_del_rcu(&ns->base.list) on an already-unlinked entry
> whose prev pointer is LIST_POISON2.  Without CONFIG_DEBUG_LIST
> (including with CONFIG_LIST_HARDENED), dereferencing LIST_POISON2 causes
> a kernel fault.  With CONFIG_DEBUG_LIST, __list_del_entry() warns and
> [ ... ]
> v7.4-2202-g4282ca8931bb in QEMU.
>=20
> Fixes: 999b4f0aa231 ("AppArmor: Fix locking from removal of profile names=
pace")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zizhen Liu <pointerliu@126.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101151254.3493=
085-1-pointerliu@126.com?part=3D1
