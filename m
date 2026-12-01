Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796096184;
	b=IHaslO9cbG7QpiA84JvoflzQo5YaHrk3EVtQ113pvuez8rEATbPsYiHWnMmDijTkyrPU
	 swPps18XzPTyq29kh89ZHiRrR40AWaioqM8bKLgKzo31pHU+3ALWsOdvroNrjvUaCdsdu
	 pMrOtdIgzr/+OiLHz/witRgT6y3dfXlGTbQA/w9SjAATcAss1tdJ+0DcEC0PC8Oc1dP2X
	 GnFY48DPohK73sqkTLVsDeY/8xJzuR1T6QvgT5lXnlD4GoXn/C7GALMWeODXidZlFVOyZ
	 X9h7DeSad2FbEGn3xNSZ12sXvm6hOwpaWObUSGezwMvLwMPCH3fsn/E5GjgMp4hn74A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796096184;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=oOaFoMbJCK2jP3D7d3dD1oyYmX3nPdnkw1nbn4okS0k=;
	b=cCTSJDMOn7fq5Xrvh4vC0SEOE+i3UqygFpPHpgKpD/KvvI7IHHeEQdAhHtB1G9jIg204
	 miMlNiYMT9/ENdfEuC/yQh+3TSMk6sxi4IqHN0mGOeuus1mjZuvuEIreH3TlsHKwSr+fD
	 agZaqrZuH6/0lpk/+umUfAj+GeYMYEMroYZnnQAom/eLVS/H9EM72kiYVRtm2SZEyY7CS
	 +212eCo14je62eHcV/iu7xc3AKct7bbAMIYTR3XblYmFT2R7XMIFrG27l8ndpXMnDNFHu
	 vGtqTY5qhggKRI4ltmFt7e2VBCqGXMAKra8AgDIRkwDfr4/smM+oDsQmr/l72k8bcyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5aMfwLp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C0B606A32A
	for <linux-security-module@vger.kernel.org>; Tue,  1 Dec 2026 03:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5aMfwLp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 582B41F00898
	for <linux-security-module@vger.kernel.org>; Tue,  1 Dec 2026 03:36:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796096184;
	bh=oOaFoMbJCK2jP3D7d3dD1oyYmX3nPdnkw1nbn4okS0k=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=f5aMfwLpNWzJssgIi35ytrkrZpg/+TodTEakWUCda7ASlEUN8gfaSvLGwZf0MoDuI
	 hbzzfG66am7fp3h/G6DBZXo9AIdgiNdXzw2lbTeJ4/Bv6LteWYEL/uhFa4tb6OvXxd
	 wko2zlPfZL8HWccUHBhzNGveltx1dyCZ1fSjY0B0gxnEiOX+cCSq6LMm2OeVDSJN/n
	 NIDzpbbU91Gjj2BSl9SkOLbVgaJXgO1yTg3UiQT/OdiI3AA1dmz1HTBaG36+XC8bOQ
	 zfO/6gGcNqhg6Lw+VSMI14mZ8aH/PA2Qn8g4f+29rzeGj02vx8p5LBtP4BlxJHNt2a
	 NxZBwpyOt78cg==
Message-ID: <sashiko-outbox-242450@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v9 00/29] nsexec: Staged namespace execution
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261201031002.593830-1-jarkko@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 03:36:23 +0000
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 29-patch series:

- Patches 1, 3-5, 7-21, and 23-28: no issues found.
- Patch 2 ("userns: Add userns_set_idmap() system call"): 1 potential
  issue (1 Medium)
- Patch 6 ("mount: Support MOVE_MOUNT_T_MNTNS in move_mount()"): 1
  potential issue (1 High)
- Patch 22 ("ipc/mqueue: Implement ->set_nsexec() fs_context oper..."):
  1 potential issue (1 Critical)
- Patch 29: skipped (not reviewed).

Detailed reviews have been sent as separate replies to patches 2, 6, and
22.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201031002.5938=
30-1-jarkko@kernel.org
