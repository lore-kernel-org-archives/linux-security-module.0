Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317814;
	b=wWpDC+ODvqQGvj0egJJ09TeRPAJsvQJOmj/UAsYZ77CsNQV7Ldbfi37RpeIWUMvMOO03
	 qJR9ZeXSY5CPEDQhsatRm3ZJXRaGurJDqaMezJuEriCj01v2g7ujdgTIvx9plNVpGqWPQ
	 wnIvL/mzEcVB86fByM8KVeVbWzuHeuQ8oc5JHuna6jXc1y81KBm3xZnmIVVvnKGAHaTnk
	 LTl8phjJAmuCpw/hbD0GXE4MNKkJnXQPleHF4Br/HztyBjCb0rCILWEPToMfZ5AFhYcTC
	 TWeUCGvKg6bQOEGz8r7Td+pDb1DjFhYpoe40ebIfGgksiNkGcuBhiHKAvFoyn2YD1yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317814;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JuTn0Fz6+TO+9Kux+Ec66v765PXhndAhBqEpzd/m5ZE=;
	b=uyU1WRHtWm8OnKTxDFQ+m08Ad+1FiCY2byGmCW7kVRTCqcgeZN1dFowY1TORcPUtpExS
	 cuOm6LsbOSNGAdwm/GOmpiHcY3nbRjTBnB6NDTm6kC3cRpQfljwcDca35FtEMC2t69QXh
	 6pxa63e/lfhQbxXAHwEIwe48W+uax7Ex3HJz3D2CAaweF5HSZW/aTcMGdrRHOmTik8gY1
	 mww3vcyutvw+0I3AsoJto7jAUWbgb68D6pZh9DLw8POLJZedi9cHsXXO4clLuFqVicfeb
	 acjdjuqlFibm32xBnmbvZlcltn+BkpoKl1ZNLMmZOTPlts+zuwEBHhyKebwtvAGB2pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cDKHqGIK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC2D8606A31D
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 06:56:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cDKHqGIK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B85C1F00936
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 06:56:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797317814;
	bh=JuTn0Fz6+TO+9Kux+Ec66v765PXhndAhBqEpzd/m5ZE=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=cDKHqGIKM71ozRrVQ8RJsOrX61zUjb8ZiN4LvLIcXn0fpzpJpi6rH0jqvWExAJjvo
	 oZD/t+Lx8d07xOnc/BHPjJFxWat6ydjcdSNEy5nBRihPeDEq+HahHmC0Svm5mYnRX0
	 AyELAXmYVPRgnCGE1xzRu37BTdWbw5zcvB4w54A1jUyY36iguMk5fTlYJm6wxA7u2E
	 KN0bFPy/CIWG43b8r5pxNis59OsUclGEUhM8YOCilUSiubiGB+JWsIDp6o2BR9fHPk
	 eiNiPZKnAtXnadm1jexB/Kgn3Utnn7LvH1buHR3XuuHN47wDs261FWQHAY2Up6Enht
	 YBKZwdCU3VrDg==
Message-ID: <sashiko-outbox-270096@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] apparmor: fix out of bounds read in unix mediation for
 short addresses
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261215064547.75938-1-zhangyili01@baidu.com>
References: <20261215064547.75938-1-zhangyili01@baidu.com>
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
Date: Tue, 15 Dec 2026 06:56:54 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] apparmor: match_addr() breaks AF_UNIX autobind mediation for
  len =3D=3D 0
- [Medium] apparmor: commit message contradicts mainline af_unix and
  query code
- [Low] apparmor: inaccurate Fixes trailer citing c05e705812d1 for
  mainline
--

commit b6404bc12462bb381265779530a0700912c61563
Author: Yili Zhang <zhangyili01@baidu.com>

