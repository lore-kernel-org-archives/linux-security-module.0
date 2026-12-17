Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.25.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522577;
	b=qNZzVrX/hcvjteViT/wVEUY/FxR2E2y6WLId0oeTCKcG6anDoVkhS+IWhfoLy01KWsZi
	 0YZXIq1sfrF4tq6g8tCcGJGLIKPs8/msMjrao2w0JlPwJ14FESI+UkeDS+lIKQcrYmq7G
	 40UXKW6SWXAb9pF3NXxnUzBJZbTZEXiYpY/FjqCqlP8zUNHf2mQxm3VtA+DCVEHfKrhev
	 rpkcEFQOrVocVpTHbJ5ilA/eBDZ5VDAzOoUmvbq9Sep24vukkWCEC3sccZlt5PaOvMLdd
	 7TG+mc6KKi3WkN9XETbaR8ybunS2bFsr7xSZhyAVJKHHJXkSNqwzXpeRAELRMdShdQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522577;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Infomaniak-Routing;
	bh=rWSfOJQ01IymoUnc2PhczTtknVM/0cTSKs8Uk0sdhQI=;
	b=0KN+d6e2NKPoCO8B0De9bJijfEgCyAJG+SNGlC6GIR/7zRos0VlKdy25vUwDvnb8nffW
	 osYnlbpf062RcWOHE0AZMiB3IM6yAslLgoCfUDNCQo823ivANlrfsty8Zu3pQ8qW3eWYz
	 WntQmeMSStO9/x6ct0KJb9PYK+9S0Xmpgm1ZgFIVsF6DNge0WBmqS8iWoiB5EVr4B4zW0
	 NrMZkc5nlogExmAm2F/aeAyGzWNYpmjIG2KN7KMcfQrC3IqTAKEvrYlf0K8ZA3ZAkeFPL
	 eP2b0QtYlGew5YB54H8dIKbbLdOGixeig7BW3Gr8srY4yQS4PLdTUw8Dy6hqWjkmaRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=digikod.net;
	spf=pass smtp.mailfrom=digikod.net;
	dkim=pass header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=AEKgvjU6;
	arc=none smtp.remote-ip=185.125.25.11
Received: from smtp-190b.mail.infomaniak.ch (smtp-190b.mail.infomaniak.ch [185.125.25.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D9A606A323
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 15:49:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5D9A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=digikod.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=digikod.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=AEKgvjU6
Received: from smtp-4-0000.mail.infomaniak.ch (smtp-4-0000.mail.infomaniak.ch [10.7.10.107])
	by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jqwFf5Gtqz248N;
	Thu, 17 Dec 2026 16:49:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digikod.net;
	s=20191114; t=1797522566;
	bh=rWSfOJQ01IymoUnc2PhczTtknVM/0cTSKs8Uk0sdhQI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=AEKgvjU6fR+W7xM/9SYcOm+O1e/+wajKE5TFJKXe/ebHoimaErykc788DMM3lJBQI
	 bhkeiaAv0341Ko765OPhMmvzOTff7hNu8LhfM+yHaY2Z9t2CeKEqc+gdXJAf9+UFTk
	 +d6fiWLJ65DNkakWNWkDkj8N5HCXcVt9aLsfMOyo=
Received: from unknown by smtp-4-0000.mail.infomaniak.ch (Postfix) with ESMTPA id 4jqwFd0sKrzWQH;
	Thu, 17 Dec 2026 16:49:25 +0100 (CET)
Date: Thu, 17 Dec 2026 16:49:20 +0100
From: =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>
To: =?utf-8?Q?G=C3=BCnther?= Noack <gnoack3000@gmail.com>
Cc: =?utf-8?Q?G=C3=BCnther?= Noack <gnoack@google.com>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, linux-security-module@vger.kernel.org
Subject: Re: [PATCH] landlock: Document that FD_CLOEXEC is set on new rulesets
Message-ID: <20261217.kahs7chook9S@digikod.net>
References: <20261217-landlock-cloexec-docs-v1-1-42ede0cb3e32@gmail.com>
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
In-Reply-To: <20261217-landlock-cloexec-docs-v1-1-42ede0cb3e32@gmail.com>
X-Infomaniak-Routing: alpha

On Thu, Dec 17, 2026 at 11:11:12AM +0100, Günther Noack wrote:
> Various users already rely on this (e.g., the Go standard library in
> the upcoming Go 1.28), but the documentation forgot to mention it.
> 
> Signed-off-by: Günther Noack <gnoack3000@gmail.com>

Thanks, applied.

> ---
>  security/landlock/syscalls.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/security/landlock/syscalls.c b/security/landlock/syscalls.c
> index 29e9d5d7399d..2c164defbd31 100644
> --- a/security/landlock/syscalls.c
> +++ b/security/landlock/syscalls.c
> @@ -212,8 +212,11 @@ const int landlock_abi_version = 12;
>   *
>   * Return: The ruleset file descriptor on success, the Landlock ABI version if
>   * %LANDLOCK_CREATE_RULESET_VERSION is set, the errata value if
> - * %LANDLOCK_CREATE_RULESET_ERRATA is set, or -errno on failure.  Possible
> - * returned errors are:
> + * %LANDLOCK_CREATE_RULESET_ERRATA is set, or -errno on failure.
> + *
> + * For the returned ruleset, the ``FD_CLOEXEC`` flag is set.
> + *
> + * Possible returned errors are:
>   *
>   * - %EOPNOTSUPP: Landlock is supported by the kernel but disabled at boot time;
>   * - %EINVAL: unknown @flags, access, scope, or permission, or too small @size;
> 
> ---
> base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
> change-id: 20261217-landlock-cloexec-docs-34b9baa13fc4
> 
> Best regards,
> --  
> Günther Noack <gnoack3000@gmail.com>
> 
> 
