Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865397;
	b=VRBMUowW/qZn8dStBaSTvluOwSSqX22TthwODrbXQ7I55YqSPONhLbPEntXDjo5KFpu2
	 3fPme32SeSwq6yfJZn9AVBNAix5ODb/cJJ4Kjld+GeLT0QdzxDhbTzHwjwXjA+xf7gZ0U
	 LnbCY9AiVg5XwDyvOC+2HSFzK/JIOcyqMmu+Mlrh8YW/t0BaIzrKApxx3u3s9StrWwESu
	 m6/VvaQvAXwwT/CPcpqAte1gsK7SPqvbE6lJAaNKMwgBiF70obdokiegI55eZfhEoyjIZ
	 mGpFdVogYLWjARDCuPKA4RyKIU95rD/3/FTmFTFBBVqcbmKrKvxj/4xf/NtDm5Ify4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865397;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8e6y2o3JQGNz3mH94j7yvt7Zknnkzp5SIgRIy6utF7A=;
	b=jU8oTSffm6E8DM0UFXt/5zUvwN1PQ2YfVC9j7XLXkxPy/wtibhQlw4Q2+Ceqxq16v3tW
	 jSmRy1N0uaGF+4xzbgpwwnXYcZjewg/Nx7/pKX74evV9A2eRoqXDoMoenhMYx4frHf/z5
	 4FHULb22tsta/+4K2SIuF3sF3quXktWmbc7A5HBaiiizSIkx9QPZ9rZd+jH69eCRRgJDo
	 oXeQsWSypg8Qv7KeJGK26IGsTp7sMdpkX+kaJq/hYZtQ6uUPGPjhdjiCDNDhBbVbAm8e0
	 02g3mZu+f/iRDNGYFOIPCLcGMjwjQ8od3feXzed5+8cMl8JsSEcL6p9ny7nftPCUDcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WwJRs7Z9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69FFF606A333
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 15:03:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WwJRs7Z9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CA391F000D9
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 15:03:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797865397;
	bh=8e6y2o3JQGNz3mH94j7yvt7Zknnkzp5SIgRIy6utF7A=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=WwJRs7Z9dzXpDwDck7KmlSQfWoFpDJscpgRnLcRKDgejNFZcbJfVfR8UZjy4CakgE
	 jXdzs74j6hQU6+dggbeP6LV2GUYsQBjMFZy8i3hrJGNxBCArL8DwSD3Mcc854PxvE7
	 oKIs1jTSDy7JfnutKp3xWrBhLtzEhKGDsIh9ycLb/FwAzQ5EZ1DOSnoXVoUGiAU6YX
	 sj89EWl11eif1GA8Pu1S8awQHVeZj105cv10o2jTLdkhWoXjy046ppGnBc45p7Rb1D
	 nN6/jcaVI5LjLQsqCq0DRqqlp8BIwQDImtkaZnnRr1iyCzLtn2qwRQe0naQT3SH4r7
	 asw/V3AnN0qvQ==
Message-ID: <sashiko-outbox-281854@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 10/19] landlock: Check supervisor ruleset for
 network access
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261221145202.843816-11-m@maowtm.org>
References: <20261221145202.843816-1-m@maowtm.org>
 <20261221145202.843816-11-m@maowtm.org>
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
Date: Mon, 21 Dec 2026 15:03:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] landlock: unmask_layers_net() lacks snapshot cache across UDP
  autobind checks
--

commit e5b365df494a6194dc41eeca0ee9a11b3dc842dc
Author: Tingmao Wang <m@maowtm.org>

landlock: Check supervisor ruleset for network access

This commit updates unmask_layers_net() to fall back to
landlock_unmask_supervisor_layers() with a NULL committed-rules cache when
regular Landlock rules deny network access in a supervised domain.

> diff --git a/security/landlock/net.c b/security/landlock/net.c
> index 8fd73cf4bd15b..536de18a5b055 100644
> --- a/security/landlock/net.c
> +++ b/security/landlock/net.c

[ ... ]

> @@ -67,6 +68,19 @@ static bool unmask_layers_net(const struct landlock_do=
main *const domain,
>  		trace_landlock_check_rule_net_port(
>  			domain, rule, access_request,
>  			ntohs((__force __be16)id.key.data));
> +
> +#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
> +	if (!ret && domain->hierarchy->has_supervisor) {
> +		/*
> +		 * For supervisor checks on network denial, we pass NULL for the
> +		 * committed rules cache so that it will fetch the committed rules
> +		 * from the shared supervisor struct itself.  Because there is no
> +		 * multi-step pathwalk here, atomicity is not a concern.
> +		 */
> +		ret =3D landlock_unmask_supervisor_layers(domain, id, masks,
> +							NULL);
> +	}
> +#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */

[Severity: Medium]
Can passing NULL for the committed-rules cache here allow a torn policy
check across the two port lookups done for unbound UDP sockets?

Both hook_socket_connect() and hook_socket_sendmsg() call
current_check_access_socket() twice on unbound UDP sockets: first for
LANDLOCK_ACCESS_NET_CONNECT_SEND_UDP on the destination port, then via
current_check_autobind_udp_socket() for LANDLOCK_ACCESS_NET_BIND_UDP.

Because unmask_layers_net() passes NULL, each lookup fetches
committed_rules in a separate RCU read-side critical section.  With rule
revocation via LANDLOCK_ADD_RULE_INTERSECT (commit "landlock: Implement
LANDLOCK_ADD_RULE_INTERSECT"), a supervisor commit can race between them:

CPU0 (sandboxed task)             CPU1 (supervisor)
hook_socket_connect()
  current_check_access_socket()
    unmask_layers_net() [port P]
      reads old committed_rules
      -> CONNECT_SEND_UDP allowed
                                  LANDLOCK_IOCTL_COMMIT
                                    rcu_replace_pointer()
                                    (revokes port P, grants port 0)
  current_check_autobind_udp_socket()
    lock_sock_fast()
    current_check_access_socket()
      unmask_layers_net() [port 0]
        reads new committed_rules
        -> BIND_UDP allowed  <-- torn policy check

This lets the socket autobind and connect or send to port P even though
neither policy allows it.  Since current_check_autobind_udp_socket()
already calls sleepable lock_sock_fast(), pinning a
supervisor_committed_cache across both checks would keep them atomic.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221145202.8438=
16-1-m@maowtm.org?part=3D10
