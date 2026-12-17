Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501585;
	b=QzD7qbBEAWFP2amgm2E93+qFARiVHnOj5QGByrT9wE90klgv4M3mhi9KamK7E1pHLbzc
	 +pYPSwevwO61yAUZl2YQslhg0EsDgiyYitNRHv39Tgm9t+XYnkbtV6CvlaiJGoRq7O3US
	 O26XDYAFpo377VLg9QKhGVt+yVhhPblkdcLwhdPby0KPdGCj63pxCtVRtfUCb7Tj9WMUL
	 CcQY3tIrTu47E8c4r+kWSXmr0QHs1qsg7qFRkvFauxzMXswAyyzyHW5Ynz+n1VgOBG+0T
	 SKAyeKJi90K/h5VxPUHGSVofus+O23qGq+dAGDwQIU+fbkyM/8Z5MOlkELveRQwYuaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=6ZPzJ3UrL+h8a4yrKU3Zm5KQWk5zZ0tzfrF6tsp1PtE=;
	b=AurhNjHpsyppURETn//3dkeflbq9QpkqsIMf8XBi+zIFt8qNyKo27SktBRxpUWhA+Ro6
	 6Mcnvn+F1PRwqKFi9ggAFgDVXS5LGzDMfUz1qNWMIiUw7ECVCaIcdhxr6nJqHO+FRi/D9
	 MaJdfQZ/9Evgd1TxMwtIMIaJnnaPeWkv79/SPj2QIeQUUVDa3lqz84cux+ABcl/233nef
	 uUah5XMphYexzkkJjXzSbga9HqQ2UfWbEntSj9CMGvfu/yRdzwoGaLx5KxUwX5Ocqqbj4
	 eDCBWaenvNZq2ZGybPdpX17d4Q89aoL66wqYQO0pWTPJeCtkQmQlPKPLFLF+4IquSvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WHL7qJ5S;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB39606A32D
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 09:59:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDB39606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WHL7qJ5S
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ec72108a00so181823f8f.2
        for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 01:59:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501583; x=1798106383; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6ZPzJ3UrL+h8a4yrKU3Zm5KQWk5zZ0tzfrF6tsp1PtE=;
        b=WHL7qJ5SLlnRTcHz4sGl84lMGJZPbqc+KoSj4fHZdS+V180frdhI/HVeE79q9LrhoT
         mIT93cR+YlyKcgSVZIeTSsfOFWmBorLP4hLKTgSdACY/i6HV5vZwqXuN+3ki2vE0jtLz
         +nx3hkYUiU+Qjjk4fIvmKuDKKnHemAyCI7kWxcl1MF0PlWpBE1bPvpVYSSz0iuXUF21y
         PmaalN+bGGmj9jjQsrw5Aw8eB+tS3I7NiO/PUJY/LVmcoh/6G/CKLVEzEHgENePFSOQi
         RMWuS1ZuP7E2J49qxRwryiMB2zOlXzdHotIpi3cLwck327Ek44/oxvo9cZGrA9Vm+/9Y
         jTYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501583; x=1798106383;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6ZPzJ3UrL+h8a4yrKU3Zm5KQWk5zZ0tzfrF6tsp1PtE=;
        b=iCp4pRECbjNaIRle3XFal2nyC9kQTdEo+xrB7be+Vi5ioDWjetBb3+TJ7nzE5XVqJh
         H6Qr1fLX+xqkweJNPOaCos+BfZ3YPWFR+ljWr6tQZ5SoZTMJ2vwozLlpjfKQx5d8nqZE
         cmhD2Gu+DlOTSbMygIgYb3EhJqSXCLK1e5M+4WeCMSoiraCRImqETTecsMG895tTruyU
         PM0YjrkCM2Htwfu1ulat208W4aW1B/9RRrpN2ZTzyGk6DeCICMl21keGHqmvn6TUoYak
         xpyVejkMn/wbLiIuO9KXMwVtBXuDvs+aVSkPyAxkK0TJsKlU1CQPPhr9ia4ruSk3RcS0
         8USg==
X-Forwarded-Encrypted: i=1; AL+hErFPrwEBjhRPsKWhWG6lLeFm3TzhGamXkAIgBIgHWsIkD3MJ6hF2emmtX4S1zslDXAoaMl7lmkReLlgVZ1qI96e0lHi2LXU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsPMZsV/XErXmcBdOyjHYv72GOlGaTTuJGgxEqq57WHadWxlb6
	MyPUbtivgfRU0Fc+R/gZ/DV8M3cWE3MMwxjxtnzuDowEcadqrL2uM/fY
