Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621560;
	b=S6L7Tg8ph86cDFswt9L34Ot+ZIK0T35zFz+zp8tWucPZ+o8U6pqXujH8gUfO8i0g+NEh
	 N1vvNyPZ/vThGfxriMXeJdNqlK/w5Bzo0BvfYgBEbDPMpjTIyRiQpOQHXSFmxzBYBXomy
	 u9mx0hlU7NV7te66eufqXHAMX9o1kKPgGvn80va43aeFkEqXN7qDtJUvTjxNKfVryZTvN
	 N3Unq9DHq4hS2EjHW+yVfy+++AqRSuKZxKOxO6mCzyhMMAu9gxaiysPkGx6DwC9Cx7OEx
	 6dHaa8fkmiBdhTDXH3/RVe8MMWi6MZG3PshL+JXccIrp0rnaAwKPvEfsq6yDZ410ncw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621560;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DQ683NvPRTMwTC/mdfKBlKRfMtMP9bHQ7I4I5sTvz5E=;
	b=ZvcEifThclNdoFWZTBde1Ox7PoQbZ+np4ZzbZv77xmYL2DX6RauRWAJ1PCRV7b3FvAnz
	 XQ3zLbyP8Um+u1Ranfzi2NN8NS2J9HUGO/ZDSAGcry8q7Rk2Lnp8XVo38hW7dLs5901Gw
	 1LEliyBLHYDrZg0gICReegtFtuzSUz0ziHvXLGhWRxfw5tZVGo5fSU9wtiPrHG+9DSFHv
	 OHQTQYJSwXI5M7J7P+s0lAIvU2O5F42E8DWdelLK7TSSNuvw65thoalejvsMujhWeFWAt
	 kW+NfqDs2psv2vbq4SuXvxCpUUerFtOI8+E3EOlhuTCAqlEaTDQ8Ci+TYPwwWOeAkSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIDTVSNh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8760606A68B;
	Fri, 18 Dec 2026 19:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIDTVSNh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38CB61F00ACA;
	Fri, 18 Dec 2026 19:19:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621560;
	bh=DQ683NvPRTMwTC/mdfKBlKRfMtMP9bHQ7I4I5sTvz5E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SIDTVSNh+4RuQhl8+hepwtLTJSmFUI+HSGZwYzAgCz/6DYvRdVQAOsUr6Zya8MRhH
	 zLnxOlb1VhvFf8f25c+3nFlJpyLmeGKAUxqThTs4YcR6GugucpR+f6HTNZdnJpEOeY
	 /o/R4atnib7WfLq2SDN0WfeXoYqvgB00rWv9stvuqSw2hk+803F6QINSYNB/wY9sQY
	 GdbDvm69gUNBd8HG6jcCPltiqWljPPFG7zVpL2NDiemqVWa3Ls2OCsYiUFXgpkqJhv
	 5YQ6Co3x3LYpBYOvN8AT2lgBqNkDI4uthwlV22FJ6uXpQCU/XVJSV3tvl2aVWZqC1b
	 Mw2rSNQOe+ddQ==
Date: Fri, 18 Dec 2026 11:19:19 -0800
From: Kees Cook <kees@kernel.org>
To: JunYoung Lee <ljyoung04@gmail.com>
Cc: Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E . Hallyn" <serge@hallyn.com>,
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] yama: hold the PR_SET_PTRACER tracer by its struct pid
Message-ID: <1797489534.cf46cfea7740be70@kernel.org>
References: <20261119025918.86247-1-ljyoung04@gmail.com>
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
In-Reply-To: <20261119025918.86247-1-ljyoung04@gmail.com>

On Thu, Nov 19, 2026 at 11:59:18AM +0900, JunYoung Lee wrote:
> Keep a reference on the tracer's struct pid instead, and resolve it
> with pid_task() inside the reader's RCU section.

Sorry for the slow reply, and thanks for fixing this! I like that the
task pointer is gone entirely, so nothing can use it by mistake again.

It tests well here, under x86_64 QEMU with KASAN and lockdep: with the
window in ptracer_exception_found() widened by 2 ms, v7.4-rc7 reads the
freed tracer within seconds, and with this patch nothing is reported in
150 seconds.

It does change one thing: if a tracer calls execve() from a thread that
isn't its leader, it keeps its exception now, because the pid moves to
that thread. Without this patch, the exception goes away with the old
leader. I think that's the better behavior, since it's what happens when
the leader calls execve(). I'll add a note on it to the commit log when I
apply this.

Thanks!

-Kees

-- 
Kees Cook
