Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.66.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517253;
	b=kn7KF+q033F6jAkXxB41ExYsTIv4+lmzDBUkCRpMXje4W+wqfSlqmQEG3ve8Qv3AdKqt
	 bfp9i3y9Ny/by3j5dMvXoFGr8NkgyWL+mbSH/xqKZZpS1WnG7Vb9DPdDSbuhTYenGDL5V
	 Xzp85Qz3ANLe6TpEt/D3ROsszs4ZGBDei0M/UCavWPCQzxLZnXqedtlRFQegmbY2O6JAC
	 Qhl5GNcb7pvEYtkmTZflPMOzi4qMJL4PTwdKprQNJzDGb0YuVRa/kkrUDRURfg0trC4Uc
	 dD21AgyB80ZGMCMjXqnmRrPJkHtQbxDr+fP0Ak5IciUyDJNGn4ZdU5mhKbmxTdQti0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517253;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=60Xd68XyiTwofTmwe52AEBQb+c7SQ3wn/LKSqIC+Rx8=;
	b=W0PR6TNF4kIjh5xVV+/ct3jLaGr4fDGTP0ukyUg6sGuWVHZOxLK7pLDSOw8RuAgms7B1
	 6cLzjrXYz8vCKDN3Q7mmfHTrKVIy/kGP8xmqEZ9kGg8DZ8mTdK4+zFhiVJW01nhyJoyGK
	 0j6NvREMatqUSte8AQaUIiFwTzSgTOk1vmzxsX10V1Bam7xzOQ2cz277SIXQeW/G4KL5C
	 BSBEnIILgVxKyuwwnueMl+JUy4whzz1gB3Q1QD6icku8jpp4m3aPHqCgEbywMdYMkWocJ
	 /M40EIBO+1dnaOwN/gqZx9BYPq9joVGPTCsJH+xD9PIWzGaSbLLVCzOO0M2UGWxg+ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hallyn.com;
	spf=(null) smtp.mailfrom=hallyn.com;
	dkim=pass header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b="YIi7hBx/";
	arc=none smtp.remote-ip=178.63.66.53
