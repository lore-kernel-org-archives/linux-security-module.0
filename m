Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122624;
	b=wp/sh7bKfbA0LiIPzzr3/wAp4lGbLQP+PhCHkncaCk0TY8NQzVIleoUjQ9zczDJ2vPGu
	 r0adcacs+M7fD5Dqcw8VbDjok8MB0FSNr4xZ4HeYCNHbiIe73HaErOZlb86HRp7/v0k/7
	 x3rscld90DggmHQwVtN42XIwSfDlA6wPvzfvVaXGNqyzuJOXBp8jGaj9sglwH2H43Yu91
	 C0t4cWU9hwZ6uRO4RuT+x1jmC2fJwALjIiPjO5S1vVVkzSD/6IpVfpfrBDA/wweUGYVDP
	 2Mbm6PNP3HDAZR6Q20NZEWvRnrJZkSgRnEfiXwxYKLHhceEAio2DityH4PAAj6wBhsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122624;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4TOPvCpeulB+hc0xwrYuDuBLaPDmkneuSPJ2kGYx4Y4=;
	b=0rKHTCWit9q8abG4jUlc0+ODE+ODiN3r+ldElZEV0knh0MgnTOMSFs+CVQOB/xQRRO50
	 fEVa2YYWpWbTPTs83rXnkEAFg2VqdmKB5AP+ohmzczzsQRgtGBi+EqMhmEif8Af67woFg
	 xdTPZZlzBV9iAaCSoDNj/inyzBvK9N3yAouMui8Z7GsTP/1mBlu1nOiUQG7WoPGf5S2kv
	 39GXQRxCF9EEyx02tEkzmO2YgUSJC/YaD+LicqjPVPRrariZJaAhZoCIlgh8KALw9wVPC
	 2eVcG39gEqd4adO8315Ks5bcDMJClmLte0uWeVin6uYUpcH+1Y/JwNbZfGUBdzQAYUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HswszmNU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D35606A329
	for <linux-security-module@vger.kernel.org>; Sun, 13 Dec 2026 00:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HswszmNU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38B181F00936
	for <linux-security-module@vger.kernel.org>; Sun, 13 Dec 2026 00:43:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797122624;
	bh=4TOPvCpeulB+hc0xwrYuDuBLaPDmkneuSPJ2kGYx4Y4=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=HswszmNU4eAnr9BHMB/q5alifxTyxxIlKuwmdcsFH2wRP7jucgekxtuuPfCpp89ab
	 NYJH7qUI3VYqYihbqCqytudT85kMSGnPJsnkzosqHdlNaR8Z3sggplASGFr6CagCNG
	 Z62VqWI3S86ZHI/9CSj2MffR1XUeH4tIH8QrhzF3gRTnygYX1yTmyAH7pkhvNGILiL
	 bdyfuDka+Hs+mE09+YZkMU95/3zgq5WzjZE/YKJbnDjiaoU6ssJmuGIK/V4sH6pw3X
	 n5Jg+kSDNwi/1yPaEWuOcOEyFF58OUQONOR2yHFAr/yY5GlbZzDLZBx15jmHGzr2C6
	 KeRWCm/DFESCg==
Message-ID: <sashiko-outbox-266144@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] tpm: Opt-in HMAC sessions with tpm.integrity
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261213002951.116290-1-jarkko@kernel.org>
References: <20261213002951.116290-1-jarkko@kernel.org>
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
Date: Sun, 13 Dec 2026 00:43:43 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("tpm: Replace CONFIG_TCG_TPM2_HMAC with tpm.integrity"): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213002951.1162=
90-1-jarkko@kernel.org
