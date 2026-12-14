Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797212973;
	b=eqx1cNBrz/D3giWmME3BhEeJ4rt40322vRNLHtWIYKAL49qGOotujTWfQqMBl9Aj/Hj2
	 olQ8wrfd3Y5RfKURd6whXriYHA/91/wFamNeOlZXlVr46LtfbiOEvbGSVrng+NPku19Kw
	 USUF0sBVfUOOrqPGgMHv1C2oRc22Req60vmTrltoo0knVvTfJNIz3O4vWNUkJ9OHUn6Si
	 hidokShCnjMzafvLegbWKxB0ujdkD4cb1JcwCRGWnYhAIc1Zf6w8e6egD2C02hNIWf7Hm
	 x7J/I3DhVbeTPJUqIp8DpCJBFm1+KFWRhBqISVGOAwQaI0jW+vyLyGha4QH44Bl343w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212973;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X8iZ5HwHWUqXnEZPy6P6rZxqgSATJo12DJU6fZ0nd+c=;
	b=3ME06wKDuldQ3tbFc+NwzgVQSbHAPXTSC59M+/776caK4ZKmgeSv6dqohiyCYP5JtSJu
	 sqGccSMZfSPFn9zoSzc77S4on1YtP0H5BH+fuyIVaXH4uJYTYVUOZ2wBNRDA7v2Uzog32
	 pOmCUtvpkc6UXlSMbgsQuJqU5e2X5jjXC1jYAsVpcPyOexHE4oirumCE3BP/OxE6B3KXd
	 CKzwGIM54nldXAYLLIhqbSglR8GLSK2sFTtmvLaQ/uziYFUUDwZSKMPLlpwerrC53j4kJ
	 Defj7kD+V7YhpiLrBhMWcqWC8gjqBPBryKlctAvoyK2tu+ChRKPWyfAHOyfV99LaJjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JeCxqCPC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE569606A32C
	for <linux-security-module@vger.kernel.org>; Mon, 14 Dec 2026 01:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JeCxqCPC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C10201F01563
	for <linux-security-module@vger.kernel.org>; Mon, 14 Dec 2026 01:49:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797212972;
	bh=X8iZ5HwHWUqXnEZPy6P6rZxqgSATJo12DJU6fZ0nd+c=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=JeCxqCPCsFuOO+9jsCYmchUkGMSzv2GkDEltYD00rbLd3sheuSw2SuE35vzU7rIuL
	 rhXgSBYci1QCOWPhK4DsAQclt7uidjCti4aPjx6gdHf0/NZyTiBP08DFDir8J4xC3q
	 jrr/sTGM7rEmY2l3u7swaNT4VQbUmQbRqXE82Utqtjp/O0FTr6hgh8rw9yZC+/S9ur
	 0L41RstkoEVuS2amwmanFj31KkHJB/3SG7b++r/2Ms8lPalDNOg/X6Ma+xBe+vltrE
	 Rb/I2bUtQEibi2iEkbCmy0x7GpNscWABELTwfjxByzJh45gtGUstYa2pMMJAMWR+su
	 T6CHiVn1q7Phg==
Message-ID: <sashiko-outbox-267617@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/2] selftests/landlock: Add UDP autobind race
 regression test
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261213014811.637568-3-dilddream31@gmail.com>
References: <20261213014811.637568-1-dilddream31@gmail.com>
 <20261213014811.637568-3-dilddream31@gmail.com>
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
Date: Mon, 14 Dec 2026 01:49:32 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] net/ipv6: inet6_sendmsg() turns denied autobind errno into
  -EAGAIN
- [Medium] selftests/landlock: udp_autobind_race_pin() hardcodes CPUs
  0/1 unchecked
- [Medium] selftests/landlock: unbounded udp_autobind_race loop risks
  kselftest timeouts
- [Low] selftests/landlock: memcpy() overreads ipv4_addr union member on
  IPv6
- [Low] selftests/landlock: udp_autobind_race() silently passes 24
  protocol variants
--

commit 0a764681da2474a4240cb391c8466c04e00e1b52
Author: Beomseok Kim <dilddream31@gmail.com>

selftests/landlock: Add UDP autobind race regression test

This commit adds a Landlock network selftest that races UDP sendto()
against connect(AF_UNSPEC) across two threads to verify that a task
denied LANDLOCK_ACCESS_NET_BIND_UDP on port 0 cannot acquire an
ephemeral local port.

> diff --git a/tools/testing/selftests/landlock/net_test.c b/tools/testing/=
selftests/landlock/net_test.c
> index 50b637354b51d..515c150426ab7 100644
> --- a/tools/testing/selftests/landlock/net_test.c
> +++ b/tools/testing/selftests/landlock/net_test.c

[ ... ]

