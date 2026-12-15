Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.166.143.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365334;
	b=LvblsZAlk8LrzFEInWJNCnrXvXURsvz5wpj3pjIQ7wBRtKJM0gIdqGAo8KwTayq/+VMh
	 8oAQeLrU9ij6FHFAty/Bv0VEyhUJYUFm7+G3lvfT7FUgw+r4K/CZRkWKKVsv2V2wiXlTl
	 8mpbyAecz9sDCl7i5jbTTHz5ab7IBnhxXsxmjTnx5n00TSMGYLDGZysHl5CDxBv16SnWL
	 xrxkgSOmprcoU01kYXO81gkYzfr/4uX9cQyxoN/ojwJCdgHFICZPgDDm+YdRwScM6wJGe
	 +GCeGAtyucqsVSc1o5TX7MAxQ91B08DgoEpIeNDjM2AhA/PUuOHN2mZg+ytJhrRlXOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365334;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Infomaniak-Routing;
	bh=kVGTRn/Rt0Mhl1iY68vjB5CT8dOIyoS2wUJcs206UA4=;
	b=stt8loAPRlwQYRzCkTX69TIvVxd2acIZjQxPbyBScFs0DI3LKZZfTnerJxaoyxZQIrSk
	 e2AXCrWqG4k8zlfU0490uuI0bh+T7aw7CHfj7tNm8GCTsD/2IQTGcGXJ591riLFbs6Vej
	 awfZ5XIrFaox6SGE2syz0G0NXdkJh14vRLDAWWQqyNh4azoj6PjggiiQ0ErkrMckTR8A/
	 CXWiTiJNI8uEUsyQru4HsDnb3Xgarx9fkeQE7cpI0tZWOCdjWJwzYq6TScUn8kyPjKOsb
	 MpLblFt1hq9wla+LFDJdDRUU7pnfyS8Dn2heJGed15Lhk0EDBIG7QqDosshgyoTkp3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=digikod.net;
	spf=pass smtp.mailfrom=digikod.net;
	dkim=pass header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=yUi2iWtH;
	arc=none smtp.remote-ip=83.166.143.170
