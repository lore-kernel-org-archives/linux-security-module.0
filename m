Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797212972;
	b=atcyTBhaS1jkF9BHcdK0YjGDS9cloLTgn7A9uAWe/vembpiVKpIlPeRcpVJdueE6+/d+
	 20E0mI4P5uQWyXmX33jrkfWXmHUlve3s3Qlpu1BX8o47ehz7fFIW+8m9jOWTRKGtRuUix
	 AxYoYM/kEPPKkquIYamPKIAvJoowwN0R9u41BbDhaI6+wMm5sA5MDlvXILdJ7KqpMFMg+
	 ZhGiSQjlGaDZmEwOlaE9L/8tghLf6TV9ZpzV+2UzVElanF4WS04RlYH0kToay5WQYZk81
	 +2ow513bgXgUUmg9+25pLxSyWjguS/Mz/Dvlo4LBpuklPuL1KfMsMe9ziw0lrqUEmmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212972;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g1JJPD4bs4hMqzdsjf+3zmQ9sQrh5P7X5fBsnyZNvi4=;
	b=hgckXscNTA4AsvAs5F9GTXgHGrp5bAcpe9MCcOvJVv6QK3y53VEEk36w/yXsrb0cjl2Z
	 IYvNG7QwcqS3oMhB7/w4gKMJq/LVMlUYD/LjeXIy+injF89arx0WYiyKYZtjlmEYeJiUI
	 eRRQYdm2A25Jqtm5tK4oW6JUlhOuuNwcOBq9ETK/B+ydZTGWElvFZAcMOFXxI1YboTvzV
	 3/pgrlIy3WF4nsBVMXdxFMxM8cYP2zKEwQvdm7lWFlLHPWANTm4cEamC4fvrkrMp+5MiZ
	 v84CkSD4dfH56wXd3Qfe7gS15IwBxo6+RuyhL2K/tbw3VtmG+SBIVJ/fMMKQGZCtmYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3KztGRE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5EDD606A31D
	for <linux-security-module@vger.kernel.org>; Mon, 14 Dec 2026 01:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3KztGRE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F5DE1F00936
	for <linux-security-module@vger.kernel.org>; Mon, 14 Dec 2026 01:49:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797212972;
	bh=g1JJPD4bs4hMqzdsjf+3zmQ9sQrh5P7X5fBsnyZNvi4=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=V3KztGRE7oWpDkL/atXsME/ui6GIVzOlgE/Cu56h3jXy+eD0UK243qwbYwJX15OND
	 PxXW7+VDs4nKAiTQdcK0FNy1DONF/V1XNHWVUV+e6fhJQ+bRzOW8TvCWSgAeonNE8O
	 r2vHOeBLvdZvI8fURNjM63fCCvOW55HKIAohhiCm8weRyfil4Pd5os2xT7NNLd9FD9
	 aN3rmnlA7EMgBFXtj7Gepe11BZZxMH9xhQVLwd/CvBPijR4JfeuydYs7fFdY1O79Lc
	 5YRTCP5y54Mbck7ty22xal6JOoUjOcwCo/l+nwJD0aCVRFgkHv6AdipJf62xjkKnar
	 SI81k89vnDtIw==
Message-ID: <sashiko-outbox-267616@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/2] landlock: Add socket_autobind LSM hook to fix
 UDP autobind race
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261213014811.637568-2-dilddream31@gmail.com>
References: <20261213014811.637568-1-dilddream31@gmail.com>
 <20261213014811.637568-2-dilddream31@gmail.com>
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
Date: Mon, 14 Dec 2026 01:49:31 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ipv6: inet6_sendmsg() collapses inet_send_prepare() errors to
  -EAGAIN
- [Medium] net: inet_autobind() runs security_socket_autobind() on
  kernel sockets
- [Low] security: security_socket_autobind() kernel-doc omits
  lock_sock() requirement
--

commit 70edf6315ba72bb86d86f9598b81a18b641548f8
Author: Beomseok Kim <dilddream31@gmail.com>

landlock: Add socket_autobind LSM hook to fix UDP autobind race

This commit adds a socket_autobind LSM hook called under lock_sock() in
inet_autobind() and updates inet_autobind() callers in net/ipv4/af_inet.c to
propagate the hook's return value.  Landlock implements the new hook to che=
ck
LANDLOCK_ACCESS_NET_BIND_UDP on port 0 and removes its previous autobind
prediction from hook_socket_connect() and hook_socket_sendmsg().

> diff --git a/net/ipv4/af_inet.c b/net/ipv4/af_inet.c
> index 5d03a9149b40f..6946a08ce6523 100644
> --- a/net/ipv4/af_inet.c
> +++ b/net/ipv4/af_inet.c

