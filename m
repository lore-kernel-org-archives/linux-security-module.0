Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522047;
	b=fGTBaXhIYB27q2q7nTsR3HvBCaynIFk49a6Af8NaaOwM9hpVIunXD5mgp83BuuBDc3q/
	 iG5TjVx3T6u2GhQqkWMytQEgwX7PqAG3ctW5A+GzvvhMSWYKAmivQnxmCG5B8gEnVoDFN
	 DBxAV0ebPx8TDWu3+FOabggtYsl+22+2ll2evhgAAwWZfIscWMRJbLqbgk57/uxDIBoTY
	 y/2h8EM7jRxszFjjHVnWSazTOMCCGJcxs/2qBT+Ttmw1yznEDsztln3EJc4ni+Cs77jqY
	 c9j4z8v0XalQ6hFoCdjvPNgUniz9Sz87DW9QJ3+LYJOz8G3yhlgXKwE3ftLL/24PFRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522047;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=99WslRveIVyufnL9YkwdA1u1d6PlkAcAYgorH56/+Y0=;
	b=mlMcucK0yhAMcPwDLz6152yedOS4tkyXcvPxo/qqNqleHNuzele1REiwSeDHEwFn5s6q
	 N4Wt+saYSQ9XT7XRgu0/T2uMkh8ttgidXRlFMMLHfPTajyFgEswNSqKbiXmbm7X31LRfL
	 KHisEoGgMGlEpkrGH729nTp6elhyOsUQgzJFCgD2ngrRQ8ymFYjhbVKTXTfoYhmOBPGq7
	 0D6oHHnRmVhX3cwzlfNAip4yV7iHfBPQOLvQPUw00VfYtVsdRhpMOA1cQceoYfjgw19bD
	 +htkxyoev/vLp0slDZW+mSD177X8Pboix5Et/6lP+DXSiKWeX+S3pWlnP0AbLRnd5Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xud+MXXM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63AF6606A31D
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 15:40:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xud+MXXM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7A2A1F000D9
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 15:40:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797522046;
	bh=99WslRveIVyufnL9YkwdA1u1d6PlkAcAYgorH56/+Y0=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=Xud+MXXMQ1zHw73UxNfk+35DHjLmOJRfyGUmB+NGomrTidsj+FA7mcZN52mAl2VnO
	 frVLFtAw1d+cm7A3xWPf4abYpn0R13G+9UeoxZMWYsqtCsHq4FMqutsz/QjkzI8qlK
	 qy+9jtWJwNx34dgd+cd4nui5rAe8E6VxIL1rKKSu9YpuRDf0E4lVUBSIMDoTPkKU+V
	 qcw+D3kAZ5a9lIn4aZ+xVtYlEVboqGMb8wqXl7FuslKchkibCll3m9vfsOEXcDMlQB
	 pJ0tA8oFH3zPTkozSFS34oRZvziuvUUSy1cM/Wg9XjtS6QHOxcqfvg0m3kVtSFJIlA
	 50YB9zHA9ZmOw==
Message-ID: <sashiko-outbox-275583@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ima: don't print the raw value of a kuid_t
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261217-b4-ima-show-ids-v2-1-815be5f27d3d@bacik.io>
References: <20261217-b4-ima-show-ids-v2-1-815be5f27d3d@bacik.io>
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
Date: Thu, 17 Dec 2026 15:40:46 +0000

> ima_policy_show() prints the raw values of kuid_t and kgid_t, which only
> happen to be the ids in the initial user namespace.  Use from_kuid() and
> from_kgid() instead.  We have these helpers so that we don't have to audit
> all the users when we change something about these types.
>=20
> And this prepares such a change.  With isolated user namespaces a contain=
er
> gets all the uids and gids for itself, and doesn't need a range of the
> host's.  kuid_t and kgid_t get 64 bits for that, and the upper half says
> which user namespace the id is from.  So the raw values don't fit in a %d
> anymore.
>=20
> No functional change.
>=20
> Signed-off-by: Josef Bacik <josef@bacik.io>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-b4-ima-sho=
w-ids-v2-1-815be5f27d3d@bacik.io?part=3D1