Received: from mail.hallyn.com (mail.hallyn.com [178.63.66.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47838606A31D;
	Thu, 17 Dec 2026 14:20:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47838606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hallyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=tempfail smtp.mailfrom=hallyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=YIi7hBx/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hallyn.com; s=mail;
	t=1797517249; bh=KvmSZOHXO7eV8UPL1BXvpZkD7yxS4ZvUz7xzviIUiP0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=YIi7hBx/71bESBX6Tpm5AlBkciycR7eX3oSMQbbtqrX5s2lIIXMTEPswMqh8TtKpZ
	 LytrAKoVFQYb2/xK0al1MLf3bVNNQL9GIPfu8yP5lCRmLfqtCjcU3aD2Ha3fuAARcq
	 jDeFdYX3Hdc2gekIT6x2PcfJzEy6pHqYe8tlOqlhdtAHkE697o6ID3QAwzWUeL2Z6c
	 gs/mBxvUd5zgKLEzdQkIqOwWQ7u/EwutbhCeNbN5jQYq/Qo88YppRJttkMTXWeEIUe
	 ptjtV0aCG5qgb+YP2OGzryfNDWQMv3Ce2e6aUIo60UTf4lBJmxkRD+dUBLbQozEg0B
	 /9iKTRfoPmV4w==
Received: by mail.hallyn.com (Postfix, from userid 1001)
	id 0C826623; Thu, 17 Dec 2026 08:20:48 -0600 (CST)
Date: Thu, 17 Dec 2026 08:20:48 -0600
From: "Serge E. Hallyn" <serge@hallyn.com>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	linux-security-module@vger.kernel.org, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] lsm: skip the vm_enough_memory hooks outside
 OVERCOMMIT_NEVER
Message-ID: <ayPvwEzBZzxFbqTt@hallyn.com>
References: <20261217-feat-lsm-vm-enough-memory-v1-1-8374dda97f3c@linux.dev>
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
In-Reply-To: <20261217-feat-lsm-vm-enough-memory-v1-1-8374dda97f3c@linux.dev>

On Thu, Dec 17, 2026 at 03:57:10AM -0500, Qiliang Yuan wrote:
> security_vm_enough_memory_mm() runs the vm_enough_memory hook of every
> LSM, which commoncap, SELinux and Landlock use to check CAP_SYS_ADMIN,
> and passes the result to __vm_enough_memory().  The result only decides
> whether the caller may use the admin reserve, which only
> vm.overcommit_memory=2 (OVERCOMMIT_NEVER) keeps.
> 
> The default heuristic mode and OVERCOMMIT_ALWAYS still run the
> capability checks, and shmem charges NORESERVE files such as memfds one
> page at a time, so allocating 4 GiB of a memfd runs them a million
> times.  This takes about a tenth of a memfd fallocate().
> 
> Run the hooks only with OVERCOMMIT_NEVER.  For the other modes, withhold
> the reserve in case the mode changes to OVERCOMMIT_NEVER meanwhile.  BPF
> LSM programs cannot attach to this hook and the checks are not audited,
> so the cap_capable tracepoint no longer firing for them is the only
> visible change.
> 
> Allocating 4 GiB of a memfd with fallocate(), or with
> MADV_POPULATE_WRITE on a mapping of it followed by process exit, on a
> 32 vCPU VM with the capability and SELinux LSMs and
> vm.overcommit_memory=0, median of the per-boot medians of 10 runs over
> 3 boots of each kernel, range of the per-boot medians in parentheses:
> 
>   step                before (ms)             after (ms)             change
>   fallocate()          895.1 (885.5-900.0)     798.4 (786.6-814.0)   -10.8%
>   populate and exit   2881.8 (2853.6-2973.6)  2687.2 (2660.5-2743.4)  -6.8%
> 
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>

Acked-by: Serge Hallyn <serge@hallyn.com>

> ---
>  security/security.c | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
> 
> diff --git a/security/security.c b/security/security.c
> index c50f833d55a6a..20d83458a6619 100644
> --- a/security/security.c
> +++ b/security/security.c
> @@ -30,6 +30,7 @@
>  #include <linux/overflow.h>
>  #include <linux/perf_event.h>
>  #include <linux/fs.h>
> +#include <linux/mman.h>
>  #include <net/flow.h>
>  #include <net/sock.h>
>  
> @@ -741,7 +742,8 @@ int security_settime64(const struct timespec64 *ts, const struct timezone *tz)
>   * Check permissions for allocating a new virtual mapping.  If all LSMs return
>   * a positive value, __vm_enough_memory() will be called with cap_sys_admin
>   * set. If at least one LSM returns 0 or negative, __vm_enough_memory() will be
> - * called with cap_sys_admin cleared.
> + * called with cap_sys_admin cleared.  The LSMs are only consulted with
> + * OVERCOMMIT_NEVER, the only mode that uses cap_sys_admin.
>   *
>   * Return: Returns 0 if permission is granted by the LSM infrastructure to the
>   *         caller.
> @@ -752,6 +754,14 @@ int security_vm_enough_memory_mm(struct mm_struct *mm, long pages)
>  	int cap_sys_admin = 1;
>  	int rc;
>  
> +	/*
> +	 * This runs for every page charged to a NORESERVE shmem file.  Withhold
> +	 * the admin reserve in case the mode changes to OVERCOMMIT_NEVER
> +	 * meanwhile.
> +	 */
> +	if (READ_ONCE(sysctl_overcommit_memory) != OVERCOMMIT_NEVER)
> +		return __vm_enough_memory(mm, pages, 0);
> +
>  	/*
>  	 * The module will respond with 0 if it thinks the __vm_enough_memory()
>  	 * call should be made with the cap_sys_admin set. If all of the modules
> 
> ---
> base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
> change-id: 20261217-feat-lsm-vm-enough-memory-b01be8d27164
> 
> Best regards,
> -- 
> Qiliang Yuan <qiliang.yuan@linux.dev>
