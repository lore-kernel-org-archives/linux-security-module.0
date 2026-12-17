Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500495;
	b=aScQWvtRdFQe6A9SZ7+PESEh1288x7Oa7IX+M4kbap/60TcfreW8Xknei3X8xAHjrkWu
	 ciOKFwEYI75vkJeZYnCkgIAqZkDzLVf41hMjh5pntE0YDs+CuV565p1R9xE/O1wbkNNhc
	 u2WRBoaVgLWoK4Gfyeg6xbeBt0R8dQbAghVrqknKg738pQNpva96m4U/2q/bIQwxDO32a
	 IooE08/58ojOSdKXWUq8x6VUPfkO8mqwdeYP/+krNdayNIqAhrAtCXFU6T32zLc7wMEd+
	 Ww5xws13OlRWnWhcPjWHF+Nh9wKNRgiRPkCulCNYh20zVKDOcSuAsHaQqCQS6JczasQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=YAS0EZc2GFLr4ZTTiM/c/d6WGiYuNWv9FSL+ezdy8S8=;
	b=g00kD0L91zM0YapuPprjcln9OsY3R0IyhQFlWeNCDELFnwkjbeJQj/2VVvMDOGxbqomI
	 Mde82wqcSgW7HrkNAJcakiBzMam5YHLlVZyL9LHBQjteLtyFA6/4fLNB9vYAYNIIlnmaq
	 ccJPuJJFbdgaOs6DNcbEwi5QSzszQhF2jAvyQbT9O7Q5cS6yhwY6En5MTK8Rq+aS3RgjP
	 52pj3nXIeWAmsF/sG2SNbAg+wuI2XUwMGZLr3H2nN12sGLkNi9FfbZSDHSr6lHirDBXr8
	 ByXPw9JMcVqgrEBOlSVYe2rlZSckxt0D8qbMEhXWqmyRQjyzIeOTwRm8Abo1M33MC0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SdU9Pi5D;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C763E606A31D
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 09:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C763E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SdU9Pi5D
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so5178995e9.2
        for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 01:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500493; x=1798105293; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YAS0EZc2GFLr4ZTTiM/c/d6WGiYuNWv9FSL+ezdy8S8=;
        b=SdU9Pi5D4Ps/zeYPabQdY676L4pPyI8n9Way2h8MlXFm5fBwBPM9lhTtntY25kIgDg
         N8yrpplevg82FjO3UNwHHBq+JCJRzigM2k3b3Q5zHLoINcyAT/EkXYnpPLTTZelPNyNZ
         3TyiWSxcAKIN0AdVSlVxN3pJwhXe3zGTStvmnIpbCCcrF8y6VZkcEAmMZhR2oMCHLiOr
         aB0N+HxdyDkkgljrux2x/1+O6e+6XHlxkZh617mXmpRVgBQU1M/Tsn3tu3ZdCl/V8mbq
         GQ6ZQP8WCxtfJYd6wryD6EoNBW9VNrAdx/BOGh12eB+1UFP/BG+wvMUgMR0ASR3tJ4Qq
         u/Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500493; x=1798105293;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YAS0EZc2GFLr4ZTTiM/c/d6WGiYuNWv9FSL+ezdy8S8=;
        b=s5f2bgPqVBMD8REBaFCSMVtCrDDwWElkzd7xIXbvioW8yXjtXUjlU/6PyxKIulXtR3
         ypiY8QGZx9MZWERWyNDAxEVKaME2PBdRSfRoX6nrhCIpa9caA7dIzjUbb1l3jOQwTQcq
         IOjhe8gQUCuarWxDu0Im2KHjc3T8OaKiE/4g/mgxBaGc+G6IqIwkD7LvvM80EZyRYQVP
         uQVuQPP5jj6yqjuEAI4q2FyLxBiNQ5PINaKmNO0hg3g0uJThoty4uePf8qnxP0eMMjmV
         FpwxIyMhly1rZpp/WGFEpqhu4tGX0K0Yzr1sE6WZlE2hhtimRhTp3K2Kx+lHic5WQC7j
         YvQw==
X-Forwarded-Encrypted: i=1; AL+hErFO7K12OXghN1rU+W2TCTcZWnOhgZB1O4YwrE63ra8zC/1EVlqDMDWA4J5j4y+ORzx+Gf3UTQxTbeWiffIUtWsFu2jVauI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbw/fj6Os5cEhxCrYeTC8eTLSuYj611ixNBsJeBbRh6gph8ddD
	v2lE8YH8EclzG2NxdTafXDSSv5KNm5tvo83RmuiiesN+MuZhRpsqWhkQ
