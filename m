Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584248;
	b=QUrpAMtd+syqL0G/iR8+R1E9Cb00/ck23NUYt6mlyiNw0Pw0KTmbfK12Gcwe0dQrkbCv
	 e0xPRECtBlypLuGx0XY9ZXSj9q7XK1cH4367Rd+8HCA+UIaqk4nd935ZhkLSrHQhcug3h
	 yqt5vFl0SFunHVNeqD1Rk7iGtAvNzM/5c2VGUnvHUa0Jbedvtr5b04Zx7rsQmO6KA8GjG
	 A+5x6UbY2cIlsq4ahgRfGE13FWJy/TH7KCZ5+STsF0PhCq3fWIeXmLwKkHvZVwNK0SlVo
	 Nkp0C7xeIe0coV0JOwSrwMWSiQZJrRZN9bILTbDmvJ6qMEwXZxeNC8e9u4Q+Uz5FDCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584248;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ofqshlvklsFKhxl2iOtDlpFAZT1AbbES4C/pUZ07+1s=;
	b=SiK/X0uVtW/gwBtVafrRZMU3PP+yX06At19Y+fxHGD+Z1oqZ2x2Csue0joLyuWFNMaD1
	 VSEWuXojK/qIQVqzPz9XgO2NVDFCdUi/T6ueEIubjXScdgiEO9/Yye03me5z0dzoGXAJy
	 v27DnWaTyk7CyRN0nw3zEIjxH7Pl/kXyXVjiAjYoDrpuMYcgcFwfAnJ29OkH+tn4BT01X
	 PMKeMV4vhzKF5MegAp71ga0pLP7gItJ5bs6DdadV91g3YBF6FdyYdrxwCa8OR+D/IDblx
	 OgnWS1HsOXEtqqJdx0jVPhtV/kFMOzZOdJhUAzHov0Sn1cJHUAOgCpa+aga482H7kAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ailsVUaL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 912A4606A331
	for <linux-security-module@vger.kernel.org>; Fri, 18 Dec 2026 08:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ailsVUaL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F14561F000DB;
	Fri, 18 Dec 2026 08:57:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584248;
	bh=ofqshlvklsFKhxl2iOtDlpFAZT1AbbES4C/pUZ07+1s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ailsVUaLbZE4rrzL9VUEskaQDXhf0xL8JJMTRpsHC7rTdTRiVzEJuNgBNcjwobtp8
	 WxNXxQR6N1qSNjoJp3h9Y+lgpDzyFlqRgjot0Zjobx6/UlW38SCEOz5mEGnfOv2aRt
	 wkkjyCfg6Xtq5BRqm7b67uqxZQNUN5tH+dv+NLhaXss8HWkE2zHJ57GPaxSJDvK9bR
	 LCe0cFUbCanQB6EJC/0cEwhhCQ6FAk79KzN9TVl2UYKwFwfYFHeYw00by4pp3c8Amc
	 s2F7kKl+eX+ZYHRSOvFp+AhsOjhO0Xi57ncUF2UKAEGATkdjpbIZsV6KfWn6SH4P5A
	 wEk9Rbnp6b+qA==
Message-ID: <sashiko-outbox-277077@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] lsm: skip the vm_enough_memory hooks outside
 OVERCOMMIT_NEVER
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>, "Paul Moore" <paul@paul-moore.com>, "James
 Morris" <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>
Cc: =?utf-8?b?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, linux-security-module@vger.kernel.org, linux-mm@kvack.org
In-Reply-To: <20261217-feat-lsm-vm-enough-memory-v1-1-8374dda97f3c@linux.dev>
References: <20261217-feat-lsm-vm-enough-memory-v1-1-8374dda97f3c@linux.dev>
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
Date: Fri, 18 Dec 2026 08:57:27 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] lsm: !CONFIG_SECURITY stub of security_vm_enough_memory_mm()
  omits fast path
- [Medium] selftests/landlock: cap_audit.other_hooks skips
  hook_vm_enough_memory()
- [Low] lsm: duplicate linux/mman.h include in security/security.c
--

commit 888cca4daba1118b0b2b7ec8e978e4fb8c24c7b9
Author: Qiliang Yuan <qiliang.yuan@linux.dev>

lsm: skip the vm_enough_memory hooks outside OVERCOMMIT_NEVER

This commit short-circuits security_vm_enough_memory_mm() to call
__vm_enough_memory() directly with cap_sys_admin cleared whenever
sysctl_overcommit_memory is not OVERCOMMIT_NEVER, avoiding LSM hook
overhead in the other overcommit modes.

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

[Severity: Low]
Is this #include <linux/mman.h> redundant?  security/security.c already
includes <linux/mman.h> earlier in the header block, between
<linux/lsm_hooks.h> and <linux/mount.h>.

[ ... ]

> @@ -752,6 +754,14 @@ int security_vm_enough_memory_mm(struct mm_struct *m=
m, long pages)
>  	int cap_sys_admin =3D 1;
>  	int rc;
> =20
> +	/*
> +	 * This runs for every page charged to a NORESERVE shmem file.  Withhold
> +	 * the admin reserve in case the mode changes to OVERCOMMIT_NEVER
> +	 * meanwhile.
> +	 */
> +	if (READ_ONCE(sysctl_overcommit_memory) !=3D OVERCOMMIT_NEVER)
> +		return __vm_enough_memory(mm, pages, 0);

[Severity: Medium]
Should the !CONFIG_SECURITY inline stub of security_vm_enough_memory_mm()
in include/linux/security.h get the same OVERCOMMIT_NEVER fast path?

Because commoncap.o is built unconditionally, CONFIG_SECURITY=3Dn kernels
still call cap_vm_enough_memory() -> cap_capable() on every page charged
by shmem_acct_blocks() outside OVERCOMMIT_NEVER, missing the optimization
and diverging from CONFIG_SECURITY=3Dy in cap_capable tracepoint behavior.

[Severity: Medium]
Does this early return turn Landlock's cap_audit.other_hooks kselftest
into a silent false pass?

In tools/testing/selftests/landlock/cap_test.c, cap_audit.other_hooks
calls mmap() without changing vm.overcommit_memory to verify that
hook_vm_enough_memory() emits no audit records.  Under the default
OVERCOMMIT_GUESS policy, this early return skips the hook completely.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-feat-lsm-v=
m-enough-memory-v1-1-8374dda97f3c@linux.dev?part=3D1
