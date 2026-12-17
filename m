Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529990;
	b=5lq9jYoZQaA1XNTUzL+7MIPMwnM+sdz8x2hvNTxDcxxjJLJ99JZoKJAfp1NNAGTHzHnn
	 ACJTo+MOzR7YWgKCqruIu3lHfSlVKjlmWEdBNXTLLtHOW6wunIYYm3lvgO1GV65mLzQa3
	 2WLQ+36sw9gy3YOKA/9tmsK4y0XAjv7nmGQToHejVFXW8eeJe4skzKXOjo+aiN7ZrgP53
	 fFQMGSg2x2lIuqTV1ToLgU7i2KjSU33T2/8sGnSt2v+y610O/VAFEfJD5WtmCVRwVOMNu
	 4GP8fQ0s+5XMYTbw7Uf7fanYSSVzYlKfuCq2Za/mKz2fvuQWHW+A/Ie8fYR34Xo//TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529990;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YdsrhC7/VQ5jGWGhr8MyXAXBQZPgyzBTRrjyYTudHGs=;
	b=tpzp7IrxgurrxkwKoAVpOKB+3APhTYI2PxhW7f0IWpIPbY7H3YcDwsYtuHOxZw2vSteU
	 wei7s/FkwL9POiQgqAsrfja+0bCfQbDqxx60+3gL3MbL52+5yBBgk6mqXu+80Mpk1j8LG
	 SxHJ28tNzV6EQqfIczCdDp8WHX/cBRHJzRyZmfMbrpMcryHKSG4NTWVtSUubNRShwW8lQ
	 ooX+Ge9wvVqisBfPptRTZ9tvwXF9g2GBIN72E7j7VuL+du4nIIR7qgbWF1i/pBiPLJDcw
	 fisITbT0iZRJt84KLN1oqBKcn37puiX3VFCKqCvLIT1I9wA5aXysIB7DjQMDK4Z/9bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KN3aOoaX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 402D5606A31D
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KN3aOoaX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D04D21F000D9
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:53:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529989;
	bh=YdsrhC7/VQ5jGWGhr8MyXAXBQZPgyzBTRrjyYTudHGs=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=KN3aOoaXmVlEugD4IlYpTq6L3tv4NeUr4g17h8lLxtxbnGw+Ft7iCkDHs5vU3hm9E
	 3MpSKpVXNf5TnaV39KuIBQ3AmnoCB06T6o2nRJ6EL5GS6WTeElufMVeTv2WUIrduWA
	 FVFB68jksMheIPda72ydwnBmQTuCiLj1ciBF/e8VF/0dWRIQO1pNvD/7eSVL7Em0xl
	 Ju3oeaZe76EQx3h5A5GSEukp5nSTOv1XKBTRQ3pAGggqfL4yrUe13XiTPhSOjuUcMI
	 8b9MBkdLzcBqgEfiL4k3bFKMmawpMSQ7wMil2ktucwoh9964d2f45cGihlqS0dvs6b
	 RPIC7cXFwR8iQ==
Message-ID: <sashiko-outbox-275832@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 08/27] selftests/landlock: Handle a missing control
 message in recv_fd()
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261217-selftests-refactor-v3-8-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
 <20261217-selftests-refactor-v3-8-1293e8d64a05@gmail.com>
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
Date: Thu, 17 Dec 2026 17:53:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/landlock: missing Fixes trailer for recv_fd() NULL
  dereference fix
--

commit bd35a4c8870c1beedb56805f4a1de5b4202813bd
Author: G=C3=BCnther Noack <gnoack3000@gmail.com>

> selftests/landlock: Handle a missing control message in recv_fd()
>
> CMSG_FIRSTHDR() returns NULL when recvmsg(2) did not receive any
> ancillary data, e.g. when the peer closed the socket without sending an
> FD.  recv_fd() dereferences the result unconditionally and crashes
> instead of returning an error.
>
> Return -EIO in that case.
>
> Signed-off-by: G=C3=BCnther Noack <gnoack3000@gmail.com>

[Severity: Low]
This fixes a NULL pointer dereference in recv_fd().  Should this include:

  Fixes: a1a202a58181 ("selftests/landlock: Test FD passing from restricted=
 to unrestricted processes")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-selftests-=
refactor-v3-0-1293e8d64a05@gmail.com?part=3D8
