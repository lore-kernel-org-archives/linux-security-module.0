Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865076;
	b=j7B1rt+1UHm3wFfA/yNeQ7H6aVgO4ryS/C+278hEvH9Wjm5m30P/sYcFGq7UdRxdVX2z
	 QP+i9qnaZsohOVE1WRBQ5DSdldbG4WB1vng64YTqCG6e3oWK9v4P5sYHJt413qZsbUoK8
	 jijPyt6XeFbK19oNUBbq1VqovayKg3yom7Bvo6ALXQrVGMG3nmDeKQEQ2mGhPoZagauzA
	 DusnoeAAuE2H3QX2+IRPa0PInKgExCxJwxrCfjk3epwU7ktCS/UfI72C4grXDyi7PPE7N
	 lbvkz6lVGYYLp7jFSMcsQN+zHqWYOP/qJAJr3yyqreuoj5vrtv47L7fRslHX8/68zIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865076;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HtnKfId1q9fd6D6/MLSDKgUd+wnQFWuNfIK1W440NYw=;
	b=us3NflX57lNFsxBkkZE8zfKvF/7vbTKgPdVeVP7yVJX5wCM8guFFUcLHt3bFvyZ74PMv
	 mpGVW8EcD2aau+8zn04urioZZqSrUzew94omfn/shGj75zH296wWU0ZyeeRdClzGESlV/
	 lA8GLtQn7kYKTVFIc0lV3EU3Irtcyj+tFEFohfNwspsHZkKuzivuL80ctDHAyY4smFIDK
	 l4YyRFGfTyWjFLqeNfv0jqTkJCn7F/g5AMf8uUwfTYMBSZf4BxtSRzcDJIlyp86C4vwe5
	 KQVTeX4F3qnwhAxAueOEXdnBD3mvSJlYhTj2Cnqw+zqTxC0FS38pjR8VYC8k2B9z0YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i1sKmvLk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA288606A31A
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 14:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i1sKmvLk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A822F1F000D9
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 14:57:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797865076;
	bh=HtnKfId1q9fd6D6/MLSDKgUd+wnQFWuNfIK1W440NYw=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=i1sKmvLk3jpo/U8aZcnMskbgUU7QRMlDsP0L0oNkjBRd1IL3I1ZsdRrITQ5lWHSFK
	 bap9Trhxv889vFXQpTaNiQ7oxaKZ966wJa6nPHQsxY1GCl0vtvUbUW4DUQPt2u6cjO
	 uvBAtfT+4OoXCELdPKyWRBHxKW0T3+Iq9/PdV+jJrCCx1OlYTGy7UN0PHyywx9LmX+
	 Wk19yKOnfvwlRqvsQ2SBUlzqOLNJOtxVoFlnt2dAVrqCVT9vb/dH2niobj1Zcza5kT
	 A6N4YFHLzatLpIRZ/iM8POT8cjNWp+9HaQlWbeibz6cb0JbXPjPzfQcSscDnx36Iyf
	 g5NKwuA7WdD9w==
Message-ID: <sashiko-outbox-281846@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 02/19] landlock: Split inherit_tree into
 copy_rules and copy_ruleset
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261221145202.843816-3-m@maowtm.org>
References: <20261221145202.843816-1-m@maowtm.org>
 <20261221145202.843816-3-m@maowtm.org>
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
Date: Mon, 21 Dec 2026 14:57:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] landlock: commit subject misnames copy_tree() and
  landlock_copy_rules()
--

commit 09c803946b9487371dc749a9fab4f18ec8123345
Author: Tingmao Wang <m@maowtm.org>

landlock: Split inherit_tree into copy_rules and copy_ruleset

This commit moves rule-tree copying out of security/landlock/domain.c by
replacing inherit_tree() with copy_tree() and landlock_copy_rules() in
security/landlock/ruleset.c.

> landlock: Split inherit_tree into copy_rules and copy_ruleset

[Severity: Low]
Should the subject refer to copy_tree() and landlock_copy_rules()
instead?

The patch introduces copy_tree() and landlock_copy_rules() in
security/landlock/ruleset.c; neither copy_rules() nor copy_ruleset() is
added, and copy_ruleset() contradicts the commit body stating that the
helper copies a struct landlock_rules outside of a ruleset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221145202.8438=
16-1-m@maowtm.org?part=3D2