X-Gm-Gg: AZFdTZfIprF0V7e4uvoT/ML8CFw2QjjgyzMqTKHBBR9TRD6rVsuyUMl0f9f8BnYJKLe
	o0y2pw+a7QizWcaDQZsIp6UdXlZwpx67UTYNZCCLGkILWQ0Ih6vgcFBQGqn2fiP1E/oA/jkKpeO
	ZBJe5RsxIWw57tFJl3oD1rG9d7l2H24LpGncb5ZzgPQOgm7pyEnc89H9LEYC/DS2xgQRkvFTwZ7
	myVHjU5h69WGAfo9IOAtDosQ9ia4KQqawd3Du6IGbU9pSwrPrAGH2wx0xKoU2XnCAljB8Qtc1cB
	urVApkOHVqvdwyhob3Dd/tKa8mqtwl2fHvxMnx+0AF+H7DlnL1OddCEzWzAFxU1HeaqWA/SoUqu
	2wGXkcGtojmJNvO/x1myBic3Mzt8Jr6SQIwBSeNYvwh6LYzAfuge+hdQJFjBfFJk0pmZx5XVaju
	r6AwoR0gqJqUq6lLUhH1C6/cEkEoL1ZKQfwHq2ei4kb+L7meNH4lmxMkQqQuDpIDn4ryIwxQAnS
	2945JeLEqSBlPGZ3g/3m5Bob7KjROL5DxzfJaQf7U6UCYRUZxP95ojjj88Cu8hzYoHoZm5I5Ya4
	ehAXeiXx9cVDGE+cFtal/xmZlZbC88SJerHF72ppgpcZGahurxSKAXS234c5r6QshWloH0xFG0A
	=
X-Received: by 2002:a05:600c:4e12:b0:4a5:75d2:c104 with SMTP id 5b1f17b1804b1-4bd9e0ce497mr22049435e9.22.1797500492863;
        Thu, 17 Dec 2026 01:41:32 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm101245475e9.3.2026.12.17.01.41.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:41:32 -0800 (PST)
Date: Thu, 17 Dec 2026 10:41:17 +0100
From: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack3000@gmail.com>
To: =?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>
Cc: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Bryam Vargas <hexlabsecurity@proton.me>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jann Horn <jannh@google.com>, Jens Axboe <axboe@kernel.dk>,
	Jonathan Corbet <corbet@lwn.net>,
	Justin Suess <utilityemal77@gmail.com>, Kees Cook <kees@kernel.org>,
	Konstantin Meskhidze <konstantin.meskhidze@huawei.com>,
	Leon Romanovsky <leon@kernel.org>,
	Matthieu Buffet <matthieu@buffet.re>,
	Mikhail Ivanov <ivanov.mikhail1@huawei-partners.com>,
	Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>,
	Paul Moore <paul@paul-moore.com>,
	Shuah Khan <skhan@linuxfoundation.org>, Tingmao Wang <m@maowtm.org>,
	Ubisectech Sirius <bugreport@ubisectech.com>,
	Willy Tarreau <w@1wt.eu>, landlock@lists.linux.dev,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: Re: [PATCH v4 1/2] landlock: Document the risks of sharing io_uring
 rings
Message-ID: <20261217.795123beb30f@gnoack.org>
References: <20261216104457.377718-1-mic@digikod.net>
 <20261216104457.377718-2-mic@digikod.net>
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
In-Reply-To: <20261216104457.377718-2-mic@digikod.net>

