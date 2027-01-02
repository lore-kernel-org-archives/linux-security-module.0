Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798879342;
	b=icfDZZrSPYEWWEygpulYebzBWRj8J3p2qUb+g0PM7I1U88nX7aqJzxOQkyRoHvL6zYdY
	 8cfnXpylWrF1ZGDhOq4gJA+cTUNHBRPRFttKilYUBZCxtGYG4SOBP7OjYjL9eKfm62dH8
	 kfZyT3+CZZqs7FoMYVOsjyOfyWkBQljo1Z9JLTigO7+Qyl6YO5nPznZzTAViXuHk05KuL
	 gkNMYIcxHX/8QVXAx+xyhOPCU9hpStT0gDXoxuMdo9JgI3QkItx8Wl+ShvpaH0MZoCFx1
	 pP/rsqYDlDX+VtRCMeYPWgaO9ffUz0nOZtog4K5Ha6n6YGtO8PwAUhrIQNBL3M3XEmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798879342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/1E2zEGtxwuW1b18jc2jcUyvlIGAKmlVnxWO08ff4TI=;
	b=Y1iXwMAVh8qhsG3klXyLn7Nk3gjB6LN60Ob1JcTy3nl/wKxAdW8AL/F4ZavT/tVcZR8Y
	 vSUw+CnOWEzvssZum76X5l1UTSWxqun/O4RLRUSfWhkO8ilMbbcXrxYhoa8Nk/rKfLgjd
	 2YnVrcrJAm/tAQgmsKo4oTL04A3IyRVBmkOu6b6OLH9Z6KQLWwxHLe66RvC4gcbLLzryv
	 3SN0Y4ZGsemD2wbyxS9rVRiaJhQ4QSgkkH/ukw/vZkeVFuKk13RLaZAoq7hgd6tRaAVbk
	 FXT6t5dra6jTWOTtNCyutsbQdeUhocDP2J3yUWFcqbmLkc08hTHSIvp9g/ZJwPhMzGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mdi5I4G1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E0A0606A684
	for <linux-security-module@vger.kernel.org>; Sat,  2 Jan 2027 08:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E0A0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mdi5I4G1
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5588e01920so1408589866b.0
        for <linux-security-module@vger.kernel.org>; Sat, 02 Jan 2027 00:42:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798879341; cv=none;
        d=google.com; s=arc-20260327;
        b=Cy7bxg79QqR9MIfqf1NCVteN3yw39ODs9JHnVBCoBHNkkLaPWOux4VV/Sdc/zVmh9K
         0XSDulyBfmNAsIxIfP2SBM2P7DnAVDrV4mKX1X+ipiG4lvk4DEedJ8Ti9inbXLIJkH8i
         RSmClRaVwfnmrBNmHvNSnOfzenP3OQPFcxkocGAh94K712MJo2xBPKWAeJPDh8osrXuZ
         DmCcSB6lCZU1PZAsGGOk9NwMM2le2e4+9n2amwlBVqPvlkDADcRFUANyY82rR74LRJIC
         OIamyBRyCEgI53k7fXAC644uUS3xbXZ1c6xjjkamEG8ZwVviV2derSvQtc0zn1U5sjGb
         Un1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/1E2zEGtxwuW1b18jc2jcUyvlIGAKmlVnxWO08ff4TI=;
        fh=nFe4DPmkMC+OevpjGe+l/4Yn6ABIO+pxY7AilAa/POk=;
        b=CR2qEcRITmNsYfVYHasD+F3LJluw6Z0vuIatV9r6MOIyiq08XRYeuartKIgCAfxFnt
         ee66+0qKYf7rutNWzJR3zzf56bOiMIq2DItuE4TAEX+LI9v2UWjo6yPTybcgDrNzKsmY
         Hn1UKrveLjYOCB7xTzPXO4Pvvfm57fF3391wyQpeRgrjFEQGZXG+rKwmfGnZAstSUchU
         mNe1Y4jpsiWtxSnsFZmJaV/0dfZuE0lFVhyoaOi2oFPtwSer5A2qZIPisIU5qrKgZHDt
         ZYadIwwrt9/dmDMH0iy4bQU6nhMnKrXF4DSibiqyT9sWXgiA08n5B1Zg6N9U37W5Js7e
         0eKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798879341; x=1799484141; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/1E2zEGtxwuW1b18jc2jcUyvlIGAKmlVnxWO08ff4TI=;
        b=mdi5I4G1coPxRxk5BIeXYp0xYTSYcASFvEibEprQemi9/dJNvaPWe0e77fImgmVy5n
         FnWg805jTztqE8ecI8WWvdlTGlp7/tlsaVCTAlgteB1z1ZpiK5bes6hN6ePfqlV2bGLV
         7nRFzZYt1YKEnbfRAwmSB9MU8lLoOIbzVqQ4Y659SfiNp8l5Pfp0/i3C773kXJc0lyl6
         NOIGUzg1bjh6Ka2Q4GKudvijymPF1uCQ9XMD0H827K4IWRKGv1Lbf0JCZ8/I/aZSd4c9
         Ulf/IPdIrS9ndlxHRggFSCrNy8OWqvpHdA+gXf69cMRG9il412Uv3DVEyuRRabHBZEva
         39uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798879341; x=1799484141;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/1E2zEGtxwuW1b18jc2jcUyvlIGAKmlVnxWO08ff4TI=;
        b=OndXLqOb6+je5eEmlLduE4yVWYFJAS3t/MR2zrFjnEyM2DXB7BhBTXdV8jbO1u1gzN
         l4aohcXEuwttiUvs7bDUmAHiVTlpg2/RYtCiZhEaEoTbUetcWV43aTTvPiOezFL0UWPY
         f0HqF+5ku40WdXaR5hYmHp338/7qF/9f6iwke6H1gm3HOUCtxQqrFE3hVjsp9WFEAv/V
         cEBYvwZqFXUiZGiZ2Pc/uSviMp7yW5uQboC3qRWoG4Z7RFqLFQGgGxe4U+cFCzBUo4B2
         HzgGJeNjBfqKVTO+Al7frqm8+1VYyCSra37+ENFwWwZvSNNI+Wv/OmAtwVgAXxwQRbAI
         6h1w==
