Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363531;
	b=V34OJ0rnWFZkNMhnuijFFxRc8DDsDAGhzeeFXVCS6gTRS0LG658sEoUeJEsfwkWh7oyD
	 YYo+dR3/RVdlBOn6TKDBMnOEN7foPmbuS6UYzf884op4O6hPi5Ld8hYFTAWm1mxJZ9cvB
	 43YZuCeTHM/Oj9MB2Wr+jkNsAzfNB6HQQ853byfUTF3lTJC3F2ZwsFjKRvHpd9c7eQ1M4
	 YMdtaWe1q1JHl1WsTLCjNdP/CeIFra3wyYO8DlTxTIv4cPX2eyW+GNguw+EbQ+WtpDaL2
	 XOCgG1RCUJQO64jUHRWuN9k9m774x2H+4j0Q1xkfX/E5DjySxqGIBWeFyIs6Hy8ImQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363531;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=duDzzSsdWkY0CbA+HwRH+160JzRkiHX48a4zunEWctQ=;
	b=RSCXGDzqDA7jxqJf7UtUxNxMEm3rr9OrZKbgw+kWv+Z9jNrOj9tpeZ0lATr+CXhLda4R
	 gBgXeM8SBVS2ymEggicZUXFN+2sTUbuDEOVfmbNLLVta9eRdbP/VRuZq1OkH78WDWmqXN
	 y6JabG3tXlxGYwkB5YUWvRvE+79t8UyO/LOscSl2fzy8aAZQiuoUqSuyKoLmtKkg/731a
	 r/a3Qs8RLQ/3213GnSYJrHEr52TP7PKukPP1WzcTfnAEjn3hH4o4oELP8QihMioW5HM0d
	 oDdguxPwgkee8+lqq4BRUqpRxjtZve/r1nOE5fhifasq3lePUOkWhBFY+Yg2xKmMVnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M1EoqM6U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 307CF606A32F
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 19:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M1EoqM6U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03C451F00936
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 19:38:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363531;
	bh=duDzzSsdWkY0CbA+HwRH+160JzRkiHX48a4zunEWctQ=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=M1EoqM6Uk6GSZUp+h8tLiUUCeStR2nXZW8f/beJOkKChxu7F+fNo8OXxqAVkY6xNu
	 fv2zIOMafHtAtlgPfl7co8m6bVqHpNaYA2cQTBOBoKjEs5Fg8cVxaFRi1kHSQpyR92
	 HREj/Trw/fU2X0FgZqZLTi8T3qgr54iCYiJaN7eO+5LWdEvaNYcg7Y37n6lnEi5Ogj
	 JYlhRgMlN4mi1qtp4s/7/ra0bmiua1cLUm25vQENRzuDzfBBCRah16te8wdyBxQiKT
	 Y4aHXLrOnfuz9V5GNsiQ7iFH4jUcSMWMF/PoBnMzHU6JwKXHE7l9XtFwYoFPhaKJIb
	 zrs8ojbidP/Og==
Message-ID: <sashiko-outbox-271354@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 10/13] Documentation: describe the seals of open
 files
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261214-b4-ofd-seals-v1-10-568b92b95aa7@bacik.io>
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
 <20261214-b4-ofd-seals-v1-10-568b92b95aa7@bacik.io>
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
Date: Tue, 15 Dec 2026 19:38:50 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] fs: filename_maybe_null empty-path fast paths bypass
  F_OFD_SEAL_REOPEN
- [Medium] fs/autofs: callers discard -EPERM from autofs_check_pipe()
  for sealed pipe
- [Medium] net: __sys_shutdown_sock() TCP_LISTEN check misses
  AF_BLUETOOTH/AF_RXRPC
- [Low] docs: ofd-seals omits ENOTTY from ioctl_sealed() on non-tty
  files
- [Low] docs: F_OFD_SEAL_BENEATH omits RESOLVE_IN_ROOT for EAGAIN dotdot
  races
- [Low] docs: Interface section omits F_SEAL_OFD from linux/ofd_seals.h
  constants
--

commit af41e9f76873438f0bc54819280e93fb440c057f
Author: Josef Bacik <josef@bacik.io>

Documentation: describe the seals of open files

This commit adds user-space API documentation for open file description
seals in Documentation/userspace-api/ofd-seals.rst and links it from
Documentation/userspace-api/index.rst.

> diff --git a/Documentation/userspace-api/ofd-seals.rst b/Documentation/us=
erspace-api/ofd-seals.rst
> new file mode 100644
> index 0000000000000..39f103082e2cb
> --- /dev/null
> +++ b/Documentation/userspace-api/ofd-seals.rst
> @@ -0,0 +1,260 @@

