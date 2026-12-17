Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529734;
	b=ZNB8tP8fU+2tjhK0aXx861O9ImAOgyusWjhQmVP22N2eQFmpTDVcd7P8hU9Est41I54P
	 X6owPVDs0zO3hSFSPqxW5PZu2pPzlzNpLtjXoVkCIMEba4+6bgMpwYlMGuZPibZChzgQ1
	 gbkXnF67Y7qMYD/OX+XVcN/ae3jJQpNPKChATO9dTyUlGg2KM92sM8Ccwz5tPaOI/MpXF
	 gIKtURJ3OteMJbBK103lXs3plUMnZ/Z7l+uXOrtiGhT2lxtif20O5q1XIKHao/Rzbfl/H
	 DCIkiAt9KQ4S7uuzEHQTzvrdaXUn75tT8286OwuKEcqpBYb9LniFAio4ZAJc7LTyF6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529734;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8HTNIyQFfKciUW7Ur6g5g9321LdOCrnYf9XIwP/T7fY=;
	b=vOm2Oj5Jxd7A12UYhE8g3ar5rqEUmbrJ7zYQurOQzq3pXLeHoDdqBJlfUS10mD1FyIJh
	 +Eug7TRaqA5ROFBdYhiNFAwXuHlb8AXo7Cg4Dzfwh+OAefOBlQ/zGNOP6Jf9ruZ4wn6Om
	 8fa7jnTSB+BH/W0OfxRXtXhaqJzAMaNh1/+VDAhT9X1gIzi64p9na3lmVCtjbd4EJ14b9
	 9JslKwrE2yKx//+awU2w94ClAFb+jBvPNKgoWdck/mMmbHx2ricrhB99oc+QA2XhxYjMD
	 24LGH7KndDwmA8PRvSSlXBvKvjmPjRRBvNNo09mn1jHfCo4juQkT6QP6dplN6MI+rJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWi5FPPg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 870D5606A31D
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWi5FPPg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C4931F000D9
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:48:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529734;
	bh=8HTNIyQFfKciUW7Ur6g5g9321LdOCrnYf9XIwP/T7fY=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=oWi5FPPgbMKFRGcDJJMJX/k+AhZbaqJ1Qkg3i9qXO6Xu6fp99RwbubyBeGz53+5Gh
	 YcjZ6cxsyc05xREuIMzvKtzynzjmjOU0mTdm+nWSpekZa57/Td3faUSTWq7whKFVd3
	 3bI54WsPSV2k8IJVStURAojSDz7X0DHDgp6W2Io09R2ZL3CODJtoDW21rVG7lVaBZw
	 UpJxOZZtwql80yb78M8YlGj0GwfdXmPX3Wimutmh4TVVnBa/jLn8FZytKtsw4wF+V1
	 m0fPXwxaqvc3RA3vt6e03OcVLs2Z6PZlKrxjD/jkGh9v9LflamoOsMjCAzlCwCzMXt
	 7Ftn75o98IylA==
Message-ID: <sashiko-outbox-275817@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 07/27] selftests/landlock: Fix the ruleset_fd check
 in empty_or_same_ruleset
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261217-selftests-refactor-v3-7-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
 <20261217-selftests-refactor-v3-7-1293e8d64a05@gmail.com>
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
Date: Thu, 17 Dec 2026 17:48:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/landlock: missing Fixes trailer for
  empty_or_same_ruleset fix
--

commit 9b7ec9ea981b3ea496f4a9f8968b68f2ff8b5a63
Author: G=C3=BCnther Noack <gnoack3000@gmail.com>

> selftests/landlock: Fix the ruleset_fd check in empty_or_same_ruleset
>
> ASSERT_LE(-1, ruleset_fd) is always true, so the test does not check
> that creating a ruleset with an empty handled_access_fs fails.  Check
> for -1 instead.
>
> Signed-off-by: G=C3=BCnther Noack <gnoack3000@gmail.com>

[Severity: Low]
This fixes the ruleset_fd check in empty_or_same_ruleset.  Should this
include:

  Fixes: e1199815b47b ("selftests/landlock: Add user space tests")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-selftests-=
refactor-v3-0-1293e8d64a05@gmail.com?part=3D7
