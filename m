Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037825;
	b=slTKWVrRQzsx3mO/jBzpFDpvi6KR8UdGBB5DllVjK8BGk99cIIFXlczAtOKCh2k2gUUn
	 QTB6tPs5k6JnvB/7SEp2q6qW4OqwicXJe5rjxLGs0da50zORZJzHXMMXOd9u1SYhStjX7
	 EMFymE/xAT6JI7iSdcSVhA55WScgzXBoP3cYF4d8hP91bgjCfTjcusRZ9AVbd9kVopTEN
	 B5BSF6+M8ZnFtQ4Yr7TxUbkt/yD/WLjIFuFTCH2kSjP6RZR8ohOAmWIfW3szYxUyfOu3W
	 0h4ADBqwF44Wfp50dxmna8wPWjwkeAy6ZvLBBJ9woEr4TVYwNKbZWl6cfXg1hZdJmeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037825;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l9fZ7Kb6zbs0l9UHdJccjB53kqXviAkHBmR2VIEvGsU=;
	b=1V7nar4VHXKbZjYVj0Rn+l1kQFFqiOxXN8ZTKzly+kUXT69GgsU0pJz5/RdSxJWNDIJX
	 H0Z6EG8+EF0wLCWTalQeQ5P0VJlDHZk7h002RuP4H2H49D36a/J3Tx5Fsx+jtwyc+jVZZ
	 u/+BVyU8FyakNVdDstK4+I3g/hvZBpLDsbcLJ9iLguEKgY7ri99Xbb4Xr1oQlwUdeKx2I
	 uOnK9rBlp/jE4uOik8vsqT5HvRe4W1ropABSTOO4T6evIylkJzXv0T0y9u6OF/qP5mg1p
	 7E7ay/MuxZzL0qa7McXJN5/qoOkV5dQz6JxbQ6ODHVNLX3EMb8gybgZyg6y9gToXo9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gxSP3wPC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE1D606A327
	for <linux-security-module@vger.kernel.org>; Sat, 12 Dec 2026 01:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gxSP3wPC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CBAC1F01562
	for <linux-security-module@vger.kernel.org>; Sat, 12 Dec 2026 01:10:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797037824;
	bh=l9fZ7Kb6zbs0l9UHdJccjB53kqXviAkHBmR2VIEvGsU=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=gxSP3wPCAAnbpDEy9SD8AVAj9LyVCZf2mUn5p0gKIhXwS6AcOAzWFnQj+Bzf2AJ9c
	 2IiMPblIm/vYCxq5/xAWaNvhNfY/Cwj7dosy+2d8yIizpwZDtQGqQO1ZHNgMcetVLv
	 2+hvo9akEqIxDXbv2u0ceL+RxPLBitpitH3R58CICw9fwQjQaW9hl7LCYAn9A+l4/B
	 /AuLK/fvhztLuqUe/1Gb0b62KMgi1RmhY9+i6Aa3jyV1qqFfSVZN9ttOQ4KfLCc+dV
	 Wa+OMr8JU2OIrxbWIFvzxjeKiwuvCiwLB8Xg+Sw4toHJ2DuDkYf2ZuEQBAeCNBnnhs
	 QOF21gYmygArg==
Message-ID: <sashiko-outbox-264858@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] landlock: Fix reparenting checks ignoring rules on
 the root directory
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261212010238.1210-1-zcgao@amazon.com>
References: <20261212010238.1210-1-zcgao@amazon.com>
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
Date: Sat, 12 Dec 2026 01:10:24 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("landlock: Fix reparenting checks ignoring rules on t..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212010238.1210=
-1-zcgao@amazon.com