[ ... ]

> +Interface
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +The ``F_OFD_SEAL_*`` values are in ``<linux/ofd_seals.h>``.
> +
> +``fcntl(fd, F_ADD_SEALS, F_SEAL_OFD | seals)``

[Severity: Low]
Should this also mention F_SEAL_OFD?  Unlike F_ADD_SEALS and the memfd
F_SEAL_* constants in linux/fcntl.h, F_SEAL_OFD is defined only in
linux/ofd_seals.h, so callers querying seals with seals =3D=3D 0 still need
to include it.

[ ... ]

> +- using the descriptor with an empty path, such as for ``openat()`` with
> +  ``O_EMPTYPATH``, or for ``execveat()`` or ``linkat()`` with ``AT_EMPTY=
_PATH``

[Severity: Medium]
Do the filename_maybe_null empty-path fast paths bypass
F_OFD_SEAL_REOPEN?  path_setxattrat() and path_removexattrat() in
fs/xattr.c take an early CLASS(fd_raw) fast path that skips
filename_lookup() and only checks F_OFD_SEAL_META.

Because CLASS(fd_raw) accepts O_PATH descriptors, setxattrat() with
AT_EMPTY_PATH can still modify xattrs and POSIX ACLs on an O_PATH
descriptor sealed only with F_OFD_SEAL_REOPEN.

The same fast path skips F_OFD_SEAL_REOPEN in path_getxattrat(),
path_listxattrat(), file_getattr(), file_setattr(), and do_move_mount()
for MOVE_MOUNT_T_EMPTY_PATH.  Should those fast paths enforce
F_OFD_SEAL_REOPEN, or should the exceptions be documented here?

[ ... ]

> +- taking a lease, a delegation or a dnotify watch, which can change the =
owner
> +  and ``O_ASYNC``
> +- giving a pipe to autofs, which turns on ``O_DIRECT``

[Severity: Medium]
Can passing a sealed pipe to autofs actually return EPERM as documented
under Seals?  autofs_check_pipe() returns -EPERM when F_OFD_SEAL_FLAGS
is set without O_DIRECT, but both callers discard it: autofs_parse_fd()
returns -EBADF and autofs_dev_ioctl_setpipefd() returns -EPIPE.

Should those callers propagate -EPERM from autofs_check_pipe() (or
autofs_prepare_pipe())?

[ ... ]

> +- ``TCGETS``, ``TCGETS2`` and ``TIOCGWINSZ`` for a terminal, which ``isa=
tty()``
> +  needs
> +
> +All others fail, including those that a later kernel adds.  So does

[Severity: Low]
Should this note that TCGETS, TCGETS2, and TIOCGWINSZ fail with ENOTTY
rather than EPERM on non-terminal files?  ioctl_sealed() in fs/ioctl.c
returns file_is_tty(filp) ? 0 : -ENOTTY for those commands, which
differs from the EPERM rule stated under Seals.

[ ... ]

> +- ``bind()``, ``listen()`` and ``connect()``, also with ``AF_UNSPEC``
> +- sending to an address, so a datagram socket has to be connected
> +- ``shutdown()`` of a listening socket

[Severity: Medium]
Does __sys_shutdown_sock() actually block shutdown() on listening
AF_BLUETOOTH and AF_RXRPC sockets?  The F_OFD_SEAL_ADDR check in
net/socket.c tests sk_state =3D=3D TCP_LISTEN, which does not match
BT_LISTEN or RXRPC_SERVER_LISTENING.

A holder of a sealed listening Bluetooth or AF_RXRPC socket can
therefore call shutdown() and tear down the listening socket for all
holders (for example via rfcomm_sock_shutdown() or rxrpc_shutdown()).

[ ... ]

> +If a rename or a mount races with ``..``, they do not fail with ``EAGAIN=
``,
> +unless the caller passed ``RESOLVE_BENEATH`` itself.

[Severity: Low]
Does this also apply when the caller passes RESOLVE_IN_ROOT?
path_init() in fs/namei.c checks !(flags & LOOKUP_IS_SCOPED) before
setting ND_SEAL_SCOPED and LOOKUP_BENEATH, and LOOKUP_IS_SCOPED includes
LOOKUP_IN_ROOT.

With RESOLVE_IN_ROOT, dotdot_raced() still returns -EAGAIN on a rename
or mount race, and escaping components stay clamped to the directory
root instead of failing with EXDEV.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-ofd-sea=
ls-v1-0-568b92b95aa7@bacik.io?part=3D10
