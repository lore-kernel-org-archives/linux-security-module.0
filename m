Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865870;
	b=4At0kwrKg99La4XxPc2YPYg3afOmTRuXAqTxslf3TVw/b3JIFIZJGMJMMAfQZdVDycB9
	 63S3a7AgRG8ppWhIhUW51qTmt3hg13xlG1c5bPN1LxFEz1VL3w57bIcSzxGDbv6sHeZH0
	 5kYfLvOmyy4om4zRADbmbiufO+/WOzZGmUL1Z4yzDTPDk1H7r20pU07wB80gttXb9Darw
	 jeCAJv2HWDHgQHdjHx2htTwbwfOa6WUqm62E8Lp5qkXJGmijy2i6+/yzZn7Y2I08+dcc3
	 kUa4CHYQNoh1dq4qzPicJVjGBwbbz+K03w60/aU71wWm4of2dHTKpVU/zIUos+F1K5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865870;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H5acjcHMNDZFgTiJNCpImvoj7V6+ughIkiPYAN+9omU=;
	b=BU3JuLS0B/F4dWx4qmHfTjlGBvbyHgo+vY2p7DxTspOO/0bu1SC+op9woNl/HcvLIm/l
	 d73H7tEM7KryOAOf+xKakmGK0E3ocucmEjg3L0nEjYpjKgI2DoUbkHTz9L/QZ5y914Wyw
	 1eP2HN1e9AsaPXw+sGkCqNVKug35UMl595k7WYwr8rxcXLkULc7+cxyzoiTO+tlctu0Ev
	 RmoJJSroyr/RGaBD+cZxMPK0UkltH2lCoGiNdyVSbyVcrJ5KmowHyUd45Pm4HiTv7f4f/
	 Go5yd/aLG2HBh35Sj8P/gOeaVYwsM0r85NF6O+/7COaRmaejuiJeRDwg+jIpG4pva9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTjJRiuT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2354B606A31A
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 15:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTjJRiuT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5FC71F000D9
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 15:11:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797865869;
	bh=H5acjcHMNDZFgTiJNCpImvoj7V6+ughIkiPYAN+9omU=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=JTjJRiuTuwc7mokebo4SrAG1LiIdWq/K5dMwGPBsdEtA9ez1YhwmpgeSi2faJ1wUF
	 Cna0+3mxBTO19qvYmufd7q6Gx53fcAfuJ1ZKVnEwOsRaCGxtD45PFZXlaaRRPzUE16
	 458xbLA7rr3dHn384iRIxpRDHrD7nUcFg/cZX+Mx3Gk8/vzl4jlOnOtPUk6xLEf/0D
	 VAyNGXe0c0lymxpr5ULUtV+8kg7amm67cE+sPZznA0LVlSyfbXAg+OCtskK9HYLxp/
	 ju6Net+HJ7tVkJfCdyiRRuHFervPtg/P6/t4O3YTeQTbzCpD/q4znSqLwbon3+GfG1
	 DsYC/4L3M9elg==
Message-ID: <sashiko-outbox-281868@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 00/19] Landlock: mutable domains
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261221145202.843816-1-m@maowtm.org>
References: <20261221145202.843816-1-m@maowtm.org>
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
Date: Mon, 21 Dec 2026 15:11:09 +0000

Sashiko has finished reviewing this 19-patch series:

- Patches 3, 6, 7, 17, and 19: no issues found.
- Patch 1 ("landlock: Define structure and config option for sup..."): 1
  potential issue (1 Medium)
- Patch 2 ("landlock: Split inherit_tree into copy_rules and cop..."): 1
  potential issue (1 Low)
- Patch 4 ("landlock: Implement uAPI for creating and committing..."): 2
  potential issues (2 Low)
- Patch 5 ("landlock: Tie shared supervisor state with domains"): 4
  potential issues (2 Medium, 2 Low)
- Patch 8 ("landlock: Check supervisor ruleset for non-refer FS..."): 3
  potential issues (1 High, 2 Medium)
- Patch 9 ("landlock: Check supervisor ruleset for FS refer access"): 3
  potential issues (1 High, 2 Medium)
- Patch 10 ("landlock: Check supervisor ruleset for network access"): 1
  potential issue (1 Medium)
- Patch 11 ("landlock: Check supervisor ruleset for cap and ns pe..."):
  2 potential issues (1 Medium, 1 Low)
- Patch 12 ("landlock: Implement LANDLOCK_ADD_RULE_INTERSECT"): 4
  potential issues (2 Medium, 2 Low)
- Patch 13 ("landlock: Add tracing for the intersect flag"): 1 potential
  issue (1 Low)
- Patch 14 ("samples/landlock: Update sandboxer and add superviso..."):
  6 potential issues (1 Medium, 5 Low)
- Patch 15 ("selftests/landlock: Add tests for basic operation of..."):
  1 potential issue (1 Low)
- Patch 16 ("selftests/landlock: Add supervisor tests for FS rules"): 3
  potential issues (3 Low)
- Patch 18 ("selftests/landlock: Add supervisor tests for permiss..."):
  1 potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1, 2, 4,
5, 8-16, and 18.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221145202.8438=
16-1-m@maowtm.org
