Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086943;
	b=xPqzQh5MrL9RQ9JJug8vIT5znlpPfgP0JTksRk1tG7SvbYICHaK13lLvgqruVOA77NRB
	 /PaOLsR+BF75IKq6WMT8HyORymd/g7mSpH6h5uHaIxfMXQyD7D1wE9z4+auIXvPzXR+0H
	 4mjyPlTwjMWou+88J6PDcUTnOZOnQocvUiJ30RQQRd8bIgtdIfPR0c16xs1/t3n/DQD9S
	 uOm9U39qTMMqkBFSes9LXZfSpqnHpGSKIyQ8rOCZHRcw/tjrFGEjvywQwUrVdpT98xndp
	 sZveayBbxeL9Ym5745Kpn7+2RhvMEwH+PGT3uRR7anumychyDghe1QKPPj7eU/3wXrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086943;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zxDmdv7WSZWY2z6R+kcInVwwnseRmQUQemhFh8Og/kM=;
	b=HkFnO9VMBwo0xLFdAH1mzJSH7VH5Nwq/iu19O/Wu4hss3sZwo1OHLip90wv1BgHBf5IU
	 ApYIl5z+h+gkMc+Y+nIhrE3EhZRRgL/UQuF7/EzmmNCy1jP+btxJ0zgPBBke3lmyjX3RU
	 aS+TJmP6SOD92gW1JmwOrrueu22rBkO2r9g94JCp1n5TOysKdUTMosRiluWEVRXfNQ2ke
	 QbR6yscg1LMWkisCt9Di0rZ2HyE3J4SReB0ayoQAajk89Dpm5hs2V3DY7XBcuhtayUzXz
	 +aaqmDVcJ9c5oeYDqtXOIMLLUJG2CXXi+BL/meNmOz5QOFmyETyzEc09X+1RTwiw5yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mCVHwG+k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBBF7606A335
	for <linux-security-module@vger.kernel.org>; Sat, 12 Dec 2026 14:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mCVHwG+k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 935531F00936;
	Sat, 12 Dec 2026 14:49:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797086942;
	bh=zxDmdv7WSZWY2z6R+kcInVwwnseRmQUQemhFh8Og/kM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mCVHwG+kfK6/4msLRnjplDbFiJw8RQs/kT50uXyUL2Feq9r9RGyh2gMwezNpnMYvg
	 I+X7yPkw5bCN+8e5BlTVtCLJyhyYlG7gCrQbeia4rxu0aebb0cOaLJ3apv+RPirvtt
	 zigUox79UFgbZgr9JdjAA8Cx99kubSK+aLb4NFHQMp2KTqP2YpQJm3CgtJ6uuGhXOE
	 3S0EmItccXZ8RCvlYA8Ep0nx5Y3hsiAiLJxZnOXaS7TsHNB94WtRmgQSzSPLwTICiQ
	 r5q6sdcOQb25i+m7hlPVN2ApgVnjWyPudyD/r08JPr7qEBE+yLV3s/GdR19rqUJi7r
	 mZW+izhmX5nuA==
Message-ID: <sashiko-outbox-265668@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 09/10] NFSD: Implement export tagging
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chuck Lever" <cel@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-security-module@vger.kernel.org, "Jeff
 Layton" <jlayton@kernel.org>, "Anna Schumaker" <anna@kernel.org>
In-Reply-To: <20261211-tls-session-tags-v4-9-849356f6c73c@kernel.org>
References: <20261211-tls-session-tags-v4-0-849356f6c73c@kernel.org>
 <20261211-tls-session-tags-v4-9-849356f6c73c@kernel.org>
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
Date: Sat, 12 Dec 2026 14:49:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nfsd: missing acquire barrier on CACHE_VALID in
  svc_export_show()
- [Low] nfsd: tags_parse() accesses internal stringset field
  ss_finalized
--

commit cc3ac6e2b9900991d13646d13ea65d515dae7991
Author: Chuck Lever <cel@kernel.org>

NFSD: Implement export tagging

This commit adds an allow_tags export option so NFSD can restrict mTLS
exports to sessions carrying at least one matching handshake tag, and
exposes configured tags via /proc/fs/nfsd/exports.

> diff --git a/fs/nfsd/export.c b/fs/nfsd/export.c
> index 80824d7f45e40..a11207d25305e 100644
> --- a/fs/nfsd/export.c
> +++ b/fs/nfsd/export.c

[ ... ]

> @@ -1287,6 +1289,52 @@ static int xprtsec_parse(char **mesg, char *buf, s=
truct svc_export *exp)
>  	return 0;
>  }
> =20
> +static int tags_parse(char **mesg, char *buf, struct stringset *tags)
> +{
> +	unsigned int i, listsize;
> +	int err;
> +
> +	/* more than one allow_tags */
> +	if (tags->ss_finalized)
> +		return -EINVAL;

[Severity: Low]
Can this use !stringset_is_empty(tags) instead of reading the internal
ss_finalized field directly?  Because tags_parse() rejects listsize =3D=3D 0
and aborts parsing on error, any earlier allow_tags clause leaves tags
non-empty, matching the stringset_is_empty() check in check_allow_tags().

[ ... ]

> @@ -1514,6 +1591,7 @@ static int svc_export_show(struct seq_file *m,
>  			}
>  		}
>  		show_secinfo(m, exp);
> +		show_allow_tags(m, &exp->ex_allow_tags);
>  	}
>  	seq_puts(m, ")\n");
>  	return 0;

[Severity: Medium]
Can show_allow_tags() dereference a stale or NULL ss_strings pointer on
weakly-ordered architectures?

When /proc/net/rpc/nfsd.export/content is read via c_show() during an
initial svc_export update, cache_is_valid() skips smp_rmb() if
CACHE_VALID is still clear.  c_show() still calls svc_export_show(),
which tests CACHE_VALID with a plain test_bit():

CPU0                              CPU1
svc_export_parse()                c_show()
  sunrpc_cache_update()             cache_check_rcu() -> cache_is_valid()
    export_update()                   CACHE_VALID clear -> no smp_rmb()
      new->ex_allow_tags =3D ...
    cache_fresh_locked()
      smp_wmb()
      set_bit(CACHE_VALID, ...)
                                    svc_export_show()
                                      test_bit(CACHE_VALID, ...) =3D=3D true
                                      show_allow_tags(&exp->ex_allow_tags)
                                        ss_count > 0, ss_strings =3D=3D NULL
                                        <-- NULL pointer dereference

Without an acquire barrier pairing with cache_fresh_locked()'s smp_wmb(),
CPU1 can see CACHE_VALID set and ss_count > 0 while still seeing
ss_strings =3D=3D NULL in stringset_for_each().  Using
test_bit_acquire(CACHE_VALID, &h->flags) in svc_export_show() fixes this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-tls-sessio=
n-tags-v4-0-849356f6c73c@kernel.org?part=3D9
