Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550481;
	b=CRMLQWyoDNGpWR4XhKQmUQH8tnW0ujUo01duQ4RgcLp8oqEX1LfPeA63YS8RVw9N1bjR
	 NneZ+Xfxx+NxdLOU7sg/IyK2aycRXqnCwK/ugHy1eYFWDPj3ghEXYvmN8qW9bEXygcHzC
	 LaJF98Zaeevq6gYXn0fb1j6S1QUPatngzDt6XjEBueUtF3HISBtqc74yCBL7wCB8lf27c
	 UhEj1flqF/b9gV1Y8oMmy0iSdNqpklfHsV7HWwc5QN2ctHvS5iOz8Bt6/XwfaE36nbAfG
	 uTio317dvlhvOaqnOXVzLPCUl3rnBMDg7KpO+m8wvL/bk1y69l+Dxj0vkkkLuJhHnkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550481;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:Content-Language:Autocrypt:Organization:
	 Content-Type:Content-Transfer-Encoding;
	bh=x2fbh2/+2AdXqthYMaJwdnOcfHY8fPGuHMceMWvqTz4=;
	b=bE43mYr60gaN+x/QWI4RkFJHnj0N7kvBABSnQVnh+nKxmURI++F9bpTQgieIIczv72Wz
	 esSiUg/kJ36Nt2LvkHsGKYZ1NVJDhe+k4JauzHyCQEMts3Pu+MVYXmlfdBb9Wj8OsW98t
	 fUGp9CuIsTPPtKgx0VMgVvTSBcgUU+bYyEgfvv0Dk02R/VL0dtSLVotP0EJKr8vxEoTl4
	 vyx6d5J4+y1UAc4p1PUTXhPEZUvYNtA6KIJatTFNnh1gy0y0G2XnON6Ib0TEsl0sfnrPH
	 AyEAp1AsHL/u3WEY/1+QtQ3ZJdfjirRwaqPYANNXuWi6cc/8f/hY0ROiha47FEbLYrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=Muy7f1wm;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3E9D606A31F
	for <linux-security-module@vger.kernel.org>; Tue, 29 Dec 2026 13:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3E9D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=Muy7f1wm
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 05C903F1B5
	for <linux-security-module@vger.kernel.org>; Tue, 29 Dec 2026 13:21:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1798550472;
	bh=x2fbh2/+2AdXqthYMaJwdnOcfHY8fPGuHMceMWvqTz4=;
	h=Message-ID:Date:MIME-Version:From:Subject:To:Cc:Content-Type;
	b=Muy7f1wmzSsD1PX6pbVye0l9hvvmkAXXZPEe6XQFiaHbP1A+rraJXKSLMU3FTRVlQ
	 I+3CY+VpBGsKQVkjJtVwMMkP+f1Ij1tTGSyYC2SQQUSyiIXr0ogDHaII8bNK/pv6gS
	 aiQhsisuZpM8vHeU7Y7ZCm5NrACsrGCcM3TyShNpM5yftx8obAHjLPjsp53ZOeuQq7
	 CfnQxTiLc6QxqeHodVwvI85ZvvBwlMKpcCCr6DUiDzzdOtIC6VaFmNSvuAk40j37qT
	 iHczgrM8kQOqqC+YN+M8wgCmqVEaSK+ekxQX1+syuWoEf6uE77tkVJZzfpoUkbDZaN
	 /RZJUi2jQdkmitEeGf7WcPQvoLOByx6MG3DpDDkYnuyL/5oZ8LE1gQl8ehnpPxhsPh
	 B6ylsGaBtv2n81NnDRL9ORrBxj/gPuqPeN4gI+0Z5AB7bDGf1u48NGp4BnDFWA6DaV
	 7wD32QGHNTz+K/+akitKk+2X+undj87ZrfLczArwSECjsiiX96rQuSn/ziSCswVxaR
	 G/24KgsgPRyqtIDWJ137cnPoB/H/I5j0oQE343D6nkk9PJHHGsOdenV/C3bTYqXSDc
	 7NliYiccvIWxwXEjePDOB4MQ/EDDQqfStw2RUEk7Pk3JzUaAXSEibte1VwFc0ZOZCh
	 CW7fSKjwuq0zUY6sMgagIiro=
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bbd16f349aso5451516a91.0
        for <linux-security-module@vger.kernel.org>; Tue, 29 Dec 2026 05:21:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798550470; x=1799155270;
        h=content-transfer-encoding:content-type:organization:autocrypt
         :content-language:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x2fbh2/+2AdXqthYMaJwdnOcfHY8fPGuHMceMWvqTz4=;
        b=MTNQjVdMX6Evx4HzHp4AQmr5ZZyIfoyYiTmdRd6KkHfHxnjsdqBqjMPue8Sw245KDp
         nEtPw/5zN3MeYF6gZFkPpFbtCCt1ag515F0lcnx14nPvTas5jCbrtf2pbNAbCUE52HKT
         SJ7VAnIhh7jXTlH569ArEypTubkVoDBUf/1rb9yyy8jzkX74TJ/KekzCnH293GWWA07E
         jfDL4D1sMQisl/ucq7v4Ww1GtixM5c91zL4O/MfOMvq7+9PNoKQeXIXkcnvZPoehcF2q
         DO20h8nVP9TsJyYb8cdAfdV8T8xWErZGgPj8mj8W8T2aOmh4r7xHWu0ZIp/tSRkX9vGp
         W5oA==
