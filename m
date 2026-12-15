Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363530;
	b=VnQVw+Ck6dnh3q2vG1epmz5MQocaEZZp6jH0uGWcGWgUgh1CoMHa0wpMaUQc45+c+mb+
	 t37kMrTc2kr+gyLyZ1UBdZ3VHKQmgU/QpMgUce6J+l53oKn5og7ObYvW++Gcwxd3A7QFf
	 KiEy/r8M3lpQLKJgyJZRvL89BqNYSlSbJfSNzUGAmcTMM9F+uxV/XlMYcFpLqJ4EmcY0q
	 09uPDypkxQWl8AHWUUgXpQXpVCKQb2IKWSM3KT7UfxcBAkl4UCMEkjsONoJC+0oB/xvLA
	 3JxwYhaQKQszt8vc5EJVwBes7Iak6C1TALiMx/Vi+vxFLELAHOmP46aTEu2jIk0r6jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363530;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GwLQs8Jv5TGKwDIaUlF6E8nLNhEPKJojKVH3TGH/VfM=;
	b=nsbbKBfU/E36E8yGA82o+/J/40Q7IvBKQF65p/+hwswm2yzvol0Em+9uRTHRUr5mFFy1
	 odol7NYzCM5BO0xf+XNmsT8cV5Y4yDHSwASsv4HZTRND4FEdX9oFvPzhLtnU7+S80lZBn
	 Ci/hsmCj5ApIMJvaYogT0AdDya8hZffjOptIQNkTg9lTR+H15SYxwrrJW/Qsn3LT+W2l8
	 rhLhnVudLMv9eq4A6Xz13CWcpcnQA8KZ6z3IS1Res++39gPZqJwHzmlzfmekeOBPtJ995
	 mM5SFQLSqL4icOLBv4AG/eYYXS26Bs8MWctRBnHUUg8gHFhtXelIKdfpF+X+tbGdl5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RWUWvlKw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B182606A32F
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 19:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RWUWvlKw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F24E41F00936
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 19:38:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363530;
	bh=GwLQs8Jv5TGKwDIaUlF6E8nLNhEPKJojKVH3TGH/VfM=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=RWUWvlKwQkor8B6oQEKSvkOMH+rpcsjKwZ32skOhmKnFWW/0COT7FkRifoatHjg1Q
	 DW6w8uxjYo2Tfr/DNpK3F773ETtLgN21nYiue/TP7V69lKszah5Un8NMNawU9dJAC7
	 37e2HIGIERBnOa7nh6oGAFZ4e6p4xuSsAq3kvQGzA9SfKd89h4foJd7L2Bx8B6AJEf
	 Ez5nSz/8/7Z3tPdvIl+pnYqxLLdjAs9Xgj7hSux/vo7T7Bk/pQKg2ZcI8iTZkh+DYm
	 1fiyKvEKA8NdF2YqjaWSdqJW2qWk9vQB8Gny9xFE4Gv9bqM5H5geZSzATwqVecGW0a
	 B5onthv7iSDQg==
Message-ID: <sashiko-outbox-271352@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 08/13] net: add F_OFD_SEAL_ADDR
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261214-b4-ofd-seals-v1-8-568b92b95aa7@bacik.io>
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
 <20261214-b4-ofd-seals-v1-8-568b92b95aa7@bacik.io>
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
Date: Tue, 15 Dec 2026 19:38:49 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] net: __sys_shutdown_sock() TCP_LISTEN check misses non-TCP
  listening sockets
- [Medium] net: smc_switch_to_fallback() races with sock_sealed() on
  AF_SMC sockets
- [Medium] net: TIPC group and Netlink multicast setsockopts bypass
  F_OFD_SEAL_ADDR
- [Low] net: lockless sk_state check in __sys_shutdown_sock() races with
  listen()
--

commit 65d9f76ad79bef41a831df14c228fdd9d085b83c
Author: Josef Bacik <josef@bacik.io>

net: add F_OFD_SEAL_ADDR

This commit adds the F_OFD_SEAL_ADDR open file seal to reject bind(),
connect(), listen(), sendto() with a destination address, and shutdown() on
a listening socket with EPERM, and propagates the seal to sockets returned
by accept().

> diff --git a/net/socket.c b/net/socket.c
> index 8691e9e83f4bf..ce15f75497498 100644
> --- a/net/socket.c
> +++ b/net/socket.c
> @@ -671,6 +671,14 @@ static ssize_t sockfs_listxattr(struct dentry *dentr=
y, char *buffer,
>  	return used;
>  }
> =20
> +/* sock->file is NULL for the kernel's own sockets */
> +static bool sock_sealed(const struct socket *sock, unsigned int seals)
> +{
> +	const struct file *file =3D READ_ONCE(sock->file);
> +
> +	return file && file_sealed(file, seals);
> +}

