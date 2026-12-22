Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963750;
	b=mvtfXroYkIw1lyBTiq35rru6P3YsEdm76zOMtkFHKI2zG/vnzANs86lfzhWvSO/fASRm
	 47zWC6XFY/beUjdMKyQwV00h1JCfJ8nzoGeGsyMV63lM6IS+dNm+GDN4/71FKvCSU7Mge
	 DdjUct4XrjhUppsMP5ky5oKInoEeuJJ8isACI7QO/w6nlm40J73jgFOIwuXTp5JFBI/tY
	 1ycJIdOgrUDgG/tc5du6Qxvg6+ry3zzDxqwwp1p9KwY1ZYMPrzUx0RzGMbrnpeJlrHcFi
	 BHC+Lz3cbtoI+5fiZziYWW3pL0UXq6VYS11/1Bm9s4YPPPpPqfKnu03cmbvs59q22Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963750;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zMSaXL8F/TXlQ1sXXJ7bF6d0QjKF934v/f6dhvzE53o=;
	b=jFXaIewalMCbwA/QxBRzulnF5A29y3X+oo972RKVQRRij8kHZLHi0wjyGgM6zVFMY9oL
	 TGQb68Rt3c7fFvXnqegDmCPz8DKFNFYZJiH5BtrN1Wc8hLJB/WY++uhP0xPuFg1jidyog
	 5WjpAB67V3TVGrB0bZTMTxxVAHjT5AXswZtKwb9eBuy8ggr6RROBPFCVTlCcy5xX8t76j
	 FEjeLWCdw51IMyD9EgVhGccNgGDqh9QB8QPiXiiwR4sIR+SuiP8iH7XU81MZq0IlJT18b
	 nWYogbzQrd0UByEz+gRlV5Qri83bv0THkrev2bBYbTgVKXjlOvGt6LUqz4VQLfRDdJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JHQISu73;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9360606A31A
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 18:22:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JHQISu73
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44C9C1F000D9
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 18:22:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797963749;
	bh=zMSaXL8F/TXlQ1sXXJ7bF6d0QjKF934v/f6dhvzE53o=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=JHQISu73MAmEKcEiDlPNWC/mgAH+DKBQUEMfcR9c4RA/dJlc72RT+x1SZu5A9/Dyr
	 Hf8itynaGpARt7obIs1wXiqNsB+VyDjv512S9HEGjClkcHXPqTsIcB81T4R/gnkTtq
	 wiJ8Li/xE3Aohrb14JImTDhHidTGiSwZGdySBWhgHbsNHO/QBCyI7TvVF6QDRx5Oob
	 zhgTOZR76Ptn5QwRG4Book9/0iMgN/HyZaTgGqwcjIsfD3q1urGgoFBZdfL60fIWve
	 Aq6PXFQ8hMTzSH+uPiqsJT4dse3Gk1OguPg+G5WufV7lZyl2fEXU+MsMJuLLwi9wZ/
	 dm6RS4cCZduog==
Message-ID: <sashiko-outbox-284805@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/7] selftests/landlock: Assert waitpid() and
 WIFEXITED() before checking exit status
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261222-selftests-refactor-v4-4-b1eced66ad41@gmail.com>
References: <20261222-selftests-refactor-v4-0-b1eced66ad41@gmail.com>
 <20261222-selftests-refactor-v4-4-b1eced66ad41@gmail.com>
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
Date: Tue, 22 Dec 2026 18:22:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/landlock: test_connect_to_parent() skips unlink(sock)
  on signal
--

commit 079ae0035768e9655ce3ad13b5b874a4a0dff55e
Author: G=C3=BCnther Noack <gnoack3000@gmail.com>

selftests/landlock: Assert waitpid() and WIFEXITED() before checking exit s=
tatus

This commit updates several Landlock selftests to assert waitpid() and
WIFEXITED() with ASSERT_EQ() instead of EXPECT_EQ() before checking
WEXITSTATUS().

> diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/s=
elftests/landlock/fs_test.c
> index 857210c6e300d..3c3ca81629766 100644
> --- a/tools/testing/selftests/landlock/fs_test.c
> +++ b/tools/testing/selftests/landlock/fs_test.c
> @@ -4695,7 +4695,7 @@ static void test_connect_to_parent(struct __test_me=
tadata *const _metadata,
> =20
>  	/* Wait for child. */
>  	ASSERT_EQ(child_pid, waitpid(child_pid, &status, 0));
> -	EXPECT_EQ(1, WIFEXITED(status));
> +	ASSERT_EQ(1, WIFEXITED(status));
>  	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
> =20
>  	/* Clean up. */

[Severity: Low]
Can this leave the "sock" file behind when the child dies by a signal?

If the child is killed by a signal (such as SIGABRT from a failing ASSERT),
ASSERT_EQ(1, WIFEXITED(status)) aborts before unlink(path) runs, and
FIXTURE_TEARDOWN(scoped_domains) is empty.

A later TEST_F(audit_layout1, resolve_unix) binds the same "sock" path
without unlinking it first, so it fails bind() with EADDRINUSE if no
intervening test removes the file.  Unlinking path before checking
WIFEXITED() or in FIXTURE_TEARDOWN(scoped_domains) would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-selftests-=
refactor-v4-0-b1eced66ad41@gmail.com?part=3D4
