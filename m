Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363530;
	b=cciHdK/BhoVclaoVyt3p8SbQ5BXPk9v69dZbm9kEgFzNspMFqGKxmSyTcN4dTP9rqC00
	 Y0vMKq2q5O3NgnXOedc6PHlWBO4SmXP4bD+9a7I87wzsGIeFFXHP0+KRpA8WnXb4DsFHi
	 J8R1VtZlhJP7fDOlT+PnREvd6ebWzxDfO1TWLkH0SKyvxSiakb6pDYE7scQPpxCAabJ/M
	 tKZwXzD8LH2XucWBQ5ZrVUm22NHdzEdGsoYe/0yvWdPaieUmt7j4cdeNXEXEBe0/xJ/es
	 0DcbGc2Bj3wZ8muzTCFbxuIjIisg9m7udJf1yuOUFrrCZxoBBQdEJFRFvaKesLd8anA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363530;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=G1sppsjiSn7VD7Lc/PAnv0UjAOKuu8rVeRQiLGA95fs=;
	b=uDU7rUleF6pICjXEzTiSrfD5KnRq8QuVMnBXxVaW5wMylC/TA3aO+tRzNXmMFzkiA6ad
	 0tKZTUxovj/ugTJXEn+uyTYc2rZLuFC9tgWJyDGM6ZaizweYM7E7PSDza5zaXpHZ8+jef
	 PZVOi9K6B1b4RzDfykCAjUqV8CdsqKePbcJLCrGqS9KKMD1pvJMKHz9uR2TtJCrrHDqRi
	 48wQyHR38fTAcdIoeFv06tqhAFctmEMcrT39y3ACbqzhyv5My+pt/NT0NWHtvRs1o8aq7
	 /rTDvm5iSmVA8+RKccZRb3s8zi+oZ+H7zFxtSxuLjudRQR6gJrC7Cf5RB5pU1VOIW/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ClijYI9W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D30C2606A324
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 19:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ClijYI9W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 777981F00936
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 19:38:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363530;
	bh=G1sppsjiSn7VD7Lc/PAnv0UjAOKuu8rVeRQiLGA95fs=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=ClijYI9WY30mAW3VhQw7yihyxUzbzgKyToYLVu5MGJuW491rKQl1Rm6qPEKE4RNa5
	 QAKZ98rl8hjvYImnTEbHWVbKSQ/AdVIMAtxWyAEwd+xGlz6PcsM1wqAETRtn+liynn
	 bqURocjAQiLAv5NcbVPTKs3GzoKmSp1yIbs3ld/PuAeVD1i9mOEiHLRB6Cbuoop3WQ
	 waaiUlNPwuN77vvU9KgMe2LN9se2tFdE4/EUAptsE5AFNlROaICSs2Vzz6DRtw/6B9
	 0pFMV7FKiish94iz6a5FrYjNJRk+TXlDQmnrafx2KCdc/cmEaCNmlzX243oi6VBelC
	 Nyku5KZpZUpcw==
Message-ID: <sashiko-outbox-271353@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 09/13] net: add F_OFD_SEAL_SOCKOPT
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261214-b4-ofd-seals-v1-9-568b92b95aa7@bacik.io>
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
 <20261214-b4-ofd-seals-v1-9-568b92b95aa7@bacik.io>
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
- [High] net: sctp_getsockopt() bypasses F_OFD_SEAL_SOCKOPT and
  F_OFD_SEAL_ADDR
- [Medium] net/kcm: kcm_attach_ioctl() bypasses F_OFD_SEAL_SOCKOPT on
  target socket
- [Medium] net/psp: psp_assoc_device_get_locked() bypasses
  F_OFD_SEAL_SOCKOPT
- [Medium] bpf: sock_map_update_elem_sys() bypasses F_OFD_SEAL_SOCKOPT
  on socket
- [Medium] net: cgroup BPF can bypass F_OFD_SEAL_SOCKOPT via
  SO_DEVMEM_DONTNEED
- [Low] net: SIOCGSTAMP ioctls mutate SOCK_TIMESTAMP despite
  F_OFD_SEAL_SOCKOPT
--

commit bc360fa6383db44d8db8347a19ab9caab92c6e26
Author: Josef Bacik <josef@bacik.io>

net: add F_OFD_SEAL_SOCKOPT

This commit adds the F_OFD_SEAL_SOCKOPT open file description seal to preve=
nt
tasks sharing a socket from changing its options via setsockopt(), sending
non-SCM_RIGHTS/SCM_CREDENTIALS control messages or MSG_DONTROUTE, or changi=
ng
the socket UID.

