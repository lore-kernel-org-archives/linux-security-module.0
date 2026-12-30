Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798672362;
	b=BR4FEC39H9XHZqNhmHG2Nevyuyf31x7E5WPr7x36yNEMtnkTuC9p5S1/SlieK400RIn7
	 nriuzOMnoNlA/PHi0lAzCjNOqjddt3Rg62CHCqQltJP/8OsEUBRSE26PCGVjbHDqUjAu0
	 phciu5T+ADcNbVBws+cuFWwSLXwSE3+sY6OkkOS1KiNhb/FzJfMy91GMUancKm2R+GjHC
	 VuBhL4/FsaaAMAN5otdY7uAE8MLaHjc5fIvWGKdwokwcsLHt9/vTYyOei3BNh2X5YNqxs
	 AtJrCg1Vo/ztnPcc2MYS9Nh4/a8GaEdhGQrfo3ydNm6GKr3iCY0euyl/aOLrUJvbBiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798672362;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Fqq9Q1Mk1C8W0qL2DttzgwTD03mYn1fd+u4ZYQA7TJQ=;
	b=12nn7JziparvB0oSoI35PUnJtl0F44pRcUC58GnwrXD4J3oyPI2t/BJRW7ggZGUdnlSe
	 KbWSYZG9biFKXoyaC6wRsBA58NsgFSKurGztbeJexBLRjvuVzoO6iRG1znmDs2PtXJfTO
	 GD9lV0KmJfc1JrU7xl5TyVBHb2JxnRmSqjrzlN22JRWsawFZjt6l9qPUNGjuya/0dCzNn
	 kAOESds55ibwh//cydd/m8LsXpFyx0avnhVOokP7CejI0097QbzftghNm51q8/Yw4z73v
	 i60Eyh+h7clRekRxs1JbGRYK/KKITH9JFW3u/9USddgy+UvC5viA3MEIBYnZ1Qi783Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S/9CilHI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D0C606A31F
	for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 23:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S/9CilHI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 949AF1F000DA
	for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 23:12:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798672361;
	bh=Fqq9Q1Mk1C8W0qL2DttzgwTD03mYn1fd+u4ZYQA7TJQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=S/9CilHIpECpnyd1jhnt7aJSA7Nes1evEHLy2n6DziUTm86dY9LVHgxHaRiw2kU4/
	 Aox6h1+6IPkWxnVN7kH84yIV9HO+PVC/jtIJL8P632gDsp5diNw2pPhBzhM8ZOS12G
	 /VQN/eLI3R5Lr57ciaxAvesWMk4MG4iUuDK6PFHsq0HQz7Ook8yk7ogXq8Y3u8OLmK
	 eUuNZIXcJt5uvHF5meHJ6pU5iz2T9PLPvnrZ4I2TwPIFOZ/cjD3JpKTLvYYHmAZDG+
	 O/Q1xFOv6kFseaI44Iq2NUTeT+Bu+AH2/5Y1nwCHrxi5TpfGHNR5pE/QkIoHFhxpba
	 xJxiIfT8ysYZg==
Message-ID: <sashiko-outbox-293395@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ipe: copy the whole plain-text policy in
 ipe_new_policy()
Reply-To: sashiko-reviews@lists.linux.dev
To: linux-security-module@vger.kernel.org
In-Reply-To: <20261230230436.6280-1-wanjay@amazon.com>
References: <20261230230436.6280-1-wanjay@amazon.com>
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
Date: Wed, 30 Dec 2026 23:12:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ipe: commit message overstates embedded NUL rejection in
  ipe_parse_policy()
--

commit 09e436dcba4dd960ac43e33a6078e41e6bdb8365
Author: Jay Wang <wanjay@amazon.com>

ipe: copy the whole plain-text policy in ipe_new_policy()

This commit replaces kstrdup() with kmemdup_nul() in ipe_new_policy() so
the allocated buffer matches textlen even when the plain-text policy
contains embedded NUL bytes.

> Copy exactly textlen bytes with kmemdup_nul(), so that p->text and
> p->textlen agree and a policy with an embedded NUL is rejected by the
> parser, as the test expects.

[Severity: Low]
Is the commit message accurate in saying that a policy with an embedded
NUL is rejected by the parser?

ipe_parse_policy() walks lines with strsep(), which stops at the first
NUL without checking p->textlen.  A NUL after a valid header and default
rule silently truncates the policy and returns 0, as tested by the "NULL
truncates policy" case in security/ipe/policy_tests.c.

ipe_parser_widestring_test() only fails with -EBADMSG because its UTF-16
input places a NUL inside the header, truncating it into an invalid one.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230230436.6280=
-1-wanjay@amazon.com?part=3D1