X-Forwarded-Encrypted: i=1; AL+hErFL3G+6OgCcdMdLTPD+T5ZTC4XAFko8ebBy4iOWIdW91Lyer1f4UsVnJgAH3h5YE+qu1J7Vp7fZNxo5XCS3uh26znQ9yHk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8GJUQQIxGHjnI+EVPvJYCwzo66za12cQ7+hCSaarRfyxon6LB
	Tqde/qcOS6a2/lMFoyu9cJGO8GkkalKCmU1UbFhTuzXrwhKrvwWp77RcSWdT5yQ7lj84KlE4Qvc
	NE/GkUeuZoO99YPZw/daOhc3zr9FSmiG+J1O8gRws3tTK1yhePbTKXF/Iq05H6C0e3wNa6wYs1K
	ApCM1hK5hc6skBM3m8vGxZJ5LoEw==
X-Gm-Gg: AZFdTZcfY+5kcUDaGnwERwYc09jAhm65w8qksHuuwDXN9SdxYA1iq26ztu9YChzpm8B
	VN8APi3vHsRFjwCirh/aBnb/mLb0Jzcvv825KwaUyaFZaCkbu/kVnI96iQzIx9yUQpC89D/T3Qj
	q3tnwUEzWrsiBgB4lfxBvDTr5S/1c3nOhfF68OrlBmDKcSa/rwu1Lx41fHHeNWzcWaYCZc9R61n
	GU89zg5LOKfPkN9UnMqZDmaHJHM+OG4fqzYEY685IiGsL5JepsFcZWlH13yNp3lrRQy7oFfnoK2
	FB+RdmbKxj2vNN+4NFw7rBDoS5/TKgAR3K+IAlBw/L4nLzuS+cBVZWlF1jcMS+KXuqEGW6jfK7a
	14U+Y/KfwfI83syC3t7qw0KuOh5Ydb+nVw0bJFzh2Q/aKQYbSLO9vL5y4BJgnLmZUHXPFBuPEP5
	g=
X-Received: by 2002:a17:90b:3c02:b0:3b9:bd13:aeab with SMTP id 98e67ed59e1d1-3bbbaeb5c3cmr18999211a91.4.1798550470133;
        Tue, 29 Dec 2026 05:21:10 -0800 (PST)
X-Received: by 2002:a17:90b:3c02:b0:3b9:bd13:aeab with SMTP id 98e67ed59e1d1-3bbbaeb5c3cmr18999190a91.4.1798550469676;
        Tue, 29 Dec 2026 05:21:09 -0800 (PST)
