Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864975;
	b=WAiLXBHUSGV4cE0oersGRsgjz7mbn+TqHNv71BSjr8DbAnuF3Iud1IPkPjZuwS5YHe2D
	 f61NdPVPH9cFhP+Rxvs8QrbM4xUjkPuKbMaobvP/UWTh5IMRlo7DpdvXsYVOVaXVfsGZF
	 to2mJ3vNgbwmYqKzpzPF9f5XgQ72O+onFzR644RPPHV7xSvM0gOCAKuWx8DrC2AGG6V4D
	 G3hig+ywLKsFJNc7tPGjZvd1NM6APtjIHFPiJnFhIOQ9OVL4tdS4I3TtuLlnsFTs7P+tm
	 ywCkSh8ls45ISoth73a00LPoB1pBQxTveCzbny1Tm7x3XEWnrFYS9JjJX4LevDeZnbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864975;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hAqpEoVo1erxeBsCJuV8ieM7HkxsbyVh0EhPzNaX0PY=;
	b=iUS7KsMBzhQHFaGj1Yhuuo09h9l4NzcKvRLgkSjWq0BiXVy45dqe4U1FMPH/7HCz8eaB
	 QL2ftOcXAvFpOh2Qa2+RU0JT4SjZKW53Om5r/qmBRULH9IONYmxUVlGFSYkysK+tZmpRC
	 +fXiq0z/ibxw1638CYNXxW/BIAJUERCKb0GeSaiOozmYOUAxLucBYHN40jQHARQlSXDfC
	 N6WwbXEPBO6qmu24DS8jEjRo2eIE9XbWa3kh58S5JlPbRM6Yj6WnL2D9nfDUwOueBn2rL
	 S7YwlhuyquctTyRNCuqPzeEB7LWJHiHhQAITdUWyfjjfi2GtO8xJCCsTNATR4RcJDng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TWrZs1a5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5702F606A31A
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 14:56:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TWrZs1a5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F37871F000D9
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 14:56:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797864975;
	bh=hAqpEoVo1erxeBsCJuV8ieM7HkxsbyVh0EhPzNaX0PY=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=TWrZs1a5jSsxw5IRB+DLVejIiW4pzmwe/wiYzIlcelbezPVjWYcvKi/tANhBXudrp
	 PqtyIx4HXHg98HPCPFOybQB//dNJWw+UxuRafyz54IRVQV8Mic4VkMUaXtbZk9rX9R
	 7JnFpqU4N5WTf3/0s3eQ2cOFiTmjLDIZUicM49jYxqZuL8wTOsTfHEpkSqRu1TR7pw
	 3X5ewcrUni9TOxNIlEUMXDz6w+e0j56dcGfpQzt/tug+pG5ycZisZBYe0XeX5/+a99
	 s/CRnDDFh7VMcZQvhqELJ4eYpR4D/A/tFVRPoYyvdIP1zirRqK0uB3BFj+hUnAnC+n
	 O39itMSnmz6DQ==
Message-ID: <sashiko-outbox-281842@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] landlock: Add "flags" to
 landlock_add_rule_{path_beneath,net_port} trace entry
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261221144714.842853-1-m@maowtm.org>
References: <20261221144714.842853-1-m@maowtm.org>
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
Date: Mon, 21 Dec 2026 14:56:14 +0000

> Currently, when landlock_add_rule() is used to add quiet rules, we get a
> trace that has an access_rights field consisting of only unhandled
> accesses:
>=20
> root@7-4-0-rc5 ~# echo 1 > /sys/kernel/tracing/events/landlock/enable
> root@7-4-0-rc5 ~# cat /sys/kernel/tracing/trace_pipe &
> root@7-4-0-rc5 ~# LL_FS_RO=3D/usr LL_FS_RW=3D LL_TCP_CONNECT=3D LL_QUIET_=
ACCESS=3Dwrite:tcp_connect LL_FS_QUIET=3D/tmp LL_NET_QUIET=3D443 /sandboxer=
 true
> .. : landlock_create_ruleset: ruleset=3D1cc2e2927.0 handled_fs=3Dexecute|=
write_file|read_file|read_dir|remove_dir|remove_file|make_char|make_dir|mak=
e_reg|make_sock|make_fifo|make_block|make_sym|refer|truncate|ioctl_dev|reso=
lve_unix handled_net=3Dconnect_tcp scoped=3D handled_permissions=3D
> .. : landlock_add_rule_path_beneath: ruleset=3D1cc2e2927.1 access_rights=
=3Dexecute|read_file|read_dir dev=3D0:21 ino=3D843 path=3D/usr
> .. : landlock_add_rule_path_beneath: ruleset=3D1cc2e2927.2 access_rights=
=3D dev=3D0:24 ino=3D1 path=3D/tmp
>                                                          ^^^^^^^^^^^^^^
> .. : landlock_add_rule_net_port: ruleset=3D1cc2e2927.3 access_rights=3Dbi=
nd_tcp|bind_udp|connect_send_udp port=3D443
>                                                                    ^^^^^^=
^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>=20
> Note that these are not handled, so while this looks like it's trying to
> [ ... ]
> For the selftests, add _VERSION variants of REGEX_ADD_RULE_PATH_BENEATH a=
nd
> ..._NET_PORT that will assert the ruleset version being traced too, like
> the existing REGEX_ADD_RULE_{CAPABILITY,NAMESPACE}_VERSION.
>=20
> Signed-off-by: Tingmao Wang <m@maowtm.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221144714.8428=
53-1-m@maowtm.org?part=3D1