Received: from smtp-8faa.mail.infomaniak.ch (smtp-8faa.mail.infomaniak.ch [83.166.143.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12966606A31D
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 20:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12966606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=digikod.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=digikod.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=yUi2iWtH
Received: from smtp-4-0000.mail.infomaniak.ch (unknown [IPv6:2001:1600:7:10::a6b])
	by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jpp5m37Z1zMVX;
	Tue, 15 Dec 2026 21:08:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digikod.net;
	s=20191114; t=1797365324;
	bh=kVGTRn/Rt0Mhl1iY68vjB5CT8dOIyoS2wUJcs206UA4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=yUi2iWtH5sTVqszVZZzx0I2vLLvICSdQRygmJrXBPyYNALDlfDt0bWxOGjub6kjiv
	 VkXww73L6cPlIomns0wHaVkfOGLbNR5eKQh4vHRxjSwiOV0nfLQl6OY2WLelY24q0a
	 eP3yax6vsM76hOarcnPazBJ36xjKXmzWhdR304N0=
Received: from unknown by smtp-4-0000.mail.infomaniak.ch (Postfix) with ESMTPA id 4jpp5l3N6KzSNJ;
	Tue, 15 Dec 2026 21:08:43 +0100 (CET)
Date: Tue, 15 Dec 2026 21:08:28 +0100
From: =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>
To: Tingmao Wang <m@maowtm.org>
Cc: =?utf-8?Q?G=C3=BCnther?= Noack <gnoack3000@gmail.com>, 
	linux-security-module@vger.kernel.org
Subject: Re: [PATCH] landlock: Document missing errno cases
Message-ID: <20261215.iifuef5ieJ7y@digikod.net>
References: <20261213191649.199292-1-m@maowtm.org>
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
In-Reply-To: <20261213191649.199292-1-m@maowtm.org>
X-Infomaniak-Routing: alpha

Thanks. I applied this patch with two doc tweaks: the EMFILE and ENFILE
descriptinos now match open(2), and the E2BIG entry clarifies that the
limit applies when adding a new rule, not when updating an existing one.

On Sun, Dec 13, 2026 at 07:16:48PM +0000, Tingmao Wang wrote:
> - If kzalloc() or prepare_creds() fails, we will return ENOMEM.
> - E[MN]FILE is returned when FD limit runs out, which can happen when
>   trying to create a new landlock ruleset FD.
> - E2BIG can be returned due to reaching number of rules per ruleset limit
>   within Landlock.
> 
> Signed-off-by: Tingmao Wang <m@maowtm.org>
> ---
> 
> EMFILE:
>     # strace -e landlock_create_ruleset -f bash -c 'ulimit -n 3 && LL_FS_RO= LL_FS_RW= /sandboxer true'
>     ...
>     landlock_create_ruleset({...}, 56, 0) = -1 EMFILE (Too many open files)
> ENFILE:
>     test@7-4-0-rc5-... / $ sudo sysctl -w fs.file-max=115 && LL_FS_RO= LL_FS_RW= strace -e landlock_create_ruleset /sandboxer true
>     fs.file-max = 115
>     ...
>     landlock_create_ruleset({...}, 56, 0) = -1 ENFILE (Too many open files in system)
> 
>  security/landlock/syscalls.c | 13 ++++++++++---
>  1 file changed, 10 insertions(+), 3 deletions(-)
> 
> diff --git a/security/landlock/syscalls.c b/security/landlock/syscalls.c
> index 29e9d5d7399d..f3314284efa9 100644
> --- a/security/landlock/syscalls.c
> +++ b/security/landlock/syscalls.c
> @@ -222,7 +222,10 @@ const int landlock_abi_version = 12;
>   *   scoped;
>   * - %E2BIG: @attr or @size inconsistencies;
>   * - %EFAULT: @attr or @size inconsistencies;
> - * - %ENOMSG: all handled access, scope, and permission fields are empty.
> + * - %ENOMSG: all handled access, scope, and permission fields are empty;
> + * - %ENOMEM: Out of memory;
> + * - %EMFILE: Too many open file descriptors for this process;
> + * - %ENFILE: Too many open file descriptors for the system.
>   *
>   * .. kernel-doc:: include/uapi/linux/landlock.h
>   *     :identifiers: landlock_create_ruleset_flags
> @@ -654,7 +657,10 @@ static int add_rule_capability(struct landlock_ruleset *const ruleset,
>   * - %EBADFD: @ruleset_fd is not a ruleset file descriptor, or a member of
>   *   @rule_attr is not the expected file descriptor type;
>   * - %EPERM: @ruleset_fd has no write access to the underlying ruleset;
> - * - %EFAULT: @rule_attr was not a valid address.
> + * - %EFAULT: @rule_attr was not a valid address;
> + * - %E2BIG: The number of rules in this ruleset has reached the maximum
> + *   limit (2^32 - 1);
> + * - %ENOMEM: Out of memory.
>   *
>   * .. kernel-doc:: include/uapi/linux/landlock.h
>   *     :identifiers: landlock_add_rule_flags
> @@ -725,7 +731,8 @@ SYSCALL_DEFINE4(landlock_add_rule, const int, ruleset_fd,
>   *   is not running with no_new_privs and doesn't have %CAP_SYS_ADMIN in its
>   *   namespace.
>   * - %E2BIG: The maximum number of stacked rulesets is reached for the current
> - *   thread.
> + *   thread;
> + * - %ENOMEM: Out of memory.
>   *
>   * .. kernel-doc:: include/uapi/linux/landlock.h
>   *     :identifiers: landlock_restrict_self_flags
> 
> base-commit: 9a4cba6130875374ce702a6f14f8e1c59a54df8e
> -- 
> 2.56.1
> 