Received: from [192.168.192.72] ([50.47.133.238])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3bb79f00fd9sm48798260a91.14.2026.12.29.05.21.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 05:21:09 -0800 (PST)
Message-ID: <3d8aacc8-72ac-4554-8af1-e69bd87372e4@canonical.com>
Date: Tue, 29 Dec 2026 05:21:08 -0800
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: John Johansen <john.johansen@canonical.com>
Subject: [GIT PULL] AppArmor bugfixes for 7.5
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: LKLM <linux-kernel@vger.kernel.org>,
 "open list:SECURITY SUBSYSTEM" <linux-security-module@vger.kernel.org>
Content-Language: en-US
Autocrypt: addr=john.johansen@canonical.com; keydata=
 xsFNBE5mrPoBEADAk19PsgVgBKkImmR2isPQ6o7KJhTTKjJdwVbkWSnNn+o6Up5knKP1f49E
 BQlceWg1yp/NwbR8ad+eSEO/uma/K+PqWvBptKC9SWD97FG4uB4/caomLEU97sLQMtnvGWdx
 rxVRGM4anzWYMgzz5TZmIiVTZ43Ou5VpaS1Vz1ZSxP3h/xKNZr/TcW5WQai8u3PWVnbkjhSZ
 PHv1BghN69qxEPomrJBm1gmtx3ZiVmFXluwTmTgJOkpFol7nbJ0ilnYHrA7SX3CtR1upeUpM
 a/WIanVO96WdTjHHIa43fbhmQube4txS3FcQLOJVqQsx6lE9B7qAppm9hQ10qPWwdfPy/+0W
 6AWtNu5ASiGVCInWzl2HBqYd/Zll93zUq+NIoCn8sDAM9iH+wtaGDcJywIGIn+edKNtK72AM
 gChTg/j1ZoWH6ZeWPjuUfubVzZto1FMoGJ/SF4MmdQG1iQNtf4sFZbEgXuy9cGi2bomF0zvy
 BJSANpxlKNBDYKzN6Kz09HUAkjlFMNgomL/cjqgABtAx59L+dVIZfaF281pIcUZzwvh5+JoG
 eOW5uBSMbE7L38nszooykIJ5XrAchkJxNfz7k+FnQeKEkNzEd2LWc3QF4BQZYRT6PHHga3Rg
 ykW5+1wTMqJILdmtaPbXrF3FvnV0LRPcv4xKx7B3fGm7ygdoowARAQABzStKb2huIEpvaGFu
 c2VuIDxqb2huLmpvaGFuc2VuQGNhbm9uaWNhbC5jb20+wsF3BBMBCgAhBQJOjRdaAhsDBQsJ
 CAcDBRUKCQgLBRYCAwEAAh4BAheAAAoJEAUvNnAY1cPYi0wP/2PJtzzt0zi4AeTrI0w3Rj8E
 Waa1NZWw4GGo6ehviLfwGsM7YLWFAI8JB7gsuzX/im16i9C3wHYXKs9WPCDuNlMc0rvivqUI
 JXHHfK7UHtT0+jhVORyyVVvX+qZa7HxdZw3jK+ROqUv4bGnImf31ll99clzo6HpOY59soa8y
 66/lqtIgDckcUt/1ou9m0DWKwlSvulL1qmD25NQZSnvB9XRZPpPd4bea1RTa6nklXjznQvTm
 MdLq5aJ79j7J8k5uLKvE3/pmpbkaieEsGr+azNxXm8FPcENV7dG8Xpd0z06E+fX5jzXHnj69
 DXXc3yIvAXsYZrXhnIhUA1kPQjQeNG9raT9GohFPMrK48fmmSVwodU8QUyY7MxP4U6jE2O9L
 7v7AbYowNgSYc+vU8kFlJl4fMrX219qU8ymkXGL6zJgtqA3SYHskdDBjtytS44OHJyrrRhXP
 W1oTKC7di/bb8jUQIYe8ocbrBz3SjjcL96UcQJecSHu0qmUNykgL44KYzEoeFHjr5dxm+DDg
 OBvtxrzd5BHcIbz0u9ClbYssoQQEOPuFmGQtuSQ9FmbfDwljjhrDxW2DFZ2dIQwIvEsg42Hq
 5nv/8NhW1whowliR5tpm0Z0KnQiBRlvbj9V29kJhs7rYeT/dWjWdfAdQSzfoP+/VtPRFkWLr
 0uCwJw5zHiBgzsFNBE5mrPoBEACirDqSQGFbIzV++BqYBWN5nqcoR+dFZuQL3gvUSwku6ndZ
 vZfQAE04dKRtIPikC4La0oX8QYG3kI/tB1UpEZxDMB3pvZzUh3L1EvDrDiCL6ef93U+bWSRi
 GRKLnNZoiDSblFBST4SXzOR/m1wT/U3Rnk4rYmGPAW7ltfRrSXhwUZZVARyJUwMpG3EyMS2T
 dLEVqWbpl1DamnbzbZyWerjNn2Za7V3bBrGLP5vkhrjB4NhrufjVRFwERRskCCeJwmQm0JPD
 IjEhbYqdXI6uO+RDMgG9o/QV0/a+9mg8x2UIjM6UiQ8uDETQha55Nd4EmE2zTWlvxsuqZMgy
 W7gu8EQsD+96JqOPmzzLnjYf9oex8F/gxBSEfE78FlXuHTopJR8hpjs6ACAq4Y0HdSJohRLn
 5r2CcQ5AsPEpHL9rtDW/1L42/H7uPyIfeORAmHFPpkGFkZHHSCQfdP4XSc0Obk1olSxqzCAm
 uoVmRQZ3YyubWqcrBeIC3xIhwQ12rfdHQoopELzReDCPwmffS9ctIb407UYfRQxwDEzDL+m+
 TotTkkaNlHvcnlQtWEfgwtsOCAPeY9qIbz5+i1OslQ+qqGD2HJQQ+lgbuyq3vhefv34IRlyM
 sfPKXq8AUTZbSTGUu1C1RlQc7fpp8W/yoak7dmo++MFS5q1cXq29RALB/cfpcwARAQABwsFf
 BBgBCgAJBQJOZqz6AhsMAAoJEAUvNnAY1cPYP9cP/R10z/hqLVv5OXWPOcpqNfeQb4x4Rh4j
 h/jS9yjes4uudEYU5xvLJ9UXr0wp6mJ7g7CgjWNxNTQAN5ydtacM0emvRJzPEEyujduesuGy
 a+O6dNgi+ywFm0HhpUmO4sgs9SWeEWprt9tWrRlCNuJX+u3aMEQ12b2lslnoaOelghwBs8IJ
 r998vj9JBFJgdeiEaKJLjLmMFOYrmW197As7DTZ+R7Ef4gkWusYFcNKDqfZKDGef740Xfh9d
 yb2mJrDeYqwgKb7SF02Hhp8ZnohZXw8ba16ihUOnh1iKH77Ff9dLzMEJzU73DifOU/aArOWp
 JZuGJamJ9EkEVrha0B4lN1dh3fuP8EjhFZaGfLDtoA80aPffK0Yc1R/pGjb+O2Pi0XXL9AVe
 qMkb/AaOl21F9u1SOosciy98800mr/3nynvid0AKJ2VZIfOP46nboqlsWebA07SmyJSyeG8c
 XA87+8BuXdGxHn7RGj6G+zZwSZC6/2v9sOUJ+nOna3dwr6uHFSqKw7HwNl/PUGeRqgJEVu++
 +T7sv9+iY+e0Y+SolyJgTxMYeRnDWE6S77g6gzYYHmcQOWP7ZMX+MtD4SKlf0+Q8li/F9GUL
 p0rw8op9f0p1+YAhyAd+dXWNKf7zIfZ2ME+0qKpbQnr1oizLHuJX/Telo8KMmHter28DPJ03 lT9Q