On Wed, Dec 16, 2026 at 11:44:54AM +0100, Mickaël Salaün wrote:
> Sharing an io_uring can expose saved credentials to other submitters
> without changing their Landlock domains.  Warn sandbox authors about
> sharing submission access and explain when to enforce policy so it is
> reflected in credentials saved by personality registration or SQPOLL
> setup.
> 
> Document the warning next to file descriptor rights to distinguish
> sharing submission access from passing an already-open file.  Use a
> file-open example to show how a selected personality can deliberately
> delegate authority under its saved Landlock domain.  Warn about
> thread-only enforcement at the setup example, since that concern is not
> specific to io_uring.
> 
> This follows up on Günther's standalone documentation patch [1] and the
> discussion of delegation [2].
> 
> Cc: Günther Noack <gnoack@google.com>
> Link: https://patch.msgid.link/20260728084509.218288-1-gnoack@google.com [1]
> Link: https://patch.msgid.link/20260617.aeNg7Aeseez4@digikod.net [2]
> Signed-off-by: Mickaël Salaün <mic@digikod.net>
> ---
> 
> Changes since v3:
> https://patch.msgid.link/20261207202349.2805999-2-mic@digikod.net
> - Clarify that the sharing warning concerns who can submit to the ring,
>   and describe personalities and SQPOLL setup credentials separately.
> - Warn about leaving sibling threads outside the policy in the ruleset
>   enforcement example, not in the io_uring subsection.
> 
> Changes since v2:
> https://patch.msgid.link/20261207171850.2666336-2-mic@digikod.net
> - Warn that sharing submission access can delegate authority through
>   registered personalities or SQPOLL setup credentials.
> - Explain when to enforce the policy for both credential sources.
> 
> Changes since the standalone io_uring patch:
> - Narrow the credential discussion to explicit personality selection for
>   a delegated file open and explain why registration order matters.
> - Place the subsection after "Rights associated with file descriptors"
>   rather than under "Current limitations".
> ---
>  Documentation/userspace-api/landlock.rst | 43 +++++++++++++++++++++---
>  1 file changed, 38 insertions(+), 5 deletions(-)
> 
> diff --git a/Documentation/userspace-api/landlock.rst b/Documentation/userspace-api/landlock.rst
> index 7cc5fde48262..9afac00fdabe 100644
> --- a/Documentation/userspace-api/landlock.rst
> +++ b/Documentation/userspace-api/landlock.rst
> @@ -8,7 +8,7 @@ Landlock: unprivileged access control
>  =====================================
>  
>  :Author: Mickaël Salaün
> -:Date: November 2026
> +:Date: December 2026
>  
>  The goal of Landlock is to enable restriction of ambient rights (e.g. global
>  filesystem or network access) for a set of processes.  Because Landlock
> @@ -388,10 +388,18 @@ The current thread is now ready to sandbox itself with the ruleset.
>  
>  If the ``landlock_restrict_self`` system call succeeds, the current thread is
>  now restricted and this policy will be enforced on all its subsequently created
> -children as well.  Once a thread is landlocked, there is no way to remove its
> -security policy; only adding more restrictions is allowed.  These threads are
> -now in a new Landlock domain, which is a merger of their parent one (if any)
> -with the new ruleset.
> +children as well.  Enforcing another ruleset can only add restrictions to the
> +calling thread's own policy.  These threads are now in a new Landlock domain,
> +which is a merger of their parent one (if any) with the new ruleset.
> +
> +.. warning::
> +
> +   Without ``LANDLOCK_RESTRICT_SELF_TSYNC``, enforcing a ruleset leaves
> +   existing sibling threads' Landlock policies unchanged.  To sandbox the
> +   whole process, use thread synchronization when available (see
> +   sys_landlock_restrict_self()), or enforce the ruleset before creating other
> +   threads.  Successful thread synchronization replaces sibling policies with
> +   the caller's resulting policy rather than adding a layer to theirs.
>  
>  Full working code can be found in `samples/landlock/sandboxer.c`_.
>  
> @@ -688,6 +696,31 @@ both before and after the enforcement.  It is also possible to pass such file
>  descriptors between processes, keeping their Landlock properties, even when some
>  of the involved processes do not have an enforced Landlock ruleset.
>  
> +Sharing io_uring rings
> +----------------------
> +
> +A thread that can submit work to an :manpage:`io_uring(7)` ring may be able to
> +use credentials already saved on that ring.  This can let it perform new
> +operations that its own Landlock domain would deny, without changing that
> +domain.  Do not share a ring with threads (or processes) that should not be
> +able to use those credentials.
> +
> +``IORING_REGISTER_PERSONALITY`` saves the registering thread's
> +credentials as a personality on the ring.  Threads submitting to the
> +ring can select a registered personality in the submission queue entry.
> +
> +With ``IORING_SETUP_SQPOLL``, the polling thread uses the credentials
> +saved at ring creation when submitting requests, even if no personality
> +is selected.
> +
> +Enforce the intended policy before creating an SQPOLL ring or registering a
> +personality, so it applies to the thread whose credentials are saved.  Later
> +restrictions do not update the saved credentials.
> +
> +For deliberate delegation, a sandboxed thread can let another thread open a
> +file on its behalf using a registered personality.  Applicable Landlock
> +checks on that open use the domain saved at registration.
> +
>  Compatibility
>  =============
>  
> -- 
> 2.56.1
> 

Reviewed-by: Günther Noack <gnoack3000@gmail.com>

Thank you, this is really nice!

You were right to rephrase it that way, this version is accurate
without over-documenting what io_uring should document, it strikes a
better balance in how specific it is about what io_uring does, while
still being to the point about the risks in the Landlock context.
Excellent! :)

–Günther