[Severity: Medium]
Can sock_sealed() race with smc_switch_to_fallback() on an AF_SMC socket
and observe a NULL sock->file?

On a sealed AF_SMC socket in SMC_INIT state, a holder can trigger
smc_switch_to_fallback() (for example via send() with MSG_FASTOPEN and no
msg_name).  smc_switch_to_fallback() assigns smc->clcsock->file and then
publishes smc->clcsock into file->private_data with plain stores and no
release barrier:

CPU0                              CPU1
send(..., MSG_FASTOPEN)
  smc_switch_to_fallback()
    clcsock->file =3D file
    file->private_data =3D clcsock
                                  bind()
                                    sock =3D sock_from_file(file)
                                    sock_sealed(sock, ...)
                                      READ_ONCE(sock->file)  <-- NULL

The plain store to clcsock->file concurrent with READ_ONCE(sock->file) is
a data race.  Without release/acquire ordering between setting
clcsock->file and updating file->private_data, CPU1 on a weakly ordered
architecture can observe clcsock->file as NULL, causing sock_sealed() to
return false and bypass F_OFD_SEAL_ADDR.

Adding release/acquire ordering to the fallback publication, or checking
the struct file directly in the syscall paths that already hold it, would
avoid this race.

[ ... ]

> @@ -1945,6 +1958,9 @@ int __sys_bind_socket(struct socket *sock, struct s=
ockaddr_storage *address,
>  {
>  	int err;
> =20
> +	if (sock_sealed(sock, F_OFD_SEAL_ADDR))
> +		return -EPERM;

[Severity: Medium]
Can AF_TIPC and AF_NETLINK sockets still change their address bindings via
setsockopt() when sealed with F_OFD_SEAL_ADDR?

tipc_setsockopt() handles TIPC_GROUP_JOIN and TIPC_GROUP_LEAVE by calling
tipc_sk_publish() and tipc_sk_withdraw(), and netlink_setsockopt() handles
NETLINK_ADD_MEMBERSHIP and NETLINK_DROP_MEMBERSHIP by calling
nlk->netlink_bind() and netlink_update_socket_mc().  Neither path checks
F_OFD_SEAL_ADDR, so a holder of a sealed socket without F_OFD_SEAL_SOCKOPT
can still bind or unbind service addresses and multicast groups.

[ ... ]

> @@ -2555,6 +2584,11 @@ int __sys_shutdown_sock(struct socket *sock, int h=
ow)
>  {
>  	int err;
> =20
> +	/* This would make the socket stop listening for everybody. */
> +	if (sock_sealed(sock, F_OFD_SEAL_ADDR) &&
> +	    READ_ONCE(sock->sk->sk_state) =3D=3D TCP_LISTEN)
> +		return -EPERM;

[Severity: Medium]
Does checking sk_state =3D=3D TCP_LISTEN miss listening sockets from protoc=
ol
families that use their own state values?

sk_state is protocol-private, and several families do not use TCP_LISTEN
for listening sockets: AF_BLUETOOTH uses BT_LISTEN, AF_RXRPC uses
RXRPC_SERVER_LISTENING, AF_IUCV uses IUCV_LISTEN, and AF_NFC LLCP uses
LLCP_LISTEN.  Calling shutdown() on a sealed listening Bluetooth RFCOMM or
RxRPC socket bypasses this check and tears down the listener in
rfcomm_sock_shutdown() or rxrpc_shutdown(), stopping it from listening for
every holder.

[Severity: Low]
Can the lockless sk_state check here race with a concurrent listen() and
let shutdown() disconnect a listening socket?

CPU0                  CPU1                   CPU2
listen()
  sock_sealed() =3D=3D 0
  inet_listen()
                      fcntl(F_ADD_SEALS,
                        F_OFD_SEAL_ADDR)
                                             shutdown()
                                               sock_sealed() =3D=3D 1
                                               sk_state =3D=3D TCP_CLOSE
                                               inet_shutdown()
                                                 lock_sock(sk) (blocks)
  lock_sock(sk)
  sk_state =3D TCP_LISTEN
  release_sock(sk)
                                                 (acquires lock_sock)
                                                 disconnect(sk) <-- bypass

Because __sys_shutdown_sock() checks file->f_seals and sock->sk->sk_state
outside the protocol socket lock, a shutdown() called after sealing can
observe TCP_CLOSE, block on lock_sock(sk) in inet_shutdown(), and then
disconnect the socket once inet_listen() moves it to TCP_LISTEN.  On weakly
ordered architectures, the two relaxed READ_ONCE() loads also lack
load-to-load ordering, so sk_state can speculatively observe stale
TCP_CLOSE even against sequential listen() and fcntl(F_ADD_SEALS) on
another CPU.

Checking F_OFD_SEAL_ADDR against the listening state under the protocol
socket lock would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-ofd-sea=
ls-v1-0-568b92b95aa7@bacik.io?part=3D8