Organization: Canonical
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Linus,

This is the current set of outstanding bug fixes that have passed,
merge, build, and regression testing.

There are a couple fixes that I had to drop due to regressions that
need further work and will have to come in a later request. The full
break down of the included fixes is in the tag message below.


thanks
- john


The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

   git://git.kernel.org/pub/scm/linux/kernel/git/jj/linux-apparmor tags/apparmor-pr-2026-12-28

for you to fetch changes up to 502f7067120893dcbebbc181dd0ae3439c98520f:

   apparmor: fix use-after-free in find_attach() after the xattr check (2026-12-28 04:12:47 -0800)

----------------------------------------------------------------
* Maintenance
   - update MAINTAINERS file for new mailing list address

* Bug fixes
   - don't take chroot root refs in d_namespace_path()
   - fix double d_instantiate() in ns_mkdir_op()
   - check admin rights on the parent ns in ns mkdir/rmdir
   - fix NULL dentry deref in policy_get_link()
   - fix out-of-bounds read of xmatch perms during exec attachment
   - fix out-of-bounds read in unix socket address audit
   - fix use-after-free in find_attach() after the xattr check
   - honor the configured debug message default
   - don't sleep in unix peer checks for path sockets
   - keep the onexec stack flag out of the change_hat token
   - fix capability chunk walk in aa_profile_capget()
   - require root ns admin to write global params and sysctls
   - set xattr_count only after the xattrs array is allocated
   - fix label replacement compiled out of __label_insert()
   - return 0 from unpack_tag_headers() on success
   - refuse loads into and namespaces under a removed namespace
   - make unpacked rename and attach strings owned copies
   - update the labelset of a policy ns when it is destroyed

