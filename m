Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797783294;
	b=i3wxF/AGB6rhNm1en2qqfH7fHJCMTxahKf0pPgd6m8jyGZHGo2pk+VWB8DC53IlFOQp2
	 QyzDZeN03/9WfVVPNCP1GKLMjx2zEftmWcCQzaS+RsDNzYj8+aV5hDjP374Q3AYZqaLNe
	 qIlkPuzR0lNq+PrptVnrGcRVaT6UATXeV7Wa7+EwwlmDaiZ9uXt7+z8ou8aZdZqP1J1kd
	 yfGMSi20YdKnBEP4vbvEI5MFXX+/3dea8hitemQo83cmanQhxzaVFU+mlDhP1MmIbg2J3
	 47JS2qSpZS7gQHBsknK0tj6AeyAWyBEYE0W5wBln2ycz6wRzH6ouFY42g+1Jd+b0MTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tD9tY6igmwnAf2dcu1nv3Z6ppxechJF+WiMJQORKx3o=;
	b=I4o+CiLAJPRFT/Dsp7Yy9jRJxSOYBjIKvcKnw9krNwQRkTH2qu/QMBjC9ZuRHTGYPRab
	 wX5XDPjqhWKoNMyZRSdo4E61Rjs6wJgroHKp5Fqi8xy7avbxUYLEWv8zRZHsHc6lB8ADy
	 J7vNtCFhVohtilxo/nyKcoOUkLvcTn3igRqYmH/hm3zaAp4qp1Ax6ZTbsslSDT6Oxkv7g
	 jj5dz/u2VM8y23jbelm8K3HGAHiN2MJtNSw98g9+Y0jUOU8bTE90qq0aK9ciCDzo4wG3p
	 Ki1zE8vuvqrCN/OL2KDtm0UOty6gdAuooXSauIzvyr4YS6l31rKp3vSAyMnoDqyKl4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=thLtCKLy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05141606A325
	for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 16:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05141606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=thLtCKLy
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b8dd5bc35aso13116867b3.0
        for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 08:14:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797783292; cv=none;
        d=google.com; s=arc-20260327;
        b=T3R1H7ubrelBy6l9alzFwDrfbtF1h2qnyk++bPDLcq3Gd+YNqHsZ11a3QKv0shSDIo
         Kzp4OEM4c7Xox+6U0BMrzgAgN/mry4tXp7whBqX2L3VcDAVEGfo3hj4REu3nzOfzSGtR
         SKW54puyPrinIFxhKmiT9o9dyP/8kfTMc7kEaLqeLvF+vr0z1xjDbT2lsTGki4qf6WTK
         tBDE4r2R9WAwcwDAKFVqwszSd9/Cgl9NqD3qlzpkEC0fw2bzRLRAXzcpU+YyWF/B8WUW
         CrO3yeuABGbNKj7jBfcyQj77IefB/MU5kyZP6Cs8K8kcNwc73wSL6AMhWlZzVLxOSyfw
         AyHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tD9tY6igmwnAf2dcu1nv3Z6ppxechJF+WiMJQORKx3o=;
        fh=zzdkLTlXE0ig8+glj3jYXtf0NDnYjnYUwsRiw/UChvY=;
        b=njmqyG7Cw+nCwQ+sIShRcV6SoRGn6EYnvmMSF4BIEEDi/owPiunXYQYlik9CuDa8Gg
         z7ouJUYkmbzsDugAJxwouLlPyXlygre6uvUBfB9/Xznf0YwOHSpo9Ias3q9wkDFW/w/P
         4hVPBeCWCTN6xTibREBjhqX2rpFaQOnqTUC1aAc5cKi3X6MdO2N/kkmOqnnQ7IJo/PYP
         Jr6ioqOO5mRDpyB6T8ZySDT3X92dzNqDu7oQgGgFIz+HIq6+St79p5vBeWUwNMRzmRVx
         +3d3omkEBK69OokaB1EN+EdPKWYTzgwiZjJVIUN8SYF8pIsT2GYqQYeXSxcjcwy7w8vo
         l15w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797783292; x=1798388092; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tD9tY6igmwnAf2dcu1nv3Z6ppxechJF+WiMJQORKx3o=;
        b=thLtCKLyhMV06t4Ftqk/5mNEP3Q3uHfPoU/sq5zNicY/vGqG63xkME4Hp9md4Gi1uV
         xf7d0WkW39thj4QIooRrvJCHj5Z5lEL1LjPHG9CA9os8ZDRR66dFsAj9FR158Vvf/ryj
         Lc2gDSfYrQ6y2FJumi7ELu1zXbCxjvGY+DWZRsyrzG3p8dUzK0XN6VHr+FrU6v0PbQa9
         nEpyik238CN3IYWjWuB0Wswj+Hm4uFkW5vQASOU2MylgnR/iK0Gh5Kcf9EFSrpD2NViG
         xqL14pkG5TNQHyWl4q1GqzgYuaat513ZfUEU950vjXa4NUYzWafxlsnSNhg539Vq75RU
         I5iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797783292; x=1798388092;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tD9tY6igmwnAf2dcu1nv3Z6ppxechJF+WiMJQORKx3o=;
        b=YOHMhm3lNP1DVQarWWa+MN0glkQ7hYQe6WkrXs7cRp8BOqW3ZAerFepgi9V7OoCkXs
         E2fzPLjnw+8ebL2vyu0I7Gy4hN/+wB5UFcv+TlGNdbawKKu2vF51ApvjNFyK+lMfPGju
         OM1XIThBbrUMNoAGz+7s4JqpnoDOI9xcMhJIqoHOAIIdG4wN96GRmCzs/Dq1FqV+9HYu
         5MOya5S7GaWRDEdtW8uEVqDyNzHMA470jbQD/XJ+pwOg849LzTxaLAeMVt29xFCta1Y5
         ei9JUzP6H8g++CY/lWgO+9QSJkIcM/umYhyfsV1Rj/NGxQlLKilZ0DfCgST+5wlkTF6U
         r2Bw==
