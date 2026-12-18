Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621725;
	b=Yvd92FMRR+OGLlSeiY0J6yJUNZMb+ssXhzbGa1AiIHHSEbvdTN7+6BSWoq5ouGO4Zp+O
	 Vtn1c9gS24ma50dfpDJMvSLlMIpi1R0qwoc85tdYoCneKC8np3D2M2GP1CEoKyxJDu/Eh
	 jUgzyFWd3+Y24pUIpMEGebUqM/c3wxds5rAK4GG8fiGireIhK2EZPEqZyIzYDfX2NkCmr
	 MlP/IVjr6I7+HVVjgAncxL5IowCVWZjrJ6MN7bbpOrvSnEedycruNGBp9D+YlU9nFKJPj
	 pkkC888OQsByE/EUb950njDRDI673ZVVuRQtwha7dvJiDzmEszAEzFWBvZHLIIQDmLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621725;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dHF5NPFMxeW5b1+E5f3wW8DrbQljcLrChzRUbiGe6Uk=;
	b=l8MHRwMSqrIyr++rSyTOghZYV1cccq+J9BjJM7lIGTC1LEIiOptJ1W+WV/NuTFeigIxG
	 K/ThunO8MJLluV32nO5T7LEBtAR+HfTFFql7PSRronlwuk+EPZXgUtRojlCbRQRt6kx+h
	 i/r+q4640UpKG2dhHWfCXtykYnIdosli8dGD6PNf/+uuLxqQBUoB7cPBvlTyNUSCqws+U
	 ye7n8zLaHWcvdZxam0Er63baT/ky/MuAC+Mj7wC2L9C3pbs2XnPWCzoYzrh18ExforJAM
	 az9mFy0FXKzuNtB3Q8qMNngcuHe1nWlaveLjnDZ3qUAKtTG9NfurgmrZJbURiPvWnEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mw98fHgY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C52D606D067;
	Fri, 18 Dec 2026 19:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mw98fHgY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39AE11F000D9;
	Fri, 18 Dec 2026 19:22:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621725;
	bh=dHF5NPFMxeW5b1+E5f3wW8DrbQljcLrChzRUbiGe6Uk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mw98fHgYLYq8BfrCNWWNdtmEVRb/1ZXUnASTb/6mPkugdulcQlKuhTwVF2JauV9Kw
	 6UKW3BN4e21Bu6hcE1I/DoQtByTLbLqqASmzzCse/xcKxF/j18yGyJtyqSjwBvfmzm
	 vT+cCCBJofrCfzy0YkpXxn+Zn31JubPovaVeeCsap7ZKjNo+Bv1qWL3TyoXcfuUXKG
	 um1Gprnml7OUrW1LIJc2ufeDrdOd44nZNsnaOut7njcQ6o6XhWs2gu/FQPeoCSj7u6
	 rBytLeN5qhZy4KhRo/0/SBvVPry7lpRIycNjrwOClceUaeSdVRsGnGYNmpMy674E9A
	 P68T9z4XXDzPw==
Date: Fri, 18 Dec 2026 11:22:05 -0800
From: Kees Cook <kees@kernel.org>
To: Henry Martin <bsdhenrymartin@gmail.com>
Cc: paul@paul-moore.com, jmorris@namei.org, serge@hallyn.com,
	john.johansen@canonical.com, linux-security-module@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] yama: fix use-after-free read of a dead PR_SET_PTRACER
 tracer
Message-ID: <1797489534.86b7c5fa888e8daa@kernel.org>
References: <20261123165357.4092273-1-bsdhenrymartin@gmail.com>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261123165357.4092273-1-bsdhenrymartin@gmail.com>

On Tue, Nov 24, 2026 at 12:53:57AM +0800, Henry Martin wrote:
> Keep the tracer's struct pid alive for the lifetime of the relation and
> resolve it with pid_task() under RCU at access-check time.

Thanks for fixing this! JunYoung Lee sent a fix for the same bug a
few days earlier[1]. It works the same way, but drops the task pointer
entirely, so I'm going to take that one.

-Kees

[1] https://lore.kernel.org/all/20261119025918.86247-1-ljyoung04@gmail.com/

-- 
Kees Cook
