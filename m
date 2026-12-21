Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856256;
	b=d9/mkKTRUQeXPB6RVWx2w8sEJAe3jyrzEkJRbdcxTA1Z5tmR4bowdyWJVN/isj5kj+3z
	 LG/1bCvHLeSQsXEpfCYsLJKReeaFfcRoBXJiSN3ye30LqNm04Mf/a5LAcg/w8ISYkZqA/
	 Mg210+ffadzqmhNr8GLidyfMIOa1I0yoq3inA5MxVFOUIcXLxVbg28JDLEmfBDO6yFjU6
	 xnM9PQh9wsXaVZiuHMQb5oGkHowNCTyyaX7B0SVJU4CxS9/lqHWVXb98li8q2i60GQN/C
	 b+zYXaw1PV+mrKvmAUheRVTmbIznu7jvwDt/IGCgUzWftFP085i+e2emubdrE2UzmlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856256;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RuGKrolUEaQ06biJd/KXtGJ+u9M5PqTrM+7MVJdB+08=;
	b=UETdUzh8JErQ9fFtplKS80VgWaQxggyyoMpxqS/095z1s2GA3wITjcVmypWMSQnxQnnM
	 Q5kUUZiG/keYscNcjep9+diTne1tawhHRuCREbWvIYP+PAe2aXz69O/rIqncbh5sQ3GAZ
	 K6nyWo8TRtTmYFxl26GnvQMqxDX14me1S7x+Zygqxs4j3XIAM8jEKvNoLkS+c1GdzyxqR
	 4s/oZaEYsAIhSmb8P7cvbVweJDqZqgY/rKlhJhp+CarBxNSQm035qhN2Louc14r8UvQc3
	 030vPeA9uCi5vqZ4OhJ19YP+6OrJ0vFenHWmyoOvKRbyMFKGOg+H3UlOMEQU3PP/wRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7ywMFdE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 582BD606A31A
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 12:30:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7ywMFdE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EED9E1F000D9
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 12:30:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797856256;
	bh=RuGKrolUEaQ06biJd/KXtGJ+u9M5PqTrM+7MVJdB+08=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=W7ywMFdEqLiQT7LOmM9//43P1Z+eDNXdfTiXqvUEHcX6sSB47MoFfGgQgFGCF6LEB
	 TJqS5vZCQbXe3VMAt4eGJ2xSjCpg5KDW0o8SZdrb/mNaqnF4kZMNLCA1YnP4bxiw6m
	 /TkHVavFw5RIpdggdu0EvFF9YtV/9/Uw38KUhQc8sAO1GHSfvcFFEUw7VaIux7fna4
	 sNfp9Dlss2Uqc3sRoYNF7HllS1t05h7XC2NfIT4kJllGufdYVwq+SEHy1avbf3kchF
	 pJooXuTWgCzxFGPJkqenaNNO3WXzTc3phSD3mI/MclhP5zePEtBqYOJC+QAR4hublB
	 eH4q/oo6p1wsw==
Message-ID: <sashiko-outbox-281623@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] smack: take the socket lock in netlabel paths
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <CALBkoDZ1yXaHz7azYeA86N6KUeby7Cixj8nqNw3SjXBm48Lf=A@mail.gmail.com>
References: <CALBkoDZ1yXaHz7azYeA86N6KUeby7Cixj8nqNw3SjXBm48Lf=A@mail.gmail.com>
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
Date: Mon, 21 Dec 2026 12:30:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] smack: Fixes tag cites refactoring commit instead of
  6d3dc07cbb1e
--

commit f182967156b7ca70f105e0f78bdb2a4d66b1142b
Author: BohanLiu <p4nda0223@gmail.com>

> smack: take the socket lock in netlabel paths
>
> smack_netlbl_add() and smack_netlbl_delete() replace and kfree_rcu()
> inet->inet_opt while holding only bh_lock_sock_nested(sk) (i.e.
> sk->sk_lock.slock).  do_ip_setsockopt(IP_OPTIONS) guards the same
> pointer with lock_sock(), which sets sk_lock.owned =3D 1 and releases
> slock, so the two paths are not mutually exclusive.  A concurrent
> connect()/sendmsg() hitting a host-labeled entry (or fsetxattr of
> security.SMACK64IPOUT) can read the same old ip_options_rcu pointer
> that setsockopt(IP_OPTIONS) is replacing, and both paths end up calling
> kfree_rcu() on it, causing a double free in kmalloc-64/96.
>
> Two details hid this from lock debugging:
>   - lockdep_sock_is_held() ORs sk_lock and sk_lock.slock, so
>     netlbl_sk_lock_check() does not reject slock-only callers;
>   - cipso_v4_delopt() hardcodes 1 as the rcu_dereference_protected()
>     condition.
>
> smk_ipv4_check() calls smack_netlbl_delete() under rcu_read_lock(),
> which is why the slock-only pattern was used.  Hoist the delete call
> out of the RCU read-side critical section (no RCU-protected pointer is
> referenced after rcu_read_unlock()) and take lock_sock() in both
> smack_netlbl_add() and smack_netlbl_delete(), matching what SELinux
> does in selinux_netlbl_socket_connect().  Also re-check and clear
> ssp->smk_state while holding lock_sock() in smack_netlbl_delete() to
> avoid racing with smack_netlbl_add() or another delete call.
>
> All callers (smack_socket_post_create(), smack_inode_setsecurity() for
> XATTR_SMACK_IPOUT, smack_socket_connect(), and smack_socket_sendmsg())
> run in process context before the protocol layer acquires the socket
> lock; sock_create_lite() leaves sock->sk NULL and returns early.
>
> Fixes: a2af03188507 ("Smack: Set socket labels only once")
> Cc: stable@vger.kernel.org
> Signed-off-by: BohanLiu <p4nda0223@gmail.com>

[Severity: Low]
Does the Fixes: tag point to the right commit?  Commit a2af03188507 ("Smack:
Set socket labels only once") refactored smack_netlabel() into
smack_netlbl_add() and smack_netlbl_delete(), leaving the existing
bh_lock_sock_nested(sk) locking unchanged.

That locking around netlbl_sock_setattr() and netlbl_sock_delattr() was
introduced earlier by commit 6d3dc07cbb1e ("smack: Add support for unlabeled
network hosts and networks"), so it also predates the rcu_read_lock()
nesting in smk_ipv4_check() added by the later refactor.  Should this
include:

  Fixes: 6d3dc07cbb1e ("smack: Add support for unlabeled network hosts and =
networks")

either replacing or alongside the existing Fixes: tag?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CALBkoDZ1yXaHz7azYe=
A86N6KUeby7Cixj8nqNw3SjXBm48Lf=3DA@mail.gmail.com?part=3D1