> apparmor: fix out of bounds read in unix mediation for short addresses
>
> The bind() LSM hook is invoked with the user supplied sockaddr and
> addrlen before unix_validate_addr() rejects addresses shorter than
> offsetof(struct sockaddr_un, sun_path) + 1, so an addrlen of 0 or 1
> reaches AppArmor unchanged.
>
> match_addr() passes unix_addr_len(addrlen), which is negative for such
> an addrlen, to aa_dfa_match_len(), whose match loop
>
>         for (; len; len--)
>
> only stops when len reaches 0, so it walks *str++ past the on-stack
> sockaddr_storage and off the end of the task's 16K vmap kernel stack
> until it faults on the stack guard page.
>
> Any process confined by a profile that mediates AF_UNIX can
> trigger this with a single bind(fd, &sunaddr, 1), as seen on an
> Ubuntu 6.8.0-124 system:
>
>   BUG: unable to handle page fault for address: ffffd41daf820000
>   #PF: supervisor read access in kernel mode
>   #PF: error_code(0x0000) - not-present page
>   RIP: 0010:aa_dfa_match_len+0xe5/0x150
>   Call Trace:
>    match_to_local+0x6a/0x100
>    profile_bind_perm+0x1ad/0x1d0
>    aa_unix_bind_perm+0x6d/0x110
>    apparmor_socket_bind+0x4f/0x80
>    security_socket_bind+0x3c/0x70
>    __sys_bind+0xe6/0x110
>
> Fix this by treating a zero or negative sun_path length as an
> anonymous address, like is_unix_addr_anon() and audit_unix_addr()
> already do, and by changing the match loop condition to len > 0.
> The latter also covers the apparmorfs profile query interface,
> which passes match_len - 1 to the file dfa and can be called with
> match_len =3D=3D 0.
>
> The short bind() then fails with EINVAL from unix_validate_addr(),
> the same as for a profile without unix rules.

[Severity: Medium]
Does this commit message accurately describe mainline behavior?

In mainline, aa_unix_bind_perm() calls valid_addr() first and already retur=
ns
-EINVAL for addrlen < 2, so bind(fd, &sunaddr, 1) never reaches match_addr()
or unix_validate_addr().

Also, is_unix_addr_anon() does not handle negative lengths because
unix_addr_len(L) subtracts sizeof(sa_family_t) as size_t, wrapping L < 2 to=
 a
large unsigned value.

Similarly, profile_query_cb() cannot reach the match_len - 1 call when
match_len =3D=3D 0 because multi_transaction_new() leaves a NUL byte at
*match_str, which fails the *match_str =3D=3D AA_CLASS_FILE check.

> Fixes: c05e705812d1 ("apparmor: add fine grained af_unix mediation")
> Signed-off-by: Yili Zhang <zhangyili01@baidu.com>

[Severity: Low]
Is this Fixes tag accurate for mainline?

valid_addr() was already present in aa_unix_bind_perm() in c05e705812d1
("apparmor: add fine grained af_unix mediation"), so that commit did not
allow addrlen < 2 to reach match_addr().  The for (; len; len--) loop in
aa_dfa_match_len() came from e06f75a6a2b4 ("AppArmor: dfa match engine").

> diff --git a/security/apparmor/af_unix.c b/security/apparmor/af_unix.c
> index b908e744818c9..b58764117dbdb 100644
> --- a/security/apparmor/af_unix.c
> +++ b/security/apparmor/af_unix.c
> @@ -70,10 +70,11 @@ static int unix_fs_perm(const char *op, u32 mask, con=
st struct cred *subj_cred,
>  static aa_state_t match_addr(const struct aa_dfa *dfa, aa_state_t state,
>  			     struct sockaddr_un *addr, int addrlen)
>  {
> -	if (addr)
> +	int len =3D unix_addr_len(addrlen);
> +
> +	if (addr && len > 0)
>  		/* include leading \0 */
> -		state =3D aa_dfa_match_len(dfa, state, addr->sun_path,
> -					 unix_addr_len(addrlen));
> +		state =3D aa_dfa_match_len(dfa, state, addr->sun_path, len);
>  	else
>  		state =3D aa_dfa_match_len(dfa, state, ANONYMOUS_ADDR, 1);
>  	/* todo: could change to out of band for cleaner separation */

[Severity: High]
Does changing this check to len > 0 break AF_UNIX autobind mediation?

For autobind, valid_addr() permits addrlen =3D=3D offsetof(struct sockaddr_=
un,
sun_path) (len =3D=3D 0), which previously matched zero bytes before
aa_dfa_null_transition().  With len > 0, autobind takes the else branch and
matches ANONYMOUS_ADDR instead.

As a result, profiles allowing unix bind addr=3Dauto will deny autobind, wh=
ile
profiles allowing unix addr=3Dnone without addr=3Dauto will now allow confi=
ned
processes to autobind abstract sockets.  Checking if (addr && len >=3D 0)
would guard against negative lengths without altering autobind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215064547.7593=
8-1-zhangyili01@baidu.com?part=3D1