----------------------------------------------------------------
Andrew Kroh (1):
       apparmor: fix label replacement compiled out of __label_insert()

Arun Iyengar (2):
       apparmor: don't sleep in unix peer checks for path sockets
       apparmor: don't take chroot root refs in d_namespace_path()

Cong Nguyen (2):
       apparmor: set xattr_count only after the xattrs array is allocated
       apparmor: return 0 from unpack_tag_headers() on success

Fabrice Derepas (3):
       apparmor: keep the onexec stack flag out of the change_hat token
       apparmor: check admin rights on the parent ns in ns mkdir/rmdir
       apparmor: require root ns admin to write global params and sysctls

Henry Martin (2):
       apparmor: fix out-of-bounds read of xmatch perms during exec attachment
       apparmor: fix out-of-bounds read in unix socket address audit

John Johansen (1):
       apparmor: update MAINTAINERS file for new mailing list address

JongHyuk Kim(MalHyuk) (1):
       apparmor: fix use-after-free in find_attach() after the xattr check

Pengpeng Hou (1):
       apparmor: honor the configured debug message default

Pierre-Elliott Bécue (1):
       apparmor: update the labelset of a policy ns when it is destroyed

Qihang (1):
       apparmor: make unpacked rename and attach strings owned copies

Ran Hongyun (1):
       apparmor: fix double d_instantiate() in ns_mkdir_op()

Xu Chen (1):
       apparmor: fix capability chunk walk in aa_profile_capget()

Yihan Yang (1):
       apparmor: fix NULL dentry deref in policy_get_link()

Zhenwen Liang (1):
       apparmor: refuse loads into and namespaces under a removed namespace

  MAINTAINERS                           |  2 +-
  security/apparmor/af_unix.c           | 19 +++++++++--------
  security/apparmor/apparmorfs.c        | 39 ++++++++++++++++++++++++++---------
  security/apparmor/capability.c        |  8 +++----
  security/apparmor/domain.c            | 35 ++++++++++++++++++++++++++++---
  security/apparmor/file.c              |  5 +++--
  security/apparmor/include/file.h      |  3 ++-
  security/apparmor/include/policy_ns.h | 11 ++++++++++
  security/apparmor/include/task.h      |  4 ++++
  security/apparmor/label.c             |  5 ++++-
  security/apparmor/lsm.c               | 28 +++++++++++++------------
  security/apparmor/net.c               |  3 ++-
  security/apparmor/path.c              | 11 ++++++++--
  security/apparmor/policy.c            |  8 +++++++
  security/apparmor/policy_ns.c         | 10 +++++++++
  security/apparmor/policy_unpack.c     | 20 ++++++++++++++----
  security/apparmor/task.c              |  3 ++-
  17 files changed, 162 insertions(+), 52 deletions(-)
