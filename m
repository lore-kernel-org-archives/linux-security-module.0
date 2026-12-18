Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621974;
	b=0FotbDsWy/k0iaUMFAoO7c62LXBCdnfn9/cTZNEqp/IgcjNXgfw9n8IcuBdV78BuFHqH
	 k3vnBS7Ie56i1AXHJXwaUOIKLKxZuFZaLJNG3MkUc1g5Xmpwqgc3BqZc59YclOSHc23wg
	 tesy+6nQzqNIH0d3+ct6gwgzW5rVDtaCj2zp2JdDR/y9QFv4W2NE08S8u3pqXHQHO8ZbS
	 4zQ2ekaQqAZw9CA5wDjXv3O2HFSga4KAPDy6EI4VBkZ3n4rukjv7pTHZRF5uXI15TPnJk
	 8HQaej7GpCvYLC2T52jjsTp2o6cX/AmoTg0ORMUZX+e9ZS4DV574cfMJIcTAoxJIsig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621974;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PLgEhxsfdoVrlGu2FUtMpz7u0GNt3cf1C/xsooB1+VQ=;
	b=sd4xafP6xNgk4t12LDIakOsPF0KQZdt02LBGCrdXYtIOrDPooB7Wl2wcbFsm8VXfleCA
	 zATFJIoSn3X3RKDdr030Kh83ORVJEIOTUsf853nSdZMwb02TaFPtSz6RAh2EEj8RxZp0C
	 YCIFzSix8svXSOZ5F4KbKbr+Rw4Ojkq3qQ3qTIpZXMM7zWMXjCMWkvMhQ6Uudx/UaNXKA
	 W95kwfMXnXYRSKqtJMi2innFBufwN77rc0nhfisI6j73PUp7xjpSvjC+HTgY38RCVEnWC
	 BxkARBLS6EgJAGUNUBLo+1Z4UGK0Iko5p/Lsr0+oYh1zUgUbCbD+k/d1rB6qn9dX9DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNkFtMcT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF098606A33D;
	Fri, 18 Dec 2026 19:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNkFtMcT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 870F61F000D9;
	Fri, 18 Dec 2026 19:26:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621973;
	bh=PLgEhxsfdoVrlGu2FUtMpz7u0GNt3cf1C/xsooB1+VQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KNkFtMcTMAn00HroP0Pcaz1pOmlzFpcdlrL7tN55NWQ0BMRNrd/u1tW3oDsdP4keN
	 eIjEz+kNXyBP5he+9WpFQ5t52qfHI9XYWIxWmMxDEY4qHUo53/gtG0zLoF3enqDfky
	 mRySBpYbkLvotvhFwJviu279VRdyOmkKmmqPJC5r6whEvacC+l3jJFpWlWt0ZF2O9e
	 /2VTFt8Sn00Fmx4ZuuucSnsSWcSq4Afdy6OA8JT7GhI1RX+WaEAe6Ys2qt+xWDiBGK
	 xPC3KJkioIDLZ/t4+1VIFK6eY1AJhRK+Fuo5TA8WdajpiWCEFVxVDcj9sZ5hotrzKH
	 jtFFtYlKQJY1w==
Date: Fri, 18 Dec 2026 11:26:13 -0800
From: Kees Cook <kees@kernel.org>
To: Guicai Ma <maguicai@kylinos.cn>
Cc: Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org,
	Paul Moore <paul@paul-moore.com>
Subject: Re: [PATCH 0/2] selftests/yama: add ptrace_scope and PR_SET_PTRACER
 tests
Message-ID: <1797489534.f02b99e428f2d620@kernel.org>
References: <20261125125944.1768182-1-maguicai@kylinos.cn>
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
In-Reply-To: <20261125125944.1768182-1-maguicai@kylinos.cn>

On Wed, Nov 25, 2026 at 07:59:42AM -0500, Guicai Ma wrote:
> Yama has no selftest coverage.

Oh nice, thank you! And thanks for testing both of the fixes. These pass
here on v7.4-rc7, with and without JunYoung's fix[1], so I'm going to take
them along with it.

One more case that would be nice to have: with that fix, a tracer keeps
its exception if it calls execve() from a thread that isn't its leader.

-Kees

[1] https://lore.kernel.org/all/20261119025918.86247-1-ljyoung04@gmail.com/

-- 
Kees Cook