X-Forwarded-Encrypted: i=1; AL+hErFDHZAZtAu3dOfD6GFpX/PAhFSfpU6OqOR/VeJog8uxJddsg0hsvcyOwv53S6tWhNHe8fRFlQSfMk2Xm3ntBNoWCZY4XTk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIoBK+5SU29xT1lXX3ZJLPOynKLA9OnmPbC19PLK7gqTk1PxjG
	OHvQlXoVWbOT0wq1TegskFmY01UgpMjDS9LMO+MOQy1UFf2zw2ihq75GJRUVSzLv6EsXp7sHVQ1
	A2KqnoqOVGy+YoPtZLVgYKi5LYYDn6uqTh0A19n0=
X-Gm-Gg: AZFdTZctjuONvI1+my+COqFeQYUBRgy4XymE1KOIltOcbrkWEHOPuaWL+7pSlE4RI+a
	6ilf8UvGeXfNC0Qg8t8f1VEN6Vi2uuuzAF8GRkyJqxhxR1FJY+cLMFdbrdNAJGWP4JRqolrZxwZ
	GRJ4AlWOgwTI8asPUpsAE9CobrPgylsdp1002ZzLOa4i+g3u41FmfhwdkTNSoPGiiwue/Be10at
	fMzH0RPcVcM7tcpBN15o/M7tKqS6dkpcdPYlx5HVYXLCsps1XHmgxBoemcpKPKj/CjMjHkNO5pk
	K0TH4jeWcuIZIOGSdkzjAB4eA4G6QTYuhNPzmZm06JtxJTMwoHU5ji5HQguLmDfHi3AdvVd5MbQ
	fxcIAbmVfz4biovfbHBOwRiXzJolKFjbGWwwW6UMXhqvbC8wcLQz2p4AOcUuCGXw/ZDobkMuveP
	Wld3+KKe1y+WG1Kjs=
X-Received: by 2002:a05:690c:112:b0:8b7:f3ab:8ad4 with SMTP id
 00721157ae682-8b8e4e54b04mr16727977b3.51.1797783292004; Sun, 20 Dec 2026
 08:14:52 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219192910.1142731-5-bestswngs@gmail.com> <sashiko-outbox-279809@kernel.org>
In-Reply-To: <sashiko-outbox-279809@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Sun, 20 Dec 2026 08:14:15 -0800
X-Gm-Features: Aa3M54rBiH5aFDqZqUG6VqlOomg50bCJ9jdll69ttIk_TMmURHgMsBAVDBQpM6Y
Message-ID: <CANgPUi1KomSMvJ35_hBAGBnasUYK+YBabb_rcqpoh_UemnmcbQ@mail.gmail.com>
Subject: Re: [PATCH bpf] bpf, lsm: Reject sk_storage helpers on untrusted hooks
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org, linux-security-module@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:11=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] bpf: dead prog->aux->dst_prog check in bpf_lsm_func_proto()
> --
>
> commit 5edd86cc26feb1ba02a8f3afe3db582b6e7f7126
> Author: Weiming Shi <bestswngs@gmail.com>
>
> bpf, lsm: Reject sk_storage helpers on untrusted hooks
>
> This commit adds bpf_lsm_sk_clone_security to untrusted_lsm_hooks and
> rejects bpf_sk_storage_get() and bpf_sk_storage_delete() in
> bpf_lsm_func_proto() when prog->aux->dst_prog is set or the hook is
> untrusted.
>
> > diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
> > index 1e2acb7581e70..c21b2280bd861 100644
> > --- a/kernel/bpf/bpf_lsm.c
> > +++ b/kernel/bpf/bpf_lsm.c
> > @@ -269,8 +269,12 @@ bpf_lsm_func_proto(enum bpf_func_id func_id, const=
 struct bpf_prog *prog)
> >               return &bpf_inode_storage_delete_proto;
> >  #ifdef CONFIG_NET
> >       case BPF_FUNC_sk_storage_get:
> > +             if (prog->aux->dst_prog || !bpf_lsm_is_trusted(prog))
> > +                     return NULL;
> >               return &bpf_sk_storage_get_proto;
> >       case BPF_FUNC_sk_storage_delete:
> > +             if (prog->aux->dst_prog || !bpf_lsm_is_trusted(prog))
> > +                     return NULL;
> >               return &bpf_sk_storage_delete_proto;
> >  #endif /* CONFIG_NET */
> >       case BPF_FUNC_spin_lock:
>
> [Severity: Low]
> Can prog->aux->dst_prog ever be non-NULL in bpf_lsm_func_proto()?
>
> bpf_prog_load_check_attach() rejects a non-NULL dst_prog unless the progr=
am
> type is BPF_PROG_TYPE_TRACING or BPF_PROG_TYPE_EXT, so an LSM program nev=
er
> has prog->aux->dst_prog set.
>
> For freplace (BPF_PROG_TYPE_EXT), check_attach_btf_id() calls
> bpf_check_attach_target() before switching env->ops to the target's verif=
ier
> ops, and bpf_check_attach_target() rejects extending BPF_PROG_TYPE_LSM
> programs with -EINVAL.
>
> Both prog->aux->dst_prog checks are dead code, and the commit message's
> mention of rejecting freplace extensions is inaccurate.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219192910.11=
42731-5-bestswngs@gmail.com?part=3D1

Ok, will drop the dst_prog checks and update the commit message in v2.

Best,
Weiming Shi
