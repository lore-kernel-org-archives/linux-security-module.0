Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968504;
	b=fj0Viv1PZq5kw255s9Z9YJOGYFOoEQiyyiZJ+7yyARC+q1IituQFMLr7NRuJPGr1W9GK
	 0zPaxzK+8bY91Mm3Ir7cNp3VUspQnOlHH4w+ozCPmDnjGM7jg80iEVWLwuG3Kcl7PdaWu
	 dbLPiHKtZ7Iycf1FcYdzs7Ap/Ko06x4mWJ57KNwsN/H+cZ9izrgbRBYgbMosiLfpnYbFc
	 aqcc13Xzfk9lOANoLtbbvYH+zx4aG47x65JJ4edcuooHQLcuKpR0pThFnsu4ODfBnXyI1
	 LRmE3JtX30dWrGmVKZINlhgtxo8UwKURXd8xlZLELTvdvdAOfRqt82zPFcVsM03FIEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=WLtvnijIfH6XiAq1RANCJDs4sg5kh/kJUg5PKDkjgus=;
	b=Vei9YL+eecmxjj0oXXguIkXoa/CXydMkdzvpgWpWwvTOYx6VZSA/N3a3BOkhIPyLk9HF
	 5yhLdBPGTSa6GbQnIUngn7Z6V9KN9cwu7eUwE2IrNnWHZs1KcalPQW9Y6hMQY7VTlzV/Z
	 zNEr0asHMexOZkuLffqhMDBQvvdlB2ZfhxwD8D/p5KlVgO5nY9vmllRhum0bKjFVFZWC/
	 3TO1n44TdvEd0sEJtk1LZ+RAEPWgnMwV5u69aMyHukTR3pvTwS/pZx1YbFltOzjolcgzQ
	 67HiEMolWmww7NQ+CzFeqfGdIPI/nVnVPOLbO8FDzJyuaE9InAU67znSdFHCBXbPmxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TI8y4YPR;
	arc=none smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D04606A31A
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 19:41:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83D04606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TI8y4YPR
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-681fc99628bso1049645d50.1
        for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 11:41:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797968502; x=1798573302; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WLtvnijIfH6XiAq1RANCJDs4sg5kh/kJUg5PKDkjgus=;
        b=TI8y4YPRL+AS/o4lR5aiIh5NMk2tBJ1Y71lffb4npg8y9h4hL6XaS+wIFcDcDdJkea
         Rjc7uuftzMOmtf4CHiyWSTYTp6E81133n3ZorcA6xZ7NLfX3xfeLLJ7Fn7TI3JoydcCV
         VYXkLRa13tcC9ENI9EJEvPvmA46JjwJoNaAzC/ZfqkrIOdzyY9lH8OCplJzPE8XJP+jB
         30/U6zL3+lsS72+kolUFoKUGokzChw77pZvrEUv9qtqY9QPRNGOX5MR8J/PU3tXn2UDN
         9AB2zhlyel0sVAz6OmaOZZt/xjnVDBreycZVBhuoGOY0Hksx/9tWIxJ46m/ZgKOFib5Z
         2PEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797968502; x=1798573302;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WLtvnijIfH6XiAq1RANCJDs4sg5kh/kJUg5PKDkjgus=;
        b=GerxJQSL74VnJcw+fcea/MPmhM+PhLrtc5jq/RLF8LfiwvD5eidXPgcw/PA4r9sXfb
         FT0Lt4lec/SkCJ4526bUJLVMbaNzzHG/ZNnHkjpd889na5LWcAz1nrXGzadqJx5lEumj
         g7L9jTOrunB8Y/F+E/sJF4JIKdQJY0jT601RvkQZj7vqlK/l1xnrugy9ZSd44E9NJ/eP
         A9iytsQuSfP7b51n5yMaQL5yczRwQuDqfck2DO74ndd9anY42RTNFC7gCcoyf5P/mZFt
         4uxP9gDSVYAFLPRp/c/3zCX81daM8wULX09UkcA2dXYI5XTrWZ/gFXFSR326OCec0CCW
         nuwg==