[ ... ]

> @@ -181,10 +182,21 @@ EXPORT_SYMBOL(inet_sock_destruct);
>  static int inet_autobind(struct sock *sk)
>  {
>  	struct inet_sock *inet;
> +	int err;
> +
>  	/* We may need to bind the socket. */
>  	lock_sock(sk);
>  	inet =3D inet_sk(sk);
>  	if (!inet->inet_num) {
> +		/*
> +		 * Checked under the socket lock, atomically with the
> +		 * ->get_port() allocation below.
> +		 */
> +		err =3D security_socket_autobind(sk);
> +		if (err) {
> +			release_sock(sk);
> +			return err;
> +		}
>  		if (sk->sk_prot->get_port(sk, 0)) {
>  			release_sock(sk);
>  			return -EAGAIN;

[Severity: Medium]
Should security_socket_autobind() be skipped when sk->sk_kern_sock is set?

Kernel sockets created with sock_create_kern() bypass syscall-level socket
LSM hooks via kernel_bind() and kernel_connect().  Because inet_autobind()
sits below that boundary, an unbound kernel UDP socket connected in user
process context is now mediated against current_cred().

For example, IPVS IPv6 sync daemon setup (ip_vs_genl_new_daemon() ->
start_sync_thread() -> make_send_sock()) creates an unbound IPv6 UDP kernel
socket and calls kernel_connect() -> inet_dgram_connect() -> inet_autobind(=
).
Under a Landlock domain that restricts LANDLOCK_ACCESS_NET_BIND_UDP without
allowing port 0, that setup now regresses and fails with -EACCES.

Guarding the call with !sk->sk_kern_sock, as inet_release() already does,
would preserve the kernel-socket boundary.

[ ... ]

> @@ -858,9 +878,11 @@ int inet_sendmsg(struct socket *sock, struct msghdr =
*msg, size_t size)
>  {
>  	struct sock *sk =3D sock->sk;
>  	const struct proto *prot;
> +	int err;
> =20
> -	if (unlikely(inet_send_prepare(sk)))
> -		return -EAGAIN;
> +	err =3D inet_send_prepare(sk);
> +	if (unlikely(err))
> +		return err;
> =20
>  	prot =3D READ_ONCE(sk->sk_prot);
>  	return INDIRECT_CALL_2(prot->sendmsg, tcp_sendmsg, udp_sendmsg,

[Severity: High]
Does inet6_sendmsg() also need to propagate the error from
inet_send_prepare()?

net/ipv6/af_inet6.c:inet6_sendmsg() {
    ...
	if (unlikely(inet_send_prepare(sk)))
		return -EAGAIN;
    ...
}

Because inet6_sendmsg() still collapses any non-zero return to -EAGAIN,
sending on an unbound IPv6 UDP socket when Landlock denies
LANDLOCK_ACCESS_NET_BIND_UDP on port 0 now returns -EAGAIN instead of
-EACCES.  This breaks the existing Landlock IPv6 UDP kselftests (such as
test_sendmsg() and trace_net_address.ipv6_udp_autobind) and can cause
userspace callers that retry on EAGAIN to spin.

[ ... ]

> diff --git a/security/security.c b/security/security.c
> index c50f833d55a6a..681f1d87737f9 100644
> --- a/security/security.c
> +++ b/security/security.c
> @@ -4355,6 +4355,21 @@ int security_socket_connect(struct socket *sock,
>  	return call_int_hook(socket_connect, sock, address, addrlen);
>  }
> =20
> +/**
> + * security_socket_autobind() - Check if an implicit local bind is allow=
ed
> + * @sk: sock
> + *
> + * Check permission before the network stack implicitly binds @sk to a l=
ocal
> + * (ephemeral) port as a side effect of a send, connect or splice on an
> + * as-yet unbound socket.
> + *
> + * Return: Returns 0 if permission is granted.
> + */
> +int security_socket_autobind(struct sock *sk)
> +{
> +	return call_int_hook(socket_autobind, sk);
> +}

[Severity: Low]
Could this kernel-doc note that the caller must hold lock_sock(sk)?

Unlike the adjacent security_socket_bind() and security_socket_connect()
hooks, inet_autobind() invokes security_socket_autobind() with lock_sock(sk)
held, and Landlock's hook relies on that lock.  Documenting the locking
contract here (as security_file_set_fowner() and security_inode_killpriv()
do) avoids future hook implementations self-deadlocking by acquiring
lock_sock(sk) or future callers invoking it unlocked.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213014811.6375=
68-1-dilddream31@gmail.com?part=3D1
