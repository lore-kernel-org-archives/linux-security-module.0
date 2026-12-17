Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533285;
	b=uH0R7uaJDujGPxpWjckUhTLk/34Q2vj8AMG/0IsWYViRwQ2ggEVXpKiNbi7Iyjgd02zx
	 VqgAW3rve4oxcdpvWbmkxnQiRdYssYBSqDY5Yzk0Tw/9O4ot73894XSMqIP15W46eepMi
	 9EfJXxnS2qAsqkB9pdmDxl3F3xj8/+5duhFNjLKGBwQubn/SHEmRpS8vp5iibhUioA8gS
	 M8CvyFdVwV73vrpgKpL/Hj/Wz3qhFTWsLymvgtw/2OfOtvsCsRQjiS1oWXADPZKsJNFtM
	 VPawTov7+e0We1+1M5amN03z1kw2WDbJgrp8WRDHiaKVIHkchIqof+t1X26vIAFf7oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533285;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=t5hoXEwYByD3okNJwKOIE1xIhfKFv1oAJWtwPcFS5P4=;
	b=Vx+knBfav4xTT1PjKcChDqwjvtdFJ/7FoKHMKWrXgfxJamvCaTBL9HswIkwFwl/IoqyW
	 ROpsTRjNw9GZekleeGpvOK/GiltkOOL6/gqwTeKvQRo3rwEmzrqvLY07Xps0CUkKWdvZE
	 OpajAoj8wNG2jwJyDFTZX0KUw2svwWrHZU1GqFZ5OtrS5uozjJHsrg0tDv7bPfVmEZy3E
	 vckmrEkRUF4ychUXTJwyqMpoH4AMdSxWFu1irQYKJHwpa/rNh6ywwJtKeI2YqvSX60lQ/
	 Y8yh62MJ+z82cxl49p3MExQnl9qi17CjIG1E+jCh+QqpKZQE7mG59H5Rel9ADQ+lFBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=loJZvbdt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF466606A6B0
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 18:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=loJZvbdt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 655D41F000D9
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 18:48:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533285;
	bh=t5hoXEwYByD3okNJwKOIE1xIhfKFv1oAJWtwPcFS5P4=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=loJZvbdtocarLi5L5r3zme7QKVIa7LO0F9wuzfOS/WwkeGfi1dGoC2W48rQSmcU72
	 2S2J7T9mgjPGF4HI3KaOpu4Fte7wqppf/yTJvZHyLythfGyEg+9lT1wkMo7N+uDXlk
	 d9kMKdNObZ8Xavkags7VVpkYND4Hr3Sgh9f6gLyNHlQs7hbH2+NFmtoyoAsmCovou0
	 hAW6XAWTGxyo/wsZ+zp/GSpCc8ezqXWLLUT1W9AvtSTZaiDHactpp4VTtonvvY6CxF
	 C/TxwdRA+S8WHDILNnH0ps6jX1QuVtaiyckRxvTWMre8Qr6W1D0hoipNHj833/CGGE
	 kN1saxEAne2cA==
Message-ID: <sashiko-outbox-275951@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 18/27] selftests/landlock: Fix regex_escape() error
 handling in matches_log_fs_extra()
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261217-selftests-refactor-v3-18-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
 <20261217-selftests-refactor-v3-18-1293e8d64a05@gmail.com>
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
Date: Thu, 17 Dec 2026 18:48:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/landlock: missing Fixes trailer for regex_escape()
  error fix
- [Low] selftests/landlock: free() before reading errno in
  matches_log_fs_extra()
--

commit c41e847636e71cb71a0842d5316f6b74c181b968
Author: G=C3=BCnther Noack <gnoack3000@gmail.com>

> selftests/landlock: Fix regex_escape() error handling in matches_log_fs_e=
xtra()
>
> Use a more conventional error handling interface in regex_escape():
> Return a ssize_t, which is either the number of bytes in the output,
> or return -1 and set errno.
>
> Before this change, the (log_match_cursor < 0) check in the call site
> was never true because log_match_cursor is a pointer.
>
> Signed-off-by: G=C3=BCnther Noack <gnoack3000@gmail.com>

[Severity: Low]
This fixes a bug introduced when matches_log_fs_extra() and
regex_escape() were added.  Should this include:

  Fixes: 316d06b01130 ("selftests/landlock: Add audit tests for filesystem")

[ ... ]

> diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/s=
elftests/landlock/fs_test.c
> index 80c8b51981ac2..e78e1483e7cb7 100644
> --- a/tools/testing/selftests/landlock/fs_test.c
> +++ b/tools/testing/selftests/landlock/fs_test.c

[ ... ]

> @@ -7522,13 +7523,14 @@ static int matches_log_fs_extra(struct __test_met=
adata *const _metadata,
>
>  	log_match_remaining -=3D chunk_len;
>  	log_match_cursor +=3D chunk_len;
> -	log_match_cursor =3D regex_escape(absolute_path, log_match_cursor,
> -					log_match_remaining);
> +	escaped_len =3D regex_escape(absolute_path, log_match_cursor,
> +				   log_match_remaining);
>  	free(absolute_path);
> -	if (log_match_cursor < 0)
> -		return (long long)log_match_cursor;
> +	if (escaped_len < 0)
> +		return -errno;

[Severity: Low]
Can free(absolute_path) clobber errno before return -errno?

Under C11 and POSIX.1-2008 (such as glibc before 2.33 or custom
allocators), free() may overwrite errno, causing matches_log_fs_extra()
to return the wrong error code instead of -ENOMEM.  Saving errno before
free(absolute_path) avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-selftests-=
refactor-v3-0-1293e8d64a05@gmail.com?part=3D18