X-Forwarded-Encrypted: i=1; AL+hErEn1xMK3fZwGNhK1V2SC4g4Lno7Kyn9fA/8nK2SGNY3+/lN3BiZX6rHR0ODXfn0B5nzZtVE2dB6tkGAbddahaXIMKYnW/w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaUN7SotvjvcPTxOiLBifFfWYk+zG8gmiGCXqaFul2weyvlZSe
	1sVZ4mA60gpMeG+YM9d50nCenP15cl+38X9u/YrVNcibkn1JX1qdLLKK
X-Gm-Gg: AZFdTZdlVWMAiWypkWxWbEifIwH3SWKK9d8yE2CQvLUAr9+txbLwPkYDs7xOpx7x9Kq
	p8gAfJcN/lSlvO6J/XvmajP1BbUadK9T60JZkoe5Ki4ZNYLy17r8d7tfjkjN3FeK5krCbU6G2I3
	QqCpdFUXi1R0BtKSDEYqw55WS+KQI7vVi0MLT+jUqeqVjl76gHHnGDzjESJJtKa7ywxpHYdHgAg
	JJT76fdcE6h0eQRM13bOkufp9d0AboL6QaeRhTFXvMueUEmeueYqeeHoYNaEjMqMKhpRpfJPLgl
	b4ZS/8y1aJZtZN3awF1rTwOBuyjCFGAm4CyGY8bKPIvxZRz2D5QJkp6f6DAH01pWYebRvJe8xBt
	8M05q3X89bDzN91op4u6uAto1O0oXYpx/ibo8gl3olUPogfkRXieyMBkShV+MxQM33l/n7GiSCG
	8P4gnjLk/Q2wRMhFmk2tw2EeFQGgEEHVq5v4HmKAM8ANRXS0VIHwhiIuowFCshi/zI9EQpHyWTE
	dv0g/a+3bNNyGKA8lL0rPElRw7L7Ze8+/ITQiAIzcbBKFSbPTMVaROD0FWnxjymoGIaoSXX6V0D
	qGtwPtvqkw34Te6akYX9bl0mjfYPmLdgpsGHW/PJAzZuZVvJV0Nyfkc=
X-Received: by 2002:a05:690e:4582:10b0:67d:c046:4f83 with SMTP id 956f58d0204a3-6820eb3e9f2mr847645d50.30.1797968502135;
        Tue, 22 Dec 2026 11:41:42 -0800 (PST)
Received: from suesslenovo ([24.176.128.175])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681dd43f7b6sm4064541d50.18.2026.12.22.11.41.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:41:41 -0800 (PST)
Date: Tue, 22 Dec 2026 14:41:41 -0500
From: Justin Suess <utilityemal77@gmail.com>
To: Tingmao Wang <m@maowtm.org>
Cc: =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
	=?utf-8?Q?G=C3=BCnther?= Noack <gnoack3000@gmail.com>, linux-security-module@vger.kernel.org
Subject: Re: [RFC PATCH v1 04/19] landlock: Implement uAPI for creating and
 committing to supervisor rulesets
Message-ID: <ayrNTx0deZ4305og@suesslenovo>
References: <20261221145202.843816-1-m@maowtm.org>
 <20261221145202.843816-5-m@maowtm.org>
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
In-Reply-To: <20261221145202.843816-5-m@maowtm.org>