X-Forwarded-Encrypted: i=1; AL+hErFH0g86olUI7KT6TrNtqO2ikZHXMFXszOHmNniBvK3ckkdXCGwoTxMVJvFO5FdZDI6/f37nQyh9baAuIDg0sRkaKIDWlM0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsn6iOZ8yHmKXvT8aP/D89YTl2StcZ9KZ96PTe2hCFORoUlxMZ
	GInL86Ilnty0WYl+2vPAjvKUyl2IU8yoo2Cm1xXOcLEtehRsU69FkPvxUB/0SY6/1PS0G7Mrkfa
	RDrVWBqXpxwonqQM/IGoXWxW95ENoLdI=
X-Gm-Gg: AZFdTZeSY5RsatiYUi9hrXzoPXdDgW2zbuv71htlzbfT6AEQI4Yu3yy/TjGIi59NQRN
	RVVc0kJMeSb4110RBtwxt6dg2ZWTcQdTGn9WlTb1XfdvMRTeK0V66IezTxc6H6Agk6l56W0WZOo
	fQa6U+mUcxISBDPtwBCzoMbSq2t/mA37xZT4YBiikCeBlucu+9/YHaIjqNNnCqjvo551d0EKnTB
	HJaDCqOOJwVy4j9ELLd1I2TXwl86dOAOMK3FdY3PC9htEKY8p5agnboFVpqRYVScwFSVW4jGV2A
	qQRRb51e+q6mVf1lArRPEAzHpIdQ6RXLqFB6ZAk3WzLNLowmAVvbsTFSpJQue8+KZFp8bp7GrzE
	IFsjYjfjYvJ89ZQbTMKTVjhgRuOBcM5RtNGkEC2vg9SQkzLMSrXV97mIZh9g=
X-Received: by 2002:a17:907:6c17:b0:c55:7331:add1 with SMTP id
 a640c23a62f3a-c59e139e0f0mr2203163466b.28.1798879340728; Sat, 02 Jan 2027
 00:42:20 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
In-Reply-To: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
From: Lionel Cons <lionelcons1972@gmail.com>
Date: Sat, 2 Jan 2027 09:41:00 +0100
X-Gm-Features: Aa3M54pxCxax7uv3pMe22rjuSjef6dAz63WBTmjb-OVQ6ZDHkUZyFoB0wkIXOPk
Message-ID: <CAPJSo4VyAqNRisoP1xe-_Nz--NnuFvSkN1itenSH+tWY8o_7wQ@mail.gmail.com>
Subject: Re: [PATCH 00/14] Full Mode Labeled NFS with RPCSEC_GSSv3
To: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: linux-nfs@vger.kernel.org, Chuck Lever <cel@kernel.org>, 
	Jeff Layton <jlayton@kernel.org>, Trond Myklebust <trondmy@kernel.org>, 
	Anna Schumaker <anna@kernel.org>, Paul Moore <paul@paul-moore.com>, selinux@vger.kernel.org, 
	linux-security-module@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 29 Dec 2026 at 17:35, Ronnie Sahlberg <ronniesahlberg@gmail.com> wrote:
>
> With Labeled NFS (RFC 7862), a client can store and fetch the security
> labels of files, but the server does not know the label of the process
> making a request. Only the clients enforce the MAC policy.
>
> This series adds the "Full Mode" of RFC 7204: the client asserts the
> label of the calling process with RPCSEC_GSSv3 (RFC 7861), and nfsd acts
> as that subject, so that the server's own policy is enforced as well.
>
>  - 1-8 are the server side: label assertions, acting as the asserted
>    subject, and multi-principal authentication, with which a label is
>    only believed if a trusted host vouches for it.
>  - 9-12 are the client side, with a new mount option, gss3label=.
>  - 13-14 are documentation.
>
> No labels are used by default: the server refuses labels unless
> gss3_label_policy is set, and the client asserts none without the mount
> option. The server only accepts labels with SELinux.
>
> The client and the server can be merged separately. They are posted
> together because neither can be tested in-tree without the other.
>
> The client needs support for version 3 contexts in rpc.gssd and libtirpc,
> posted separately.
>
> Known limits:
>  - NFSv3 works, but has no file labels.
>  - pNFS and LOCALIO are not used on mounts with gss3label.
>  - Not tested: NFSv4 migration, and refusing labels with Smack.
>
> Tested between two VMs with SELinux on both, NFSv3 and NFSv4.2, on normal
> kernels and earlier versions with KASAN, lockdep and kmemleak.
>
> AI was used to prepare this series, test and review. Claude Opus 5.6.
>
> A follow-up series will add RPCSEC_GSSv3 structured privileges and use
> them for server-to-server copy.

Will this work also include FATTR4_SACL support?

Lionel
