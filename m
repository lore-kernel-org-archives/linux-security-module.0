Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938630;
	b=NtIv2l6pI9V+iKKTm7lrucGpk4vXjnkQZH96uyH0nKFnTy9+LEPxmPwxOLIvlqgLcOxk
	 4Ml4eMKE5qK9RsU0s8J4nq6YTreoIcZymmTlLnsB48fP90cqEk1g9/T4T9NYZ0HkUSH3h
	 Wo0BaWLzljLK26Xz+8+9KwIRWozu91XNeTQB4NgDTtevUYs4KP01NbVAWncDwlaeCLn3M
	 Vs08Z/lpSH3Zw1iFAZDe81O6tet9SLIvy6/mH0nQXDk0hTvgqMg+g0HC7y5JrakNrCZKe
	 7bbvtSKrh/FVPSB6IuKy+jB7ZJ+2dVHeIs6by+VcEiXWDp+1/KSWCCY4BzMcLOm/ZTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=lMrYyVEx4yVTgTZ4gq3wdJfeoMWUJN8XkQBEMiRDFsk=;
	b=11MGdf4ouziDziVHknVv43iEjiDd4RJBKgEEeY0kbLOaXWHgKQdi8nUA1TSyc8awGRek
	 Fe1+kP7tpddPeCEN15ebEjnW2Y964GogArh6DI6koI1FxMgMqJ4ygSEgazNbgRE5VgjM4
	 4mRk4s0KNlPrHdQs4KmD0mpKZcdN5h84PZ6grDU3J9iqC1XZzDHBmz+5B7EVtUZoUC2vf
	 oLSllRM02ZdUc+mYXY69ZZFjCEgBufU+f6ttetebEUKbtVOTCjUeB4gJbwP/uvO39dVvz
	 Chp3sQYvaktAY5wGO8h7VG+QYJMV5Iq0JZMBtFygFoFmJrN3+DgwW2KzFJ2Y9YkGeJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=VN35leJy;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6DF7606A334
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 21:37:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6DF7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=VN35leJy
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-945e6d9ceeaso2249485a.0
        for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 13:37:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796938629; x=1797543429; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lMrYyVEx4yVTgTZ4gq3wdJfeoMWUJN8XkQBEMiRDFsk=;
        b=VN35leJy9IW0Z+EtptOgOpnmw8BA8G2enQvf49p0xd0CiYPwt6I+HdcJbCIJg7Rv+B
         Uy/erAUtEM3ZmtOIXbWD3CFCukr52HNkpoQkKLm6lSbfrAM2tQhWot71NpbbQkrNruxh
         3dJHIaEZGSCW7QnHhLTycgdWtLGg2XiROXp6l2XS3DATnsUv0R7AnFapR11nFMrtaCtv
         WLTFKNnpFCo7xgsfnVOs0om9TebOKJOV77XB0fFevGdMX+xzsIE8ABvbOAtcUnVTHoaW
         l+EIZITUIEnHv62EwS7+vJZDxlEXEIDM9Y/99+eaaUT/26O/KwGUICmdid8YJyyPvI6S
         ylDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938629; x=1797543429;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lMrYyVEx4yVTgTZ4gq3wdJfeoMWUJN8XkQBEMiRDFsk=;
        b=nk8FICyeE18vM3gy1JKwiOxu8uzSjYJ0VO1/7dj3ma9vO24zuofkM4Jin7SuoqTNRx
         n3wCwJ+pW4HWtxnrCtwiM4Y2DcnmpqnY6ct9RDgVFv4A47T0PA8DDbTwOBx0pVEhGdy6
         QYN8NPj1twgA1MZ4OJUAHNyhf4QbcyHA1BH8CacjE2sGOco5YAa/rA/LAf9Et7Q22v96
         c77QnlOC0te/NhMvL2Z19SFn7XE25LzoR+10XD4gcVj374NN9lrPV5jJvyks4WkuhAKw
         4JdYZ/MkYzU2XWnlzZFp7w1hoYuU5A3SKsdj+rGvkbwANUWtVUY3QhOP/uTD+0YVGdGY
         MAnQ==
X-Forwarded-Encrypted: i=1; AL+hErHfPQwo70PcIbeX7HHavtTt2z0GzZ7TfT6h8wvt2d3heEJgtJ3X0OcpApaYIHiDyFEst5HtPbJ2//1bS+J4pj77skMIvM4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6BKMbtk5bGg8V3ngdM6FQbatAo0IGFTIc6Qb/rafj7wFYNSQT
	/L3Gbn0++dJv/1zl2FnoraMl53xcI2nYt8O3ndxLgV+BsKhyB/mvLIyCHzI43PZFTA==