X-Gm-Gg: AZFdTZczFSANdVbR4JUzW5zMVPS7blvy6yIMS+gu5Yx0MsEnF2sOhkCXKqfa5HpIAIr
	IwTcKj/FV6srfsJokKyQt3CCGdElUJ4SSt4gSpScx8Ju9PsVZbhzFRiCzRlA5HaHM77ER6cHLWr
	/ImQjTsxRstrQXZi5CQg+zYixb8BTRoAKo6jqirp3b6Lvylrq1cglvsO24MK/hPUEd3REhhrtOE
	0dLn7bNceghuAAvJWyvoOWwzxkJXF0n3G/2Qn2EMCiZHy8DVE0yyARlCe3ORqdh9BZdwVNtYLKX
	FvW4a5fkKdX+p2kTwDppfYECG+NUklRSSfRGaq6v1NCR5itn6NVsnnDkQvLE/gTB/JzAlAWeJl3
	I30AfM4kaz8yV5EoQQIkPwB/fmIUbm49MnBl7XpRSDzOTe0Sv5hX9u2iw3V7TmRoa9+PQl3A5Mb
	7Dl8KyMVhy3nYMN2+lJpOOVxXRQw7ud7skfFx2IBItJFuz4uhqKEhm6pcIiwejiHtiT9vD/hISW
	OddYpPbB2N9CyBSJeM8FOu0uhX7uBiIUV+uMRcg/btol8aLvtACfv3eJIdXKyUxuO9+yHx3wTHf
	JQYjNLtcoMpciOB+0hrEkKXDuOiWcGlz81hJXetuVfiJhgtJP+CDDGbKbbvmnvjJwfCwKVVoChc
	=
X-Received: by 2002:a05:6000:2282:b0:4ea:f3d1:4ec8 with SMTP id ffacd0b85a97d-4ec1a883b5cmr2035259f8f.8.1797501582934;
        Thu, 17 Dec 2026 01:59:42 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb7a0f44a1sm6042165f8f.16.2026.12.17.01.59.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:59:42 -0800 (PST)
Date: Thu, 17 Dec 2026 10:59:41 +0100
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
Subject: Re: [PATCH v4 2/2] landlock: Document the access-control threat model
Message-ID: <20261217.10804448157d@gnoack.org>
References: <20261216104457.377718-1-mic@digikod.net>
 <20261216104457.377718-3-mic@digikod.net>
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
In-Reply-To: <20261216104457.377718-3-mic@digikod.net>