On Mon, Dec 21, 2026 at 02:51:38PM +0000, Tingmao Wang wrote:
> Add an extra landlock_create_ruleset flag LANDLOCK_CREATE_RULESET_SUPERVISOR
> for creating supervisor rulesets.  Such rulesets can't be used with
> landlock_restrict_self(), but can store rules by calling landlock_add_rule().
> 
> Two ioctls are introduced on supervisor rulesets:
> - LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET: Create a supervisee ruleset tied
>   to a given supervisor ruleset.  Supervisee rulesets can be used with
>   landlock_restrict_self() normally, and can hold its own set of rules.
> - LANDLOCK_IOCTL_COMMIT: Commit the "working set" of supervisor rules into
>   the live, effective supervisor ruleset.
> 
Why "GET"? Shouldn't it be "CREATE"?
> Bump ABI version to 13.
> 
> FMODE_CAN_{READ,WRITE} is used for consistency with existing code, but
> otherwise it's the same as FMODE_{READ,WRITE} thanks to the dummy
> read/write handlers.
> 
> Signed-off-by: Tingmao Wang <m@maowtm.org>
> ---
> 
> In the previous RFC [1], the commit operation is implemented as a
> landlock_add_rule() flag.  A call of it with an additional commit flag
> would both add the provided rule normally to the "working set", and also
> commit the entire "working set" of supervisor rules.  For this version, I
> have decided to go with a standalone ioctl for commit.  This has some benefits:
> 
> - It naturally allows committing without also adding a rule, without having
>   to invent some kind of "null" rule type.
> - Separating the two operations means that errors are clearly attributed to
>   either rule addition or commit, and even though both are idempotent
>   operations, it might still be useful to avoid duplicating the rule
>   addition when commit fails.  Also, when a commit operation fails, the
>   rule addition operation still succeed, and we would not roll back the
>   rule addition even when the overall landlock_add_rule() syscall fails
>   (due to a commit error), which makes the semantic a bit weird.
> 
> [1]: https://lore.kernel.org/all/6981cdab-dcff-47fc-a236-1890f9bc9c55@maowtm.org/
> 
>  Documentation/security/landlock.rst           |  26 ++-
>  .../userspace-api/ioctl/ioctl-number.rst      |   1 +
>  Documentation/userspace-api/landlock.rst      |  77 ++++++
>  include/uapi/linux/landlock.h                 |  80 +++++++
>  security/landlock/syscalls.c                  | 219 ++++++++++++++++--
>  tools/testing/selftests/landlock/base_test.c  |   4 +-
>  6 files changed, 373 insertions(+), 34 deletions(-)
> 
> diff --git a/Documentation/security/landlock.rst b/Documentation/security/landlock.rst
> index 8226bd0e77b6..4895134b063d 100644
> --- a/Documentation/security/landlock.rst
> +++ b/Documentation/security/landlock.rst
> @@ -428,14 +428,14 @@ Process credential
>  Ruleset and domain
>  ------------------
>  
> -A domain is a read-only ruleset tied to a set of subjects (i.e. tasks'
> -credentials).  Each time a ruleset is enforced on a task, the current domain is
> -duplicated and the ruleset is imported as a new layer of rules in the new
> -domain.  Indeed, once in a domain, each rule is tied to a layer level.  To
> -grant access to an object, at least one rule of each layer must allow the
> -requested action on the object.  A task can then only transit to a new domain
> -that is the intersection of the constraints from the current domain and those
> -of a ruleset provided by the task.
> +A domain is a read-only (except where a supervisor ruleset is used, see below)
> +ruleset tied to a set of subjects (i.e. tasks' credentials).  Each time a
> +ruleset is enforced on a task, the current domain is duplicated and the ruleset
> +is imported as a new layer of rules in the new domain.  Indeed, once in a
> +domain, each rule is tied to a layer level.  To grant access to an object, at
> +least one rule of each layer must allow the requested action on the object.  A
> +task can then only transit to a new domain that is the intersection of the
> +constraints from the current domain and those of a ruleset provided by the task.
>  
>  The definition of a subject is implicit for a task sandboxing itself, which
>  makes the reasoning much easier and helps avoid pitfalls.
> @@ -481,6 +481,16 @@ Trace events
>  See Documentation/trace/events-landlock.rst for trace event usage and format
>  details; the full event reference lives there and is not duplicated here.
>  
> +Supervisor
> +----------
> +
> +With a supervisor ruleset, it is possible to dynamically update the access
> +rules of sandboxed processes even after the domain is created (compiled
> +under ``CONFIG_SECURITY_LANDLOCK_SUPERVISE``).
> +
> +.. kernel-doc:: security/landlock/supervisor.h
> +    :identifiers:
> +
>  Additional documentation
>  ========================
>  
> diff --git a/Documentation/userspace-api/ioctl/ioctl-number.rst b/Documentation/userspace-api/ioctl/ioctl-number.rst
> index dbe462040999..620f7e0706c3 100644
> --- a/Documentation/userspace-api/ioctl/ioctl-number.rst
> +++ b/Documentation/userspace-api/ioctl/ioctl-number.rst
> @@ -173,6 +173,7 @@ Code  Seq#    Include File                                             Comments
>  'K'   all    linux/kd.h
>  'L'   00-1F  linux/loop.h                                              conflict!
>  'L'   10-1F  drivers/scsi/mpt3sas/mpt3sas_ctl.h                        conflict!
> +'L'   20-21  linux/landlock.h
With notifications planned, maybe you should reserve a bigger range?
>  'L'   E0-FF  linux/ppdd.h                                              encrypted disk device driver
>                                                                         <http://linux01.gwdg.de/~alatham/ppdd.html>
>  'M'   all    linux/soundcard.h                                         conflict!
> diff --git a/Documentation/userspace-api/landlock.rst b/Documentation/userspace-api/landlock.rst
> index 7edd54d48378..25c834f066d2 100644
> --- a/Documentation/userspace-api/landlock.rst
> +++ b/Documentation/userspace-api/landlock.rst
> @@ -412,6 +412,67 @@ which is a merger of their parent one (if any) with the new ruleset.
>  
>  Full working code can be found in `samples/landlock/sandboxer.c`_.
>  
> +Supervisor rulesets
> +-------------------
> +
> +Starting with ABI version 13, Landlock supports supervisor rulesets, which
> +allow a supervisor process to dynamically modify the rules affecting
> +sandboxed processes in a domain created by the supervisor.  This is useful
> +for implementing interactive sandboxing where the sandbox policy can be
> +updated at runtime.
> +
> +A supervisor ruleset is created with the
> +``LANDLOCK_CREATE_RULESET_SUPERVISOR`` flag:
> +
> +.. code-block:: c
> +
> +    supervisor_fd = landlock_create_ruleset(&ruleset_attr, sizeof(ruleset_attr),
> +                                            LANDLOCK_CREATE_RULESET_SUPERVISOR);
> +
> +Rules are added to the supervisor ruleset using ``landlock_add_rule()``,
> +and must be explicitly committed using the ``LANDLOCK_IOCTL_COMMIT`` ioctl.
> +Any number of rules (including zero) may be added before a commit
> +operation:
> +
> +.. code-block:: c
> +
> +    /* Add a rule, does not change the live policy */
> +    landlock_add_rule(supervisor_fd, LANDLOCK_RULE_PATH_BENEATH,
> +                      &path_beneath, 0);
> +
> +    /* Commit pending changes */
> +    ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0);
> +
> +A supervisee ruleset can be obtained from a supervisor ruleset using the
> +``LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET`` ioctl:
> +
> +.. code-block:: c
> +
> +    supervisee_fd = ioctl(supervisor_fd, LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 0);
> +
> +The supervisee ruleset is then enforced in the sandboxed process using
> +``landlock_restrict_self()``.  After enforcement, the supervisor process
> +can update the rules by adding new rules to the supervisor ruleset and
> +committing them with ``LANDLOCK_IOCTL_COMMIT``.  The committed rules will
> +automatically apply to all domains using that supervisor.
> +
> +.. warning::
> +
> +    The supervisor FD carries the ability to modify the restrictions for
> +    the supervised domains, therefore the supervisor should ensure this FD
> +    is not exposed to any untrusted code.  ``landlock_create_ruleset()``
> +    returns an ``O_CLOEXEC`` FD by default, so such an FD will disappear
> +    after an exec even if unclosed, but in any case, especially if
> +    untrusted code is executed without an exec, the child process should
> +    close the supervisor FD explicitly.
> +
> +Rules can also be added to the supervisee ruleset using
> +``landlock_add_rule()`` normally, and rules added this way are applied to
> +later ``landlock_restrict_self()`` calls.  These rules form the "static"
> +part of the domain and cannot be removed dynamically later.
> +
> +Full working code can be found in `samples/landlock/supervisor_sandboxer.c`_.
> +
>  Good practices
>  --------------
>  
> @@ -883,6 +944,12 @@ Enforcing a ruleset
>  .. kernel-doc:: security/landlock/syscalls.c
>      :identifiers: sys_landlock_restrict_self
>  
> +Supervisor operations
> +---------------------
> +
> +.. kernel-doc:: include/uapi/linux/landlock.h
> +    :doc: supervisor_ioctls
> +
>  Current limitations
>  ===================
>  
> @@ -1097,6 +1164,14 @@ reassociation (:manpage:`setns(2)`) by namespace type (see
>  :manpage:`namespaces(7)`).  Creation is covered even when it returns a file
>  descriptor without reassociating the caller.
>  
> +Supervisor rulesets (ABI < 13)
> +------------------------------
> +
> +Starting with the Landlock ABI version 13, it is possible to create
> +supervisor rulesets using the ``LANDLOCK_CREATE_RULESET_SUPERVISOR`` flag.
> +Supervisor rulesets enable dynamic modification of rules in a domain.  See
> +`Supervisor rulesets`_ for more details.
> +
>  .. _kernel_support:
>  
>  Kernel support
> @@ -1202,3 +1277,5 @@ Additional documentation
>  .. Links
>  .. _samples/landlock/sandboxer.c:
>     https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/tree/samples/landlock/sandboxer.c
> +.. _samples/landlock/supervisor_sandboxer.c:
> +   https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/tree/samples/landlock/supervisor_sandboxer.c
> diff --git a/include/uapi/linux/landlock.h b/include/uapi/linux/landlock.h
> index bab3f034a793..a21c83dbf598 100644
> --- a/include/uapi/linux/landlock.h
> +++ b/include/uapi/linux/landlock.h
> @@ -10,6 +10,7 @@
>  #ifndef _UAPI_LINUX_LANDLOCK_H
>  #define _UAPI_LINUX_LANDLOCK_H
>  
> +#include <linux/ioctl.h>
>  #include <linux/types.h>
>  
>  /**
> @@ -96,10 +97,25 @@ struct landlock_ruleset_attr {
>   *
>   * %LANDLOCK_CREATE_RULESET_ERRATA
>   *     Get a bitmask of fixed issues for the current Landlock ABI version.
> + *
> + * %LANDLOCK_CREATE_RULESET_SUPERVISOR
> + *     Create a supervisor ruleset.  A supervisor ruleset is used to create
> + *     mutable domains where a supervisor process can modify Landlock rules
> + *     in the domain even after it is applied to other processes.  The
> + *     returned file descriptor cannot be passed to
> + *     landlock_restrict_self() directly, but can be used to obtain a
> + *     supervisee ruleset via the %LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET
> + *     ioctl, which can then be passed to landlock_restrict_self().
> + *     Rules added to the supervisor ruleset take effect only after they
> + *     are committed with the %LANDLOCK_IOCTL_COMMIT ioctl.
> + *
> + *     Applications should be careful not to expose the resulting
> + *     supervisor FD to untrusted code.
>   */
>  /* clang-format off */
>  #define LANDLOCK_CREATE_RULESET_VERSION			(1U << 0)
>  #define LANDLOCK_CREATE_RULESET_ERRATA			(1U << 1)
> +#define LANDLOCK_CREATE_RULESET_SUPERVISOR		(1U << 2)
>  /* clang-format on */
>  
>  /**
> @@ -628,4 +644,68 @@ struct landlock_capability_attr {
>  #define LANDLOCK_PERMISSION_NAMESPACE_USE			(1ULL << 0)
>  #define LANDLOCK_PERMISSION_CAPABILITY_USE			(1ULL << 1)
>  
> +/**
> + * DOC: supervisor_ioctls
> + *
> + * Additional operations can be performed on supervisor ruleset FDs,
> + * acquired with ``LANDLOCK_CREATE_RULESET_SUPERVISOR``, using these
> + * IOCTLs:
> + *
> + * %LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET
> + *     Create a supervisee ruleset tied to a supervisor ruleset, and return
> + *     a file descriptor for it.  The supervisor ruleset must have been
> + *     created with %LANDLOCK_CREATE_RULESET_SUPERVISOR.  The returned
> + *     supervisee ruleset can be passed to
> + *     :manpage:`landlock_restrict_self(2)` to enforce it on the calling
> + *     thread.  The supervisor can then modify the supervisor ruleset and
> + *     commit changes using %LANDLOCK_IOCTL_COMMIT, which will affect all
> + *     domains using this supervisor.
> + *
> + *     Format:
> + *     ``int ioctl(int supervisor_fd, LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, unsigned long flags)``
> + *
> + *     Parameters:
> + *
> + *     - @supervisor_fd: File descriptor of the supervisor ruleset.
> + *     - @flags: Must be 0.
Should you say "reserved for future use, must be 0" instead if
notifications are planned? Otherwise you'd be be committing to something
that might not be the intention.
> + *
> + *     Return: A file descriptor for the newly created supervisee ruleset,
> + *     or -errno (-1 through libc ioctl wrapper with errno set) on failure:
> + *
> + *     - %EBADF: @supervisor_fd is not a valid file descriptor;
> + *     - %ENOTTY: @supervisor_fd is not a supervisor ruleset file descriptor;
> + *     - %EINVAL: @flags is not 0;
> + *     - %EPERM: @supervisor_fd has no read access;
> + *     - %ENOMEM: Out of memory;
> + *     - %EMFILE: The per-process limit on the number of open file
> + *       descriptors has been reached;
> + *     - %ENFILE: The system-wide limit on the total number of open files
> + *       has been reached.
Mega Nit: EMFILE/ENFILE come from anon_inode_getfd() rather than anything
specific to this new ioctl. 

Iiuc, these return codes can also can be produced from landlock_create_ruleset
for the same thing, which aren't documented either, so I'd just drop them
here or fix it in both to be consistent...
> + *
> + * %LANDLOCK_IOCTL_COMMIT
> + *     Commit pending changes made to a supervisor ruleset.  This
> + *     atomically makes the rules in this ruleset effective in all domains
> + *     using this supervisor.
> + *
> + *     Format:
> + *     ``int ioctl(int supervisor_fd, LANDLOCK_IOCTL_COMMIT, unsigned long flags)``
> + *
> + *     Parameters:
> + *
> + *     - @supervisor_fd: File descriptor of the supervisor ruleset;
> + *     - @flags: Must be 0.
> + *
> + *     Return: 0 on success, or -errno (-1 through libc ioctl wrapper with
> + *     errno set) on failure:
> + *
> + *     - %EBADF: @supervisor_fd is not a valid file descriptor;
> + *     - %ENOTTY: @supervisor_fd is not a supervisor ruleset file descriptor;
> + *     - %EINVAL: @flags is not 0;
> + *     - %EPERM: @supervisor_fd has no write access;
> + *     - %ENOMEM: Out of memory.
> + */
> +#define LANDLOCK_IOC_MAGIC			'L'
> +#define LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET	_IO(LANDLOCK_IOC_MAGIC, 0x20)
> +#define LANDLOCK_IOCTL_COMMIT			_IO(LANDLOCK_IOC_MAGIC, 0x21)
> +
>  #endif /* _UAPI_LINUX_LANDLOCK_H */
> diff --git a/security/landlock/syscalls.c b/security/landlock/syscalls.c
> index b626de558124..e37fcfc50f1b 100644
> --- a/security/landlock/syscalls.c
> +++ b/security/landlock/syscalls.c
> @@ -40,6 +40,7 @@
>  #include "ns.h"
>  #include "ruleset.h"
>  #include "setup.h"
> +#include "supervisor.h"
>  #include "tsync.h"
>  
>  #include <trace/events/landlock.h>
> @@ -182,6 +183,136 @@ static const struct file_operations ruleset_fops = {
>  	.write = fop_dummy_write,
>  };
>  
> +#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
> +
> +static long fop_supervisor_ioctl(struct file *filp, unsigned int cmd,
> +				 unsigned long arg);
> +
> +static const struct file_operations supervisor_ruleset_fops = {
> +	.release = fop_ruleset_release,
> +	.read = fop_dummy_read,
> +	.write = fop_dummy_write,
> +	.unlocked_ioctl = fop_supervisor_ioctl,
> +	/* We don't take pointer argument, so no need to compat_ioctl = compat_ptr_ioctl */
> +	.compat_ioctl = fop_supervisor_ioctl,
> +};
> +#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
> +
> +/**
> + * trace_and_create_ruleset_fd - Emit the landlock_create_ruleset event for
> + *                               the given ruleset and install an anonymous
> + *                               FD for the ruleset.
> + *
> + * @ruleset: The ruleset to trace and install
> + * @is_supervisor: Whether the ruleset is a supervisor ruleset, in which
> + *                 case the fd installed will be a supervisor ruleset fd.
> + *
> + * Return: The installed file descriptor, or -errno on failure.
> + */
> +static int trace_and_create_ruleset_fd(struct landlock_ruleset *ruleset,
> +				       bool is_supervisor)
> +{
> +	/*
> +	 * Emits before anon_inode_getfd() installs the file descriptor, while
> +	 * the ruleset is still private to this thread: no lock is needed, and
> +	 * the event cannot race a concurrent close() freeing the ruleset under
> +	 * the tracepoint's BTF read.  This is the last point at which the
> +	 * ruleset is guaranteed alive and unshared.
> +	 */
> +	trace_landlock_create_ruleset(ruleset);
> +
> +#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
> +	if (is_supervisor) {
> +		return anon_inode_getfd("[landlock-supervisor-ruleset]",
> +					&supervisor_ruleset_fops, ruleset,
> +					O_RDWR | O_CLOEXEC);
> +	}
> +#else
> +	WARN_ON_ONCE(is_supervisor);
> +#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
> +
> +	return anon_inode_getfd("[landlock-ruleset]", &ruleset_fops, ruleset,
> +				O_RDWR | O_CLOEXEC);
> +}
> +
> +#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
> +
> +/**
> + * fop_supervisor_ioctl - Handle ioctl calls on supervisor rulesets
> + *
> + * @filp: The supervisor ruleset file.
> + * @cmd: The ioctl command, one of:
> + *       - LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET;
> + *       - LANDLOCK_IOCTL_COMMIT;
> + * @arg: The ioctl argument (flags, must be 0).
> + *
> + * Return: 0 or a supervisor fd, or -errno on failure.
*supervisee, not supervisor right? (if you look below the variable
returned is supervisee_fd)
> + */
> +static long fop_supervisor_ioctl(struct file *filp, unsigned int cmd,
> +				 unsigned long arg)
> +{
> +	struct landlock_ruleset *supervisor_ruleset;
> +	struct landlock_ruleset *supervisee_ruleset;
> +	struct landlock_supervisor *supervisor;
> +	int supervisee_fd;
> +
> +	if (cmd != LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET &&
> +	    cmd != LANDLOCK_IOCTL_COMMIT)
> +		return -ENOTTY;
> +
> +	/* flags argument must be 0 */
> +	if (arg != 0)
> +		return -EINVAL;
> +
> +	if (cmd == LANDLOCK_IOCTL_COMMIT) {
> +		if (!(filp->f_mode & FMODE_CAN_WRITE))
> +			return -EPERM;
> +
> +		return landlock_commit_supervisor(filp->private_data);
> +	}
> +
> +	/* cmd == LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET */
> +
> +	if (!(filp->f_mode & FMODE_CAN_READ))
> +		return -EPERM;
> +
> +	supervisor_ruleset = filp->private_data;
> +	if (WARN_ON_ONCE(!supervisor_ruleset) ||
> +	    WARN_ON_ONCE(!supervisor_ruleset->supervisor))
> +		return -EINVAL;
> +
> +	supervisor = supervisor_ruleset->supervisor;
> +
> +	/*
> +	 * Create a new supervisee ruleset with the same handled and quieted
> +	 * accesses as the supervisor ruleset.  Allowed and quieted permissions
> +	 * are dynamically updatable and separate between the supervisee and
> +	 * supervisor rulesets, and thus are not copied.
> +	 */
> +	supervisee_ruleset = landlock_create_ruleset(
> +		supervisor_ruleset->layer.handled.fs,
> +		supervisor_ruleset->layer.handled.net,
> +		supervisor_ruleset->layer.handled.scope,
> +		supervisor_ruleset->layer.handled.permissions);
> +	if (IS_ERR(supervisee_ruleset))
> +		return PTR_ERR(supervisee_ruleset);
> +
> +	/* Copy quiet masks. */
> +	supervisee_ruleset->quiet_access = supervisor_ruleset->quiet_access;
> +
> +	/* Attach the supervisor to the supervisee ruleset */
> +	landlock_get_supervisor(supervisor);
> +	supervisee_ruleset->supervisor = supervisor;
> +
> +	/* Create a file descriptor for the supervisee ruleset */
> +	supervisee_fd = trace_and_create_ruleset_fd(supervisee_ruleset, false);
> +	if (supervisee_fd < 0)
> +		landlock_put_ruleset(supervisee_ruleset);
> +
> +	return supervisee_fd;
> +}
> +#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
> +
>  /*
>   * The Landlock ABI version should be incremented for each new Landlock-related
>   * user space visible change (e.g. Landlock syscalls).  This version should
> @@ -191,7 +322,7 @@ static const struct file_operations ruleset_fops = {
>   * If the change involves a fix that requires userspace awareness, also update
>   * the errata documentation in Documentation/userspace-api/landlock.rst .
>   */
> -const int landlock_abi_version = 12;
> +const int landlock_abi_version = 13;
>  
>  /**
>   * sys_landlock_create_ruleset - Create a new ruleset
> @@ -204,6 +335,7 @@ const int landlock_abi_version = 12;
>   *
>   *         - %LANDLOCK_CREATE_RULESET_VERSION
>   *         - %LANDLOCK_CREATE_RULESET_ERRATA
> + *         - %LANDLOCK_CREATE_RULESET_SUPERVISOR
>   *
>   * This system call enables to create a new Landlock ruleset.
>   *
> @@ -219,6 +351,8 @@ const int landlock_abi_version = 12;
>   * Possible returned errors are:
>   *
>   * - %EOPNOTSUPP: Landlock is supported by the kernel but disabled at boot time;
> + * - %EOPNOTSUPP: LANDLOCK_CREATE_RULESET_SUPERVISOR is passed but Landlock
> + *   supervisor support is not enabled in the kernel;
With this shared error code, you can't distinguish between EOPNOTSUPP
meaning that landlock is disabled and boottime and the supervisor
feature being disabled. So then the userspace has to do something else
for feature detection.

(another reason to drop the kconfig option).

Justin

>  [...] 
