Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086941;
	b=D2/89vZOlNfccBOa6AZZZujbypGY/lK6ijZjAURkdgIHd5lDOj4ZzVDKLPCpmDHldlr2
	 Afmnw7eZaYTnvx8EgzEYEIz0qmhhpYhiYJbKbALKI3QvWUujpbNoT4J6lM2+R+XUwe4aq
	 a7uzYStnfnkZtzrsYfeAzEYYlUhta76SM4c11E9b2oU16+sVPIf/FypJsedGi8LoVmi8q
	 8OqXjbPXOZLuNX6YqRNvhsyWt6BTs9ipX+JGDS3sw6iiLH+1uzakszdn137HdDK7HIfpT
	 WgiVZsjr79WrNLRrpUzs+JMlLFmfJ3GDMqP320YNcg7f5o/EaRfBMo6QSrrqcGLZBEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086941;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1m052lF6wkERfY7AFmgb+vm5Y/qHofg144dtpkFq2gY=;
	b=JAEhX95ohA9SV7XLf5KNROOMhTDTKZNvPIpskTYDQ+owCgg2rGFLCZDfZJSGGTsAgGxt
	 Z1m0Arya+S7V534nvIwdvZrP8/UrJ/SmA+j/MWPUgHoELa4WzJhTbjDNeSusCW4o+s8YQ
	 sD6Ryfwjv9NML6OBPx1RTR66wCfoDDciFGf0G+GbCUHBmsVUJGUbsoa3VHo77FD90IMSU
	 QS4mIQGxj7VkSM5UYdrCWE/Sg2F93oSX/TVY+eBC1BIWcIA9jvCb149APy+gMWb91fa74
	 MZKkX9RY6uFr7sMqWDX0MLNZv83YHufM2oStL+9AwRIDkzwygubNPWDIlRMgTNqOQEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KwgJD1Yu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2181606A31D
	for <linux-security-module@vger.kernel.org>; Sat, 12 Dec 2026 14:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KwgJD1Yu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23A8D1F01562;
	Sat, 12 Dec 2026 14:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797086941;
	bh=1m052lF6wkERfY7AFmgb+vm5Y/qHofg144dtpkFq2gY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KwgJD1Yurw3wc2vxrCjaa0o28ZoXMbuHrtgCDE2X+HgWnE+RiTCcQ6nk2MAAgFQud
	 K+AL/s2wyaXETKoQ+wHoJkXRRfuqlFtfX3bG1io9ktWAXEDCwFAmH16ybRFjJBMv96
	 J3m/TtzrSDWY6s4WgVtg2AmF+gO1KZSQ7FWl9ifzjvwZiWL8P8tokOJAmBXNE9LbMy
	 a8x5uvpeM1Wc2yAVjugq4Ca1eDXnsoAO0YPObI0U0uSxROJfUc73rLoMCPpMfTF2lE
	 hLrQvfKxa71KLObTTKi7s07eKe2RAD0uaYhnvsu0F+1a3ZQSXi2/5Bpu+nFyuI4AM3
	 k5x5pSH2VzOXQ==
Message-ID: <sashiko-outbox-265664@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 05/10] handshake: Pick up session tags
 passed during the DONE downcall
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chuck Lever" <cel@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-security-module@vger.kernel.org, "Jeff
 Layton" <jlayton@kernel.org>, "Anna Schumaker" <anna@kernel.org>
In-Reply-To: <20261211-tls-session-tags-v4-5-849356f6c73c@kernel.org>
References: <20261211-tls-session-tags-v4-0-849356f6c73c@kernel.org>
 <20261211-tls-session-tags-v4-5-849356f6c73c@kernel.org>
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
Date: Sat, 12 Dec 2026 14:49:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] handshake: stale extack bad_attr and duplicate trace on DONE
  EBUSY
--

commit 26ebb5dd1944c14eb98695cdb6c850c3f526b6c6
Author: Chuck Lever <cel@kernel.org>

handshake: Pick up session tags passed during the DONE downcall

This commit collects session tags from the HANDSHAKE_CMD_DONE netlink
downcall into a stringset and delivers them to handshake consumers through
their completion callback.

> diff --git a/net/handshake/netlink.c b/net/handshake/netlink.c
> index 73b8314d9010c..b03e33f97e60d 100644
> --- a/net/handshake/netlink.c
> +++ b/net/handshake/netlink.c

[ ... ]

> @@ -158,10 +241,33 @@ int handshake_nl_done_doit(struct sk_buff *skb, str=
uct genl_info *info)
>  	status =3D -EIO;
>  	if (info->attrs[HANDSHAKE_A_DONE_STATUS])
>  		status =3D -(int)nla_get_u32(info->attrs[HANDSHAKE_A_DONE_STATUS]);
> +	err =3D 0;
> +	if (!status) {
> +		int ret =3D handshake_get_sessiontags(&tags, info);
> +
> +		/*
> +		 * A malformed tag casts doubt on the rest of the
> +		 * agent's tag set, so the consumer sees a failed
> +		 * handshake.
> +		 */
> +		if (ret < 0) {
> +			err =3D ret;
> +			trace_handshake_cmd_done_err(net, req, sock->sk, err);
> +			status =3D -EIO;
> +		}
> +	}
> =20
> -	handshake_complete(req, status, info);
> +	if (!handshake_try_complete(req)) {
> +		trace_handshake_cmd_done_err(net, req, sock->sk, -EBUSY);
> +		stringset_destroy(&tags);
> +		sockfd_put(sock);
> +		return -EBUSY;
> +	}

[Severity: Low]
Does this -EBUSY path leave info->extack->bad_attr set and emit a duplicate
trace_handshake_cmd_done_err() event?

When tlshd retries a rejected downcall carrying a malformed
HANDSHAKE_A_DONE_TAG, handshake_get_sessiontags() sets
info->extack->bad_attr via NL_SET_BAD_ATTR() before
handshake_try_complete() fails.

netlink_ack_tlv_fill() then attaches NLMSGERR_ATTR_OFFS pointing at the
tag attribute to the -EBUSY reply, and tracing records both -EINVAL and
-EBUSY for the same downcall.

Clearing info->extack->bad_attr on the -EBUSY path and deferring the
-EINVAL trace_handshake_cmd_done_err() until after handshake_try_complete()
succeeds would keep both consistent with the returned errno.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-tls-sessio=
n-tags-v4-0-849356f6c73c@kernel.org?part=3D5
