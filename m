Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795912092;
	b=kdvRwI5vKMGs3kGDeT30U3yErTR5zUP30I2a8IoziiahNf8fOgix8E9jfDxLjgS0PzKt
	 9fWh4iO4qwGo3AcE0JcAt0wKuDgZhgagvneMAqtMMF8o96vAIIVuwufDkBtiEnc0DdEAb
	 GzSMgcACLZCTlfe2/HaYV67l5eYW4iwmbckhNaGgGRJjCWiuHO9FybVwZN659CnJkFCef
	 3u0JygYc14KveX+3AFSLJ2SBymnR6FDwIvVyX96rgiN143jfWudt6P1wME3ZVWxmsMsUX
	 MQnf6RFUQsFHKddP8EIOLWn6FfN34nYL7jmm482cqxDFT0YU9mIycR+Jc8T9QoMlB/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795912092;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=BaGnG0QmPDOwuPSEDL7Kery6fZQiZUPQZptDwYtTbus=;
	b=HmQTXZ65G1QqqtL/fC1JQ4xdrk0PGD8f2N3cPvA6tUeZ3AvmCOxcG2m0ToThZIiMpWW5
	 bSnja9OFJxScwvRO2lIRcwtI584Yp0ExpoQJRY8zJAb/zDehFHAfznsrER3SpsdkpHnc5
	 AdMsmxXH6LbxlOmRN8+AR/dh5BY0/jAUhdV52mJEVfq0s2/wQDaVFOrXbKzYqt56+JhZR
	 5QIyfetYli64J2aC22KS0tQm8op1TvPsUXTWv+gyrUTAlds7bZ3lDv0pC+ry9ABlCqJWD
	 X2ohuay4RLnDBsstu7WqMXbIrYXP9G8ETL0on+2kxom9EFqhPMMGkcrwME5pHGy9AxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LGE6ir/P";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E8F9606A326
	for <linux-security-module@vger.kernel.org>; Sun, 29 Nov 2026 00:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGE6ir/P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D64E01F00898
	for <linux-security-module@vger.kernel.org>; Sun, 29 Nov 2026 00:28:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795912091;
	bh=BaGnG0QmPDOwuPSEDL7Kery6fZQiZUPQZptDwYtTbus=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=LGE6ir/PUmboT/9V0LWUNh0cAbl5QxJeRg782Q6DKrfGhVPgWSEV8fJUk/SzeAa9f
	 TGTAAqmZTHSYkpX3ZsOsI5BWtZBi3zTysPcFILCEOMzurXmXnUaP9p1fGzxpVqE+Tm
	 Lfc7Kt7hNZsSXqEsPYH8jbHOzltWE5lKUip8WsAo8JpWYtatz4Fd5YGal68o33PvC5
	 MtL+GEu7bcg9FxddmLGHU0N5wI4Z9ZcH9/OjZbAEI/rhhr9C/TKoqaHNTzLnb4UE9U
	 u59bBJ6E+H/nykhESRj28+Wd6krooERE187ed+wXTAKyxo6mQeT5BcmolhFj6ri01I
	 ZAziOynLgcJRA==
Message-ID: <sashiko-outbox-239194@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v8 00/29] userland: Userland containers
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261128235808.2369970-1-jarkko@kernel.org>
References: <20261128235808.2369970-1-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 00:28:11 +0000
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 29-patch series:

- Patches 1-7 and 10-28: no issues found.
- Patch 8 ("mount: Support MOVE_MOUNT_CLONE with MOVE_MOUNT_T_MNTNS"): 1
  potential issue (1 High)
- Patch 9 ("apparmor: Mediate MOVE_MOUNT_CLONE as recursive bind"): 1
  potential issue (1 High)
- Patch 29: skipped (not reviewed).

Detailed reviews have been sent as separate replies to patches 8 and 9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128235808.2369=
970-1-jarkko@kernel.org