> @@ -3894,4 +3895,198 @@ TEST_F(trace_net_check_rule, check_rule_net_field=
s)
>  	free(buf);
>  }
> =20
> +/*
> + * Small batch so the test fits a default RLIMIT_NOFILE; many rounds and=
 a
> + * delay swept across them make up for it.
> + */
> +#define UDP_AUTOBIND_RACE_ROUNDS 500
> +#define UDP_AUTOBIND_RACE_SOCKETS 400
> +#define UDP_AUTOBIND_RACE_DELAY 3000

[Severity: Medium]
Can this unbounded loop hit the kselftest timeouts on debug kernels or
under virtualization?

On a fixed kernel, all four matching protocol variants run the full 500
forked rounds of 400 sockets (2,000 forks, 800,000 socket_variant()
lifecycles with two setsockopt() calls each, and 1.2 billion spin
iterations), while the other 24 variants still run setup_loopback().
kselftest_harness.h enforces a 30-second timeout per variant and
runner.sh wraps the entire net_test binary in a 45-second timeout since
landlock has no settings override.

Using a dedicated two-variant IPv4/IPv6 UDP fixture, skipping the
unnecessary setsockopt() calls, and capping the round loop with a
monotonic deadline would keep runtime bounded.

[ ... ]

> +static void udp_autobind_race_pin(int cpu)
> +{
> +	cpu_set_t set;
> +
> +	CPU_ZERO(&set);
> +	CPU_SET(cpu, &set);
> +	sched_setaffinity(0, sizeof(set), &set);
> +}

[Severity: Medium]
Can hardcoding CPUs 0 and 1 and ignoring sched_setaffinity() errors
cause a silent false pass?

TEST_F(protocol, udp_autobind_race) checks sysconf(_SC_NPROCESSORS_ONLN),
which only counts online host CPUs.  Inside a cpuset or taskset that
excludes CPU 0 or 1, or restricts the process to a single CPU,
sched_setaffinity() fails with EINVAL and is ignored, so both threads
can run on the same CPU without skipping.

Querying sched_getaffinity(), skipping if fewer than two CPUs are
allowed, picking two distinct CPUs from that mask, and checking
sched_setaffinity() would avoid this.

> +
> +static void *udp_autobind_race_sender(void *arg)
> +{
> +	struct udp_autobind_race_ctx *const ctx =3D arg;
> +	const char buf =3D 'x';
> +	int i;
> +
> +	udp_autobind_race_pin(0);
> +	for (i =3D 0; i < ctx->n; i++) {
> +		uint16_t port;
> +
> +		ctx->idx =3D i;
> +		pthread_barrier_wait(&ctx->go);
> +		sendto(ctx->fds[i], &buf, sizeof(buf), MSG_NOSIGNAL, ctx->dst,
> +		       ctx->dstlen);

[Severity: Medium]
Does ignoring the sendto() return value here mask a regression in IPv6
UDP autobind error propagation?

Earlier in this series, commit "landlock: Add socket_autobind LSM hook
to fix UDP autobind race" updated inet_sendmsg() to propagate the error
from inet_send_prepare(), but inet6_sendmsg() still discards it:

net/ipv6/af_inet6.c:inet6_sendmsg() {
    ...
	if (unlikely(inet_send_prepare(sk)))
		return -EAGAIN;
    ...
}

Because inet6_dgram_ops uses inet6_sendmsg(), a denied IPv6 UDP autobind
returns -EAGAIN instead of -EACCES, breaking the Landlock errno contract
and failing the existing IPv6 sendmsg_dgram selftests in test_sendmsg().

[ ... ]

> +	if (variant->sandbox !=3D UDP_SANDBOX)
> +		return;
> +	if (variant->prot.type !=3D SOCK_DGRAM)
> +		return;
> +	if (variant->prot.domain !=3D AF_INET && variant->prot.domain !=3D AF_I=
NET6)
> +		return;

[Severity: Low]
Should this use a dedicated two-variant IPv4/IPv6 UDP fixture instead of
returning early from FIXTURE(protocol)?

Returning bare from 24 of the 28 protocol variants reports 24 no-op pass
results instead of skips, runs 24 unnecessary setup_loopback() network
namespace setups, and executes the race twice per IP version for
identical IPPROTO_IP and IPPROTO_UDP datagram sockets.

[ ... ]

> +	memcpy(&dst, &self->srv0.ipv4_addr, get_addrlen(&self->srv0, false));

[Severity: Low]
Does this memcpy() overread self->srv0.ipv4_addr on AF_INET6 variants?

get_addrlen(&self->srv0, false) returns sizeof(struct sockaddr_in6)
(28 bytes) for IPv6, which exceeds the 16-byte ipv4_addr union member.
That triggers -Wstringop-overread under the Makefile's -Wall -O2 flags
when get_addrlen() is inlined, and traps under -fsanitize=3Dobject-size.
Copying from &self->srv0._largest or selecting the active member by
domain avoids the subobject overread.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213014811.6375=
68-1-dilddream31@gmail.com?part=3D2