On Wed, Dec 16, 2026 at 11:44:55AM +0100, Mickaël Salaün wrote:
> Landlock restricts a task's ambient rights, as described in the original
> submission [1].  An enforcement report needs to distinguish a missing
> check from use of authority already granted or an operation that the
> policy never restricted.  The general kernel threat model does not
> describe that boundary for a Landlock domain.
> 
> TCP and MPTCP illustrate why this distinction matters.  The TCP rights
> apply to TCP sockets, not MPTCP sockets, even when an MPTCP socket
> communicates with a plain TCP peer.  Extending the TCP rights to MPTCP
> could turn operations allowed under existing policies into denials.
> Separate rights let Landlock extend coverage incrementally without
> changing what those policies restrict.
> 
> Document how to identify the applicable restriction and subject.  A
> missing check on one operation differs in impact from losing an
> inherited domain, and other mechanisms may still deny the operation.
> Link to the userspace guide for file descriptor rights and credential
> selection.  Retitle the document to reflect its focus on Landlock's
> security design.
> 
> Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Cc: Günther Noack <gnoack@google.com>
> Cc: Jonathan Corbet <corbet@lwn.net>
> Cc: Leon Romanovsky <leon@kernel.org>
> Cc: Paul Moore <paul@paul-moore.com>
> Cc: Shuah Khan <skhan@linuxfoundation.org>
> Cc: Willy Tarreau <w@1wt.eu>
> Link: https://lore.kernel.org/r/20210422154123.13086-1-mic@digikod.net [1]
> Closes: https://github.com/landlock-lsm/linux/issues/64
> Signed-off-by: Mickaël Salaün <mic@digikod.net>
> ---
> 
> Changes since v3:
> https://patch.msgid.link/20261207202349.2805999-3-mic@digikod.net
> - Explain the layer checks in terms of an attempted operation, and
>   distinguish rights on an open file from credentials for a new open.
> - Name TCP Fast Open, clarify the report categories, and point feature
>   requesters to the mailing-list archive as well as the issue tracker.
> 
> Changes since v1:
> https://patch.msgid.link/20260707210336.2060040-1-mic@digikod.net
> - Classify the documented operation rather than its effect alone, and
>   cover loss of restrictions without an explicit domain transition
>   (pointed out by Noack).  Distinguish intentional TSYNC policy
>   replacement from such loss.
> - Classify a missed check as under-enforcement even if another mechanism
>   denies the operation.
> - Describe per-category permissions alongside access rights and scopes.
> - Make the TCP example hinge on the socket protocol, and explain why
>   separate MPTCP rights would preserve existing TCP policies.
> - Distinguish an open file from a new open relative to a directory FD
>   (suggested by Noack).  Refer to the userspace guide for file
>   descriptor rights and io_uring delegation.
> - Clarify that userspace chooses best-effort fallback; the kernel
>   rejects unknown handled rights.
> - Keep impact brief and drop the sandbox-construction guidance and
>   duplicated limitations and logging details.
> ---
>  Documentation/security/landlock.rst      | 104 ++++++++++++++++++++++-
>  Documentation/userspace-api/landlock.rst |   4 +
>  2 files changed, 104 insertions(+), 4 deletions(-)
> 
> diff --git a/Documentation/security/landlock.rst b/Documentation/security/landlock.rst
> index 98c2e7139e8d..8226bd0e77b6 100644
> --- a/Documentation/security/landlock.rst
> +++ b/Documentation/security/landlock.rst
> @@ -3,12 +3,12 @@
>  .. Copyright © 2019-2020 ANSSI
>  .. Copyright © 2026 Cloudflare, Inc.
>  
> -==================================
> -Landlock LSM: kernel documentation
> -==================================
> +=========================
> +Landlock: Security design
> +=========================
>  
>  :Author: Mickaël Salaün
> -:Date: November 2026
> +:Date: December 2026
>  
>  Landlock's goal is to create scoped access-control (i.e. sandboxing).  To
>  harden a whole system, this feature should be available to any process,
> @@ -29,6 +29,102 @@ constraints can be added.
>  User space documentation can be found here:
>  Documentation/userspace-api/landlock.rst.
>  
> +Threat model
> +============
> +
> +This section concerns policy enforcement.  Vulnerabilities in Landlock's
> +implementation, like those in other kernel code, are also subject to
> +Documentation/process/threat-model.rst.
> +
> +What Landlock protects
> +----------------------
> +
> +A Landlock domain is the policy enforced on a thread.  It is attached to the
> +thread's credentials, inherited by its children and preserved across
> +:manpage:`execve(2)`.  Each enforced ruleset adds a layer.  A Landlock domain
> +allows an operation only if every layer allows it.  A thread cannot regain
> +access by enforcing another ruleset on itself.
> +
> +* A layer declares which access rights and permissions it handles.  Rules
> +  grant exceptions to these restrictions, for example to open files beneath a
> +  directory or to exercise a particular Linux capability.  Where a rule grant
> +  is required, at least one applicable rule in the layer must grant each
> +  handled right or permission the operation needs.  Some controls also allow
> +  access without a rule, for example through a domain-scope exception.
> +* A layer can scope an outgoing interaction.  For example, it can restrict
> +  signals sent to other processes to recipients in the domain it creates or in
> +  descendant domains.
> +* Some restrictions are implicit.  For example, a sandboxed tracer thread can
> +  only establish a tracing relationship with a target thread in the same or
> +  a descendant domain, regardless of the rights its rulesets handle.
> +
> +Threads of one process share an address space and are not security boundaries.
> +A successful sys_landlock_restrict_self() call with
> +``LANDLOCK_RESTRICT_SELF_TSYNC`` replaces the sibling threads' policies with
> +the caller's resulting Landlock policy rather than adding a layer to theirs.
> +
> +Authority already held
> +----------------------
> +
> +Adding a layer does not revoke rights already attached to an open file.
> +Those rights stay with the open file when its descriptor is inherited or
> +passed to another process, even one in a less restricted domain (see
> +:ref:`landlock-fd-rights`).
> +
> +Opening another file relative to a directory descriptor is a new access.
> +The descriptor identifies where to start lookup, not which files the task may
> +open.
> +
> +Landlock can restrict a caller's connections to a service's socket, but work
> +performed under the service's own credentials is subject to the service's
> +policy, not the caller's.
> +
> +Asynchronous work can use credentials, including a Landlock domain, different
> +from those of the submitting thread.  For example, an io_uring file open can
> +use a registered personality's saved credentials (see
> +:ref:`landlock-io-uring-credentials`).
> +
> +Classifying a report
> +--------------------
> +
> +Identify the documented operation and the Landlock restrictions that should
> +have applied to it, including which credentials should have governed it.
> +Consult :ref:`userspace-api/landlock:Kernel interface` for the scope of each
> +control.  A Landlock restriction applies to the operation it covers regardless
> +of which system call performs it.  For example, the TCP connect right covers
> +connecting a TCP socket through :manpage:`connect(2)` or as part of TCP Fast
> +Open.  It does not cover connecting an MPTCP socket.
> +
> +Classify the report by what Landlock was expected to enforce:
> +
> +* **Under-enforcement:** Landlock fails to enforce an applicable restriction,
> +  even if another mechanism ultimately denies the operation.  Unexpected loss
> +  of an inherited restriction is also a security bug, even without an explicit
> +  domain transition.  The sibling synchronization described above is
> +  intentional.  Holding a capability does not exempt a task from an applicable
> +  Landlock restriction.
> +* **Over-enforcement:** Landlock denies more than its contract requires.  This
> +  is a compatibility bug, not a bypass.  An intentional implicit denial is
> +  not over-enforcement.
> +* **No Landlock enforcement bug:** The active policy may permit the operation
> +  or leave it unrestricted.  An operation outside Landlock's documented
> +  coverage for the running ABI and kernel configuration is a coverage
> +  limitation.  Best-effort sandboxing is a userspace choice: the kernel
> +  rejects unknown handled rights (see
> +  :ref:`userspace-api/landlock:Compatibility`).
> +
> +For an enforcement bug, distinguish a missed check for one right from loss of
> +an entire domain; other access controls, including DAC and other LSMs, still
> +apply.  Follow Documentation/process/security-bugs.rst for security reports
> +and Documentation/admin-guide/reporting-issues.rst for ordinary bugs.
> +
> +Before filing a feature request for an operation Landlock cannot currently
> +restrict, check :ref:`userspace-api/landlock:Current limitations` and look for
> +duplicates in the
> +`Landlock issue tracker <https://github.com/landlock-lsm/linux/issues>`_ and
> +the `Linux Security Module mailing-list archive
> +<https://lore.kernel.org/linux-security-module/>`_.
> +
>  Guiding principles for safe access controls
>  ===========================================
>  
> diff --git a/Documentation/userspace-api/landlock.rst b/Documentation/userspace-api/landlock.rst
> index 9afac00fdabe..6931bb64c43c 100644
> --- a/Documentation/userspace-api/landlock.rst
> +++ b/Documentation/userspace-api/landlock.rst
> @@ -677,6 +677,8 @@ for writing, sidestepping the ``LANDLOCK_ACCESS_FS_TRUNCATE`` right.
>  
>  The truncate right is associated with the opened file (see below).
>  
> +.. _landlock-fd-rights:
> +
>  Rights associated with file descriptors
>  ---------------------------------------
>  
> @@ -696,6 +698,8 @@ both before and after the enforcement.  It is also possible to pass such file
>  descriptors between processes, keeping their Landlock properties, even when some
>  of the involved processes do not have an enforced Landlock ruleset.
>  
> +.. _landlock-io-uring-credentials:
> +
>  Sharing io_uring rings
>  ----------------------
>  
> -- 
> 2.56.1
> 

Reviewed-by: Günther Noack <gnoack3000@gmail.com>

Thank you, this is very good now! :) A late patch for this release,
but only documentation, and it will be useful to have it documented
clearly!

–Günther

P.S.: Note taken about sys_foo() becoming a cross-reference in the
.rst documentation, I had not realized.  Better to reference our own
syscall docs within kernel documentation.
