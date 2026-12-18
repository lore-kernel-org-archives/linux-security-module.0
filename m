Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583059;
	b=TyUpezR+HfGIcKjoJnkUPflSk+kvpDWxvyIQuTUKxAC1U+I6i5nuvFHPcUEwUxUzegMr
	 Ly74/WmR7dgc+/8fMfbx8UQ0ha/Hmvq6B8LaNa4hD75H/FH4oa5RHtaO2Yj8q44LFPeSr
	 9Gy3IAsvZF1EdusRO+DUtSCGxbgj0EhXcdXgipiEuSNEqBC9kkMj83EfmTFARgEos64Rr
	 Gcfqm/DjzXDUJTzdmxK6sJKZUydBNDuaI+/RiHWZ0PvvpdtRMVVeYsg83kR93+PMk+0vP
	 JzhhYXmT7YihTZLR7DibMLC/L6mtnAvG6L/hpgTPuPleof28dscBlUHOk1DXtzzjnDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=GKA4a680JmhBglhQBIvLawaJM9SUpY8TzmY28915FJA=;
	b=o7eLWQ0jA4gFec2pJbGtxM4GZoJLmF2oFWgbi4sJO1WkR2OPwISqkfJ+F1K1T1UzNowU
	 58yfvYbt8NL01+KKsNHplDzem+jePNBWpGAmuvW3reH1Nb6vO31bHEGATRB7bTS8XCcu8
	 RtzO9Nwwi0LgeE6VJm8vM+cYav2iDL+DnHdNR9t8W0Ij4HaNHmSlUzxdZJYH5ff53DRuz
	 gQpCi9zJGy6dU16QmSujYlzKPhzD3nDZID0Z8ULaIqOOYnmZZEWPZmvFQDBzGZwEqGLWl
	 z9Cd7spanU958Zh1OJ647bWAW/YKlK8KwNNjHvYS+zk6RQGQgT7hLtWFRrKAdhfUaIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+CpYRvl;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C9F606A32E
	for <linux-security-module@vger.kernel.org>; Fri, 18 Dec 2026 08:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9C9F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+CpYRvl
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so2603205e9.1
        for <linux-security-module@vger.kernel.org>; Fri, 18 Dec 2026 00:37:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797583057; x=1798187857; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GKA4a680JmhBglhQBIvLawaJM9SUpY8TzmY28915FJA=;
        b=s+CpYRvlk6ld09N2xCoDeU5yFNSR3yvuXzinGLq68UjZ+2EgEu5rcDXPms9nzoH2p4
         lXmo/pXTfChnY+gEJgiy9n/NBh2pbXMZcG/USo6dXC6Tp/BRzr8zBD7JNtJ5yiUZ8tWO
         mvR5H7rKQ8RRG2EYAkqYi7J73k8oS3MzqVWh7IPevK2WCz9Rvfocxd6y/lf14ILI3hgF
         yv6odR4OtswhQJPhd5IfA00HqWqTNLz3Qg5z022jpdY/MNOecggTSESwUsqx2jcY6LPW
         bDEr43V2IJ8YRCOS0ctjOqpPpb0xI2SWasEnBNsKdX+Y6f20SefvjGseAXSx6T8BUX6W
         1gVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583057; x=1798187857;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GKA4a680JmhBglhQBIvLawaJM9SUpY8TzmY28915FJA=;
        b=DVdapdFSGFvYxi9TrglUBmv3moae0K+tCuy8z2cjrzaOyCi9BVsRseu/BoEdVyIqFM
         Yy0UfjB6RPUwgZgwsReTQIFZzFLVfatXDxplQjyj9U5fPEPbqPXkQhhW2a6nFzDj/Q0x
         n18TeQJSLI7bc3s3MyF0mF1McMbt9iAIvVeske94eOe0k8maDwDR0YWwejBCgy5WTkQt
         xi8wEeSw572JDKi8bQloCWxx4eRKbCRNNET/1UuwjeTbUktrJ8KIKZAzSgY+uSXrzuXw
         pI6wwPlD7MrEk7o9MmCC/VeApfYtEad0PaeO25ozCKnvzTlQFg4GHD/5CslVjFf2VtDh
         amtQ==
X-Gm-Message-State: AB4q+uE4f3Gyw2LMCU4XH5PmxjgEa62hsV1DnQmkWbd8g6XOKv1w0Q/0
	oleNwDZ7d871J6ro6t4LxkQnlQoRL/NGDMVE4Y/xO1MWOLv9edJz5m+wkuZdZA==
X-Gm-Gg: AZFdTZf70Zyo4VKsZ9j6LATRjnsvLvq43Hokofe2UJij0qT43onJVMFaEKLK9U3laf7
	CjMkz6uSHhUJZEvvvhGgdEJEY+N0aeFtL+CHKkk317TtDTv2YqYR+kgI20uy1MV3SMh4Tgr4qXb
	rcCj5YWWhdUyiW6VqJvntzPTrzPX3AEme/RiM8uSViA+t+P3keo0WYQ4N8hy9Mwdn+C4zS0omMo
	+3MwYLQZDmHS0/LJYd/kuusB9GdE6/p0xeKVBOvDetGnSYEwJ03fyMYy9U7BSQ4KcokpSG7TxwR
	1xqpGgPF/0gyEa6SSQQJtoImfd1nLdHhC06qmcp5MksoSwNEDyWek1YiIEkua8pw6niStc3MLtp
	fiO8Ml/P7vCkogkz/85tLrvwoUhoSCkveWcH9dWGLnOVRXtd/O5JqzjXNu3B3TqmaxXtaEigEIf
	qv3Rk9fRCpR6wjzwOPY6o8HpQ2QwO5dUDCHV8aINWjVyWMYjxfBt+8UW+zoF0ul5sAgiqBGEE0z
	yjcFv7wfpeBPdsQKCsz8gN062R1SlIx40yUiQbpitsTmqwf4dk8SJrKn6g0S8E93nwaXzUHb26C
	tpJb2HoGOcTm0sgInR0jFX6TVKL01zwYqE3/sqUF2gGn4iIn5h7u8l9YyedBrZSd3DoqUgQqhVA
	=
X-Received: by 2002:a05:600c:8283:b0:4bd:8348:62c1 with SMTP id 5b1f17b1804b1-4bd9e12966amr71506175e9.15.1797583056744;
        Fri, 18 Dec 2026 00:37:36 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm329636405e9.15.2026.12.18.00.37.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:37:36 -0800 (PST)
Date: Fri, 18 Dec 2026 09:37:31 +0100
From: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack3000@gmail.com>
To: =?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	=?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 00/27] landlock: Selftest fixes and cleanups
Message-ID: <20261218.f0698999ef34@gnoack.org>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>

On Thu, Dec 17, 2026 at 06:10:50PM +0100, Günther Noack wrote:
> A collection of Landlock Selftest fixes
> =======================================

Apologies, please ignore this patch set for now.

I missed the feedback from December 4th and that some of these commits
are already in mic/next -- will send a v4 that takes that into
account.

Thanks,
–Günther
