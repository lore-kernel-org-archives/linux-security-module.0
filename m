Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797187614;
	b=jp93KemHEXCRRpF5v6y26+lbCKyPIxm3vCB8T+ZlsTdXT0iU8aLEVQSrd605IITFGbUT
	 Go0wlAWT/0Wem5L5bOFpFW8ygK1SULSvcW78yMSSY2iAWJ03fGyupUVz9hYL9q6V0GA9g
	 2OdozMSEC3uKKLAkjU78rxvLh5HTyBR5/aJNUnsQsE17EhU5bNJ+g+S5dix9Xhr1yRjJL
	 PJUfeQ3HgK2zMg72s5i3JPp1FzEbYww8kncIIjzgjBp1u5PJN5610+vp5xffmR5VdcxJM
	 B3drhY0G2pl+sMOX5uMv40YC2Gi/1sWL6wjTxE5UztGb6FRduGKO9i+GK0gHqXeWr8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187614;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qp7sGJ8ra+TirEJehFFDlXIqn09aH0DnAbgvhP7OVY8=;
	b=L87LtnLsNbNEwT/5MQMh6dwkVWYiASk1LLMieGDBdkGayFZJRu0/RlPEIgXxmU43W41m
	 cX9Nwpxa+lWO7Wnl1NwisTVwve/6MnAFRZsAkO6A71ianR1yeW2llvrbZvSysAkuHINDE
	 6Z3HKo6DgV/KcP+gAPxKNwNJ4D4Jk5DeFCgJftVejlOcI96+kKSs0GoHCqdWnXlZu0WWq
	 NmR/iKP//Yvn9oA7bAmQky7bOGb2H6vZEdPR4pS85uvBmaFpQOouhyWCh9N72CM9PLD2y
	 TWsyQ8DPsqkHc0OyCrygXLk1vJ66OAvJSvSiKe24pEetmJKJjPXVJGfw8cX9FEY80yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SgoEshAm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1245606A31D
	for <linux-security-module@vger.kernel.org>; Sun, 13 Dec 2026 18:46:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SgoEshAm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 941941F01562
	for <linux-security-module@vger.kernel.org>; Sun, 13 Dec 2026 18:46:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797187613;
	bh=qp7sGJ8ra+TirEJehFFDlXIqn09aH0DnAbgvhP7OVY8=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=SgoEshAmPpavK7v3alhJ7PGUr3rCEC7RWmJ6mOcQ1WzdQx3iXpQt4FiI87rblb54/
	 ASlz/ekm6dncBUjlwU/aolMPLt1sqLYYbadecRsU18c1Oso+2hL2z9M8P6J58mj4+G
	 zaBiVgylpem27DTuK05xZqvdpdpHW7tINcsElBa2FCj1Uu33A5lLiCk5327pIbVH3D
	 j+tRc1fvnzATYeIGmVWPYbCewyZK+mKCchRopxw+tYr9p06rs6afmxlK4dEPrNTGGo
	 hipWxXv+bVpTQLHKbAQdt5LuRMXpEabWOW9RhxmwSCe5GfjC9JPJuHaDOjQysLt3VM
	 SVOjJ0zqKGDyw==
Message-ID: <sashiko-outbox-267149@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] apparmor: require root ns admin to write global params
 and sysctls
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261213184004.1571290-1-fabrice.derepas@canonical.com>
References: <20261213184004.1571290-1-fabrice.derepas@canonical.com>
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
Date: Sun, 13 Dec 2026 18:46:53 +0000

> The apparmor module parameters (mode, audit, debug, lock_policy, and the
> aabool parameters hash_policy, export_binary, audit_header and
> logsyscall) and the apparmor sysctls
> (unprivileged_userns_apparmor_policy, apparmor_display_secid_mode and
> apparmor_restrict_unprivileged_unconfined) each back a global variable
> that applies to every policy namespace, including the root namespace.
> Their write handlers check aa_current_policy_admin_capable(NULL). With a
> NULL namespace, aa_policy_view_capable() uses the caller's view
> namespace (labels_view() of the current label), so the check asks
> whether the caller may administer its own namespace, not the root
> namespace that these globals also govern.
>=20
> Consider a root task (uid 0) that holds CAP_MAC_ADMIN in the initial
> user namespace and is confined by the stacked label root_p//&:X:p,
> where an administrator delegated policy namespace X and both root_p and
> [ ... ]
> can still read mode, audit, debug, logsyscall, lock_policy and the
> sysctls, and an unconfined root task can still write mode, audit, debug,
> logsyscall and the sysctls.
>=20
> Signed-off-by: Fabrice Derepas <fabrice.derepas@canonical.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213184004.1571=
290-1-fabrice.derepas@canonical.com?part=3D1
