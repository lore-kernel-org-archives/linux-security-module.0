Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797554246;
	b=ls5ALlJ6sQX9l3uoSsd73t4hQO3Qv9vJ5w/XGK18qdE6BG+ydO4RoVT7fQe78oJPjiX2
	 4Xa88UJ3/vErJpDGz0FXtkFsqHQ2a5QbRzPRVzugWq/4knnQ/IDwB1bq0Gl79DNSCn0A1
	 9+U+MzKo8bfGV1U9yMUyt1+b/NbzlcWjnb/5AZy13Zr1fbl5m8oVmntcEpwv8AihU2oXE
	 7g3IWRBF+Ip/i0PUZMc9d+SulKuTAA9bZzVzPKcXz2ZaEWnJr+OkQLy593Ka8listbP//
	 Wkvw06zxAsa8AuDjd/XFq6rc/lifbVde3djrcPcxuBPpBgybZCn/0p8xwSgyiZalSHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797554246;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jB04PdRwOhHmFyXoAF/Y96uIDsH653SnauCmJ4m7f2I=;
	b=ONMLMKQIJmrmIS2Mf46aRNZprBSS84Iimm0s8vm9g4U8WeF3Xcm3tBVYV9UeFCpOnvPr
	 cJUu5oAZLxJe2SEj8Q5qFABGQbMd0MffVSMSG5KICO6rrGr/JyOm5LoDZVKLM7Dem/DOj
	 dD5epNQTIuKzOTyXHSLyhe9JmfAajnPtqWQoUo2HomVUgDnt//sN2+mHVGCXiogHtqYg0
	 mphV2Z05fPw0bmpRsT1QloMdWVml1C0OUr2aKAfkYdbsaWcBFd6JfZIa3fK/bm659AoXq
	 4dlphJDKwClpv1pYNlNWfoLZXd/ZTj+3/fXC9uweUcJV4xSQRyO7Xzsu11zOz+IRaNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2415xZR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E355606A31D
	for <linux-security-module@vger.kernel.org>; Fri, 18 Dec 2026 00:37:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2415xZR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 167151F000D9
	for <linux-security-module@vger.kernel.org>; Fri, 18 Dec 2026 00:37:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797554246;
	bh=jB04PdRwOhHmFyXoAF/Y96uIDsH653SnauCmJ4m7f2I=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=R2415xZRSMUxUGv8IRAItXXdtDXTnVAEuHgUHNU95U7OxExQFysASEADgu3CdNGcq
	 Zb25jUdYb/Bi5/pszosYR7sKLkkj4NyKpf9UK0enGXK3MeS/nYObiNpGk36MxRBim5
	 zZzNpZJdEsDljUTpi69bWLGXcJv5GQUaqR6+ABWrg3lYoq1FX/bjz0ypWXjH9dD+sv
	 RnXy1eKIvUu+O2WS2/39wGEB1xbogy51WGAByKC4GaVl25QTyJAtaOhRjealWNs9P9
	 wlJ9vcEdLrbvY+YaCxOa2gcX6zrD4U+GWr+0asMqKCXBj8WBGfTfVinFeDWBMqfeE1
	 XvwkplE230m9w==
Message-ID: <sashiko-outbox-276491@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 00/38] KEYS: trusted: Embedded TPMKey policy
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261217235106.2732079-1-jarkko@kernel.org>
References: <20261217235106.2732079-1-jarkko@kernel.org>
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
Date: Fri, 18 Dec 2026 00:37:25 +0000

Sashiko has finished reviewing this 38-patch series:

- Patches 1-7, 9-12, 14-18, 20-25, 27-31, and 33-37: no issues found.
- Patch 8 ("tpm: Reuse a per-chip command buffer"): 1 potential issue (1
  Low)
- Patch 13 ("KEYS: trusted: Allow TPM2 blobauth up to the largest..."):
  1 potential issue (1 Medium)
- Patch 26 ("tpm2-sessions: Select the bus protection hierarchy a..."):
  3 potential issues (1 High, 2 Medium)
- Patch 32 ("KEYS: trusted: Size payloads for larger TPMKey policies"):
  1 potential issue (1 Low)
- Patch 38 ("selftests: trusted-keys: Exercise TPMKey policies an..."):
  10 potential issues (10 Low)
- Patch 19: skipped (not reviewed).

Detailed reviews have been sent as separate replies to patches 8, 13,
26, 32, and 38.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217235106.2732=
079-1-jarkko@kernel.org