X-Gm-Gg: AZFdTZeLKP9/7Pstq8Cz7KXXstkIH3QmqDsTrBZUgip9fD3GSCWxKRMwa+D9jGfTscH
	8LUgTJJJLgGldmDgZSJQOxYlcFPoSYFJX6iOs6Iyx/qQ4VyBJWCZD+ysOiV1MynlJLerx5D2DZK
	SajvcEULA/FIJu55LbIB8944bMEbgJFLQT2ghvxl/3CZ+/1Y+u11kGbr3i95xP1YVFvXZhSOBSW
	oKo/MrkkJwBomed6RP1kcBtJy5prCpBq++7tPGsK2eAhw2SrFRmRZNz42l05j1LZkIgouyphiQt
	Izh0v4TXDT6YzGKwtdXuJ7I93u1Ou6zaAZGHVi3aThZbEMCNI3Yoj6nrstK+0dWpex9aPz0XiHS
	0nbKCv5OwVgOreIvQTASVY/uQGKovEAC6FPjTxwoUtseWJOKp+Clc63K5MhvZqzqZGrQgfve/tp
	jWPO7ixWB97SShUiFBKTsO/sQVGHSQiXABhv7Llh77yHtjCaPmgWgAeGixXhr29bGwbYnksbB6M
	pV7ZjUsI53zhmXFtdoYWe161wYCdEiRGtBjRgEd+tCHb+cJgRi3oV7jRaa8hatcG/Hqyj16cca2
	XGvS545XLCSOdPGf1dA3sg1tlViKug6VHcJe4DD39i0Qz2tH64YJTzgd66xyGzy6FmlJm5zsJS9
	+DLjemxJr2K3qbW4tBFp++5M9zxYn8Q==
X-Received: by 2002:a05:620a:469f:b0:949:bda2:194d with SMTP id af79cd13be357-94ae6e641b1mr56764185a.83.1796938628915;
        Thu, 10 Dec 2026 13:37:08 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c0200dsm61862585a.21.2026.12.10.13.37.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:37:08 -0800 (PST)
Date: Thu, 10 Dec 2026 16:37:07 -0500
Message-ID: <ca0cb8640baeb3c4e5be2dd50cc7a5e9@paul-moore.com>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0 
Content-Type: text/plain; charset=UTF-8 
Content-Transfer-Encoding: 8bit 
X-Mailer: pstg-pwork:20261209_2027/pstg-lib:20261209_1724/pstg-pwork:20261209_2027
From: Paul Moore <paul@paul-moore.com>
To: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>, =?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>
Cc: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>, Ada Smith <adasmithgt@gmail.com>, Hungyu Lin <dennylin0707@gmail.com>, James Morris <jmorris@namei.org>, Josef Bacik <josef@toxicpanda.com>, Serge Hallyn <serge@hallyn.com>, Serge Hallyn <sergeh@kernel.org>, kernel-team@cloudflare.com, linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org
Subject: Re: [PATCH v3 2/6] landlock: Mediate CAP_SYS_RAWIO for mappings below  mmap_min_addr
References: <20261118145217.2551053-3-mic@digikod.net>
In-Reply-To: <20261118145217.2551053-3-mic@digikod.net>

On Nov 18, 2026 =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net> wrote:
> 
> commoncap's mmap_addr hook checks CAP_SYS_RAWIO for mappings below
> vm.mmap_min_addr with cap_capable(), which skips the capable hook, so a
> domain denying CAP_SYS_RAWIO cannot prevent these mappings.  Mapping the
> lowest pages helps to exploit kernel NULL pointer dereferences.
> 
> Add a Landlock mmap_addr hook that checks CAP_SYS_RAWIO against the
> domain under the same condition, as SELinux checks its own mmap_zero
> permission in this hook.  commoncap runs first, so the hook only sees
> mappings that commoncap allowed.  This also covers the x86 vm86(2) and
> vm86old(2) system calls.  Calling capable() from cap_mmap_addr() would
> instead expose this check to the capable hook of all LSMs.
> 
> Cc: Günther Noack <gnoack@google.com>
> Cc: Paul Moore <paul@paul-moore.com>
> Cc: Serge Hallyn <serge@hallyn.com>
> Acked-by: Serge Hallyn (AMD) <sergeh@kernel.org>
> Reviewed-by: Günther Noack <gnoack@google.com>
> Fixes: 97c8386f1d74 ("landlock: Enforce capability restrictions")
> Signed-off-by: Mickaël Salaün <mic@digikod.net>
> ---
> Changes since v2:
> https://patch.msgid.link/20261117101157.2520463-3-mic@digikod.net
> - Shorten the commit message (suggested by Günther Noack).
> - Add Günther Noack's Reviewed-by.
> 
> Changes since v1:
> https://patch.msgid.link/20261110202436.2408244-3-mic@digikod.net
> - Add Serge Hallyn's Acked-by.
> ---
>  security/landlock/cap.c | 22 ++++++++++++++++++++++
>  1 file changed, 22 insertions(+)

Reviewed-by: Paul Moore <paul@paul-moore.com>

--
paul-moore.com
