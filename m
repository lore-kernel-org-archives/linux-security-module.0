Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735661;
	b=xda8WomKsJV9ElltAPMIymim0sF4yWw6CMMlWll6+2MwdArfG8j68wa10LuZ/4IBHRc7
	 PLiSBYxYTqmOKVcvA2D9VxtNPLzbM34TP+h+lXmBlxRud6DqtPUmnHLbLtt07TbraktQY
	 /4z3SVFe1y9d15plcVKFoN9altBgfH44cptWJZt1LQ09hZ+xxZ2nD1ts8B5EDBJvw/dPW
	 3OttcNtXa8KIuKqRzckNM5DZiRC5oeho+qZCYVOzIDGQ73d0nl1HH15zbBGvWQzp1H4TC
	 QzXBEdw2OtMr2DEZGBna5mizVEwpqJIcRxzshaxCev4EzDDl0NnrauNuw7J4k1SmoeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735661;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DPV67Ch63gzEikNSNFIUAl9eVCre6LwaGlYL+Y9kgUo=;
	b=s/n1L+P8XhVVRvbGIwBUKtwevpymu85YeSyNA/GtuU7t9suO97g+JbtHw6u0xGM5OqMA
	 trpoJhM71+4Gde8sBWVetNq/C6KDJ6wgJfFsmxNcuYbiUrLqL56hN2MNKsc/YNDI5E9r+
	 aqtGomDpDxols4uDpvwPdZGJLZfmfAA6SqYDMjaGsWqG3dXhycAJrUOxUn3ibIGrh2HiV
	 u0epyXDl/RlU90s6qJ8pLtXASePEY6q0c5r7mZiYxwCO7E7A2g7AbRcRWlLKrNSjoyH68
	 n6s/j/HdhJZ9c5OoyB66qw4S/2Y2NCUTPkyTqWOel+jRv4QO3GLXAkb2qNUqmijsHIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L30GQ9fT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6778F606A31A
	for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 03:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L30GQ9fT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3627E1F000D9
	for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 03:01:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797735661;
	bh=DPV67Ch63gzEikNSNFIUAl9eVCre6LwaGlYL+Y9kgUo=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=L30GQ9fTI5f+1/3dFDVTu7wk22qnEwWz1mKYyzCJVPII9uZ+rnS5UyucNFS/rNIJm
	 y8PgnZjE23Ama0bybOldzgj6eK9VaCGW+Xc4A1k4JwbY71zhU5X+K7/JzK3wZO1xO+
	 CzHcY/gFyKqTXkKBfBJ8hpFJP8RkDf/5rhQBaBru+xfyx1fLar6py0vGX/ASiGNGFK
	 hrdWLSGA23F7B/zZMPaH9VjCgVVe/IE9xijOeSABf8pIXBPRq4KsVGuvrGrWiZ/TIL
	 5VK8vLIXrAqsT0h0ECjrPCGlHbRRZYdnt3Ljxjn0wzQvStpvFSqQ6yi96Mip8nFflw
	 VqL7ZB7oynJGw==
Message-ID: <sashiko-outbox-280065@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 00/25] tpm: Refurbish tpm_transmit_cmd()
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261220023749.2382873-1-jarkko@kernel.org>
References: <20261220023749.2382873-1-jarkko@kernel.org>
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
Date: Sun, 20 Dec 2026 03:01:00 +0000

Sashiko has finished reviewing this 25-patch series:

- Patches 1-13, 15, and 17-24: no issues found.
- Patch 14 ("tpm2-sessions: Resolve handle names before building..."): 1
  potential issue (1 Low)
- Patch 16 ("tpm2-sessions: Drop TPM2_NAME_SIZE"): 1 potential issue (1
  Low)
- Patch 25: skipped (not reviewed).

Detailed reviews have been sent as separate replies to patches 14 and
16.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220023749.2382=
873-1-jarkko@kernel.org
