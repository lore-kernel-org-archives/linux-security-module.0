Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797216025;
	b=dUajFQdmESFTWbVB2OK6lUEy6wd9ALFtVHJai7g0m/Y+yQcdeOdhMLKRKIf65b4YVE/x
	 3PLHsIOAt4aNgLc0O0ifrOs618Ta4UH0WTHist1t6+pRHQDCKP6kWCitTf/jeW5ZNlxk4
	 g/QfhFWbvk8uZmMYITvuhHCizY1uH7F7qYU3NJmjPIMHemzCZc1Nw8eBJZnFwuMvoer3H
	 5KvpF40bQfV3goZ1daDKwlHpOqoBOLfbeiKJX3LojnXw94NSmPIL9CV5K4POzHLn5xg2t
	 qrxKpKL3E4wSna3nPi6WA+mcOWB/s3w9VTTHUMADIrvmzDZefysVtHwEyMIQdH8LYUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216025;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fqPIavg3oHfcfH6oGthf4aDdiislRyPMA/i3EAEhYSM=;
	b=fMI9SKp88ysegrnfCskDwKEPItO511DVGBenRVK6expIzST0C9m1rwxNVTW8G57x2Wz8
	 G+rsr9P9LGanvddX4DvUZ5CR1Y0s+BG1pmW85oz8/j9iLLF1ZfUYcCf/q/4LG6jlyvG7/
	 kBtxo8AFcKDj4JZ3OLgwK9jEmQp6EGIcfK82qsLq/uXibor8Tbv4WqNzheo1/ALPPG6lV
	 rpdQfAsO5fCgfYqoOUsE4LNCT87dikorcnFXDynGx5Kk4NEnzvO30ojfC1fig+eDxjtgk
	 him96/eYGkTvr12LJC9VS0QlG+5bjXTQAMCI+o6xe3lE475NAnDqyaF+uJpi8viidiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a4SiVLaP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B511606A338
	for <linux-security-module@vger.kernel.org>; Mon, 14 Dec 2026 02:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a4SiVLaP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40D5F1F01563
	for <linux-security-module@vger.kernel.org>; Mon, 14 Dec 2026 02:40:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216025;
	bh=fqPIavg3oHfcfH6oGthf4aDdiislRyPMA/i3EAEhYSM=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=a4SiVLaPWBVmlTGBDvOb9vc+gkicpes8qIb49A5wAkNuqNI1nrMPpzNIlQLvB9GKY
	 HrA0TTNtaxzjXJsr1A63ymvESW2VbfBo3yxvDbdueQvExsW+PALUzsquBRtC5CRL7T
	 I4EaJiTM0QDoJYxgRercE956EdJZaAwPrxws/sy0/s3PuRjodABR3A26mv7pxf+m9g
	 mLr8l/tJDEaPbLpaw40QGHwRByG2OBw8tjEihH9mErc0cSrzjs9+P5NX4Fo+bOBfP2
	 Z9jgSAR1P8crlODECCInsEritBr6JOB5RAL/EAoNAKeXyP8umygthE6Swri+Eo9itw
	 8JRY2J5VhvZPQ==
Message-ID: <sashiko-outbox-267690@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 00/32] KEYS: trusted: Embedded TPMKey policy
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261214021420.1799762-1-jarkko@kernel.org>
References: <20261214021420.1799762-1-jarkko@kernel.org>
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
Date: Mon, 14 Dec 2026 02:40:24 +0000

Sashiko has finished reviewing this 32-patch series:

- Patches 1, 2, 5-11, 13-15, 20, 22, 23, 25-27, and 30-32: no issues
  found.
- Patch 4 ("tpm: Use a static template in tpm2_create_primary()"): 1
  potential issue (1 Low)
- Patch 12 ("tpm-buf: Make tpm_buf_read*() fallible"): 1 potential issue
  (1 Medium)
- Patch 16 ("tpm: Validate the primary before returning its handle"): 1
  potential issue (1 Low)
- Patch 17 ("tpm: Allow persistent hierarchies in tpm2_create_pri..."):
  1 potential issue (1 Medium)
- Patch 18 ("KEYS: trusted: Recognize optional TPMKey fields"): 1
  potential issue (1 Low)
- Patch 19 ("KEYS: trusted: Resolve TPMKey hierarchy parents"): 4
  potential issues (1 High, 3 Medium)
- Patch 21 ("tpm2-sessions: Add SHA-256 policy sessions"): 1 potential
  issue (1 Low)
- Patch 24 ("KEYS: trusted: Verify embedded TPMKey policies"): 1
  potential issue (1 Low)
- Patch 28 ("KEYS: trusted: Make room for larger TPMKey policies"): 3
  potential issues (1 High, 2 Medium)
- Patch 29 ("KEYS: trusted: Support TPMKey PolicyOR branches"): 1
  potential issue (1 Low)
- Patch 3: skipped (not reviewed).

Detailed reviews have been sent as separate replies to patches 4, 12,
16-19, 21, 24, 28, and 29.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214021420.1799=
762-1-jarkko@kernel.org