> diff --git a/include/uapi/linux/ofd_seals.h b/include/uapi/linux/ofd_seal=
s.h
> index 9f2e45444aba2..50f3c818b6edd 100644
> --- a/include/uapi/linux/ofd_seals.h
> +++ b/include/uapi/linux/ofd_seals.h
> @@ -24,6 +24,8 @@
>  #define F_OFD_SEAL_IOCTL	0x0008
>  /* a socket cannot be bound, connected or made to listen */
>  #define F_OFD_SEAL_ADDR		0x0010
> +/* the options of a socket cannot be changed */
> +#define F_OFD_SEAL_SOCKOPT	0x0020
>  /* no fchmod(), fchown(), fsetxattr() and the like */
>  #define F_OFD_SEAL_META		0x0040
>  /* no more seals can be added */

[Severity: Medium]
Can kcm_attach_ioctl() in net/kcm/kcmsock.c bypass F_OFD_SEAL_SOCKOPT on a
sealed TCP socket?

An unprivileged holder can open an unsealed AF_KCM socket and issue
SIOCKCMATTACH targeting the sealed TCP socket fd.  kcm_attach_ioctl() calls
sockfd_lookup() without checking F_OFD_SEAL_SOCKOPT, letting kcm_attach()
attach a BPF filter and replace the socket callbacks for all holders.

[Severity: Medium]
Should psp_assoc_device_get_locked() in net/psp/psp_nl.c reject sockets sea=
led
with F_OFD_SEAL_SOCKOPT?

PSP_CMD_RX_ASSOC and PSP_CMD_TX_ASSOC omit GENL_ADMIN_PERM, so an unprivile=
ged
holder can pass a sealed TCP socket via PSP_A_ASSOC_SOCK_FD.  Without a seal
check after sockfd_lookup(), psp_sock_assoc_set_rx() and psp_sock_set_tx_ke=
y()
install PSP encryption state and alter MSS for all holders.

[Severity: Medium]
Does sock_map_update_elem_sys() in net/core/sock_map.c allow inserting a
sealed socket into a BPF_MAP_TYPE_SOCKMAP or BPF_MAP_TYPE_SOCKHASH?

A holder with a writable sockmap fd (or CAP_NET_ADMIN) can update the map w=
ith
a sealed socket fd because sock_map_update_elem_sys() does not check
F_OFD_SEAL_SOCKOPT after sockfd_lookup().  This replaces sk->sk_prot and
attaches BPF sk_msg/sk_skb filters to the socket for all holders.

> diff --git a/net/socket.c b/net/socket.c
> index ce15f75497498..b64e4ec026b97 100644
> --- a/net/socket.c
> +++ b/net/socket.c

[ ... ]

> @@ -2406,6 +2419,11 @@ int do_sock_setsockopt(struct socket *sock, bool c=
ompat, int level,
>  	if (optlen < 0)
>  		return -EINVAL;
> =20
> +	/* SO_DEVMEM_DONTNEED only returns what a receive took. */
> +	if (sock_sealed(sock, F_OFD_SEAL_SOCKOPT) &&
> +	    !(level =3D=3D SOL_SOCKET && optname =3D=3D SO_DEVMEM_DONTNEED))
> +		return -EPERM;
> +
>  	err =3D security_socket_setsockopt(sock, level, optname);
>  	if (err)
>  		goto out_put;

[Severity: Medium]
Could a BPF_CGROUP_SETSOCKOPT program bypass F_OFD_SEAL_SOCKOPT through the
SO_DEVMEM_DONTNEED exemption?

A non-compat setsockopt(SOL_SOCKET, SO_DEVMEM_DONTNEED) call still runs
BPF_CGROUP_RUN_PROG_SETSOCKOPT().  The BPF program can call bpf_setsockopt()
directly or rewrite level and optname in __cgroup_bpf_run_filter_setsockopt=
(),
which do_sock_setsockopt() then dispatches without re-checking the seal.

[Severity: High]
Is do_sock_getsockopt() missing seal checks for SCTP sockets?

Unlike setsockopt(), do_sock_getsockopt() performs no seal checks.  An
unprivileged holder of a sealed SCTP socket can call getsockopt(SOL_SCTP,
SCTP_SOCKOPT_CONNECTX3), which runs sctp_getsockopt_connectx3() ->
__sctp_setsockopt_connectx() and connects to arbitrary peers.

SCTP_SOCKOPT_PEELOFF and SCTP_SOCKOPT_PEELOFF_FLAGS also go through
sctp_getsockopt_peeloff_common(), detaching an association from a sealed
1-to-many socket into a new socket fd without checking F_OFD_SEAL_SOCKOPT or
propagating F_OFD_SEAL_ADDR.

[Severity: Low]
Should sock_ioctl() also check F_OFD_SEAL_SOCKOPT for the SIOCGSTAMP ioctls?

When F_OFD_SEAL_SOCKOPT is set without F_OFD_SEAL_IOCTL, the SIOCGSTAMP*
ioctls call ops->gettstamp() without a seal check.  sock_gettstamp() then
permanently sets SOCK_TIMESTAMP on the shared socket and enables global pac=
ket
timestamping via net_enable_timestamp().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-ofd-sea=
ls-v1-0-568b92b95aa7@bacik.io?part=3D9
