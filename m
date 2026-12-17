Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797545921;
	b=uyM5tkDBM5AyB6MaFNuNvbwgnTl43zUJo8hfSfTrZZ85fWTDsKLysWA4fqLoRRa5xn5W
	 h71Rg+EXfBgUnT+Bdnk6klMbU4d4uRn8KhUizTi7F7Rt22noR5+fxs8bIKJV77fHKSgGK
	 x3L8Zc3yU8HGWMnuDkb1+KaTwyd7MXM5YwmAVFcXJHpmo3KwKiXuD/oD/lNi5iJQvIhz/
	 LSyTmUFPkh3w7accuyFOQnzC8ejXcne/i1taTvP3aDeSzudqPlEtzvoMPjTQ0sWYoYDgO
	 16LxDAKeEUWN8kBDC5pXKnkIEnzi8PO8h7MTBgGrThsoL2JjcXAIK+VVNcC9VgflXdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=g+u0YerT0/vkQulx6JLNY98d6xxf4+20Gx+LWhvlQlY=;
	b=ggP9wNB0zhJAFfEQYo625CAMxbT8Pvi5oFxTNn5oIpIpIETXl29rwqU1Lcvz1EOxQcDL
	 Cgh2t3NNovV3pRDpdGZr2ToIeDj3/Ch5+LVxYt/27WDpZslldvefPava2a03zJWReZiaJ
	 jQ6tX2o1tVbPoT7RCvpw7qfs+BXssJyyNn37PRwESNCT9Ds1BplBVbJ1OPjdB4748F+HI
	 MA5Se+9jIT+ZULWnwv2M1h7wNdQRE/RFdR+a2p00HVatPQQl9FqjSlVTjvQvxp3Byi9dC
	 dnAdH+3c7pVSUSaHMEk7m+mB8UFd07K/nOWozh1Toxth9uvwN19CTLF62J86qSUDLfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b="gn/OQSrg";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 433B5606A323
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 22:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 433B5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=gn/OQSrg
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f55eda5cfbso3044005ad.3
        for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 14:18:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797545920; cv=none;
        d=google.com; s=arc-20260327;
        b=lv97qhd9a/LMsL+efkKB5KnAN9YwSegV/kTFwnKgc1+5l+KPp9/NRjqzZVAVuKgv4R
         FK1Ef9tzORXm3ORJZnkcfrXqQO1PxcxSt4NLp01LIMhraIZDRTHn80k4tCmsGoHCaPWB
         gE6O6tYcxWxa2zO2gU5hieW5QqHsE640v+roLgXVT11Phzk7ww2eMXr5vktIS2cOqEC5
         Y1KceY8ptCkGhoxQVHdj3Z45YvKbcpdx0lM9TeaX4CelWZTCP9Z33SRU+ZQWC9yNaaeN
         U3mp+Bn8yyN9xjmtxp+Ufo5ywnEcfFB2ZCQm68eQqM1I25J9M94NybPTs5tOxqMAUj5Q
         g+SA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=g+u0YerT0/vkQulx6JLNY98d6xxf4+20Gx+LWhvlQlY=;
        fh=IOsRMb7LijyyVSp/zRZGo31QWwyPDmIxnlPEx3QVd/U=;
        b=UkzJ+xBayMhEk/AGAyzokQyWllfkYh6fIAKztFwsM0x1j2b1Tyld78yN3yv7RPMErV
         nlvqQ0LFSITs10KGLt8pzseXNdzH+AQt4nFLqpkq9NVG3rCpyqppeDlvTZdONGvLuIwc
         xNgcvIfrMYf1XzTmHZJhufx355J38kPmZtiljpI0Qyj0kiiW4yyLYKCZ/Py/WyNQwrKv
         9uBmZqOUrqQKQEiPh9yJniLjG+0jA0jYN8h2mpjwaT9Oa2EoMFY+H/8WI5H9N2oedsbw
         6TsJ2FsX4tlzjDGkZUMJaM9ehvTB0M+Z6EjWHqoDPVkbDenEzlTg+JBT9ft6m36ovNTr
         p8kA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1797545920; x=1798150720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g+u0YerT0/vkQulx6JLNY98d6xxf4+20Gx+LWhvlQlY=;
        b=gn/OQSrg1lHKOb5KgoIPsH/aEP2qwcv134cGmxtv/9oU7/SEX0tHCERID521GUy7i9
         jL88H+2RTbmiGxgzYgLvMk4XVUmKOFcKhJAZc2mAtHJmpoe385zaPbebfYRT2hwTjh4/
         03CTswfDlC2Y6djLTQnthO/fyeHoL4bROpoK9thLrTovm+1hsOe/l2GD0hmggN1LAgrl
         Ju0SiVIi1mHlnRFlnDHfKvb1TThr4ti+W/JnVw/ud0hBgG2rbBL/f5DENXXlEBiLnXJP
         eVzzajJ6lIJSPeJaJr38BEL2XF5Ch2Yj788VPBzm5yfPWpabyIpxnH5ogeDKuhK99ANg
         GO+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545920; x=1798150720;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g+u0YerT0/vkQulx6JLNY98d6xxf4+20Gx+LWhvlQlY=;
        b=U+8ZDrfO7aYz6WYQp2KoIppAuOPr4ply0g0OdFksi27bKmdQZ8nuVIcvz20+RP36nL
         jj1rRUBnp7ue5wrhhNppv8iZzhgiwyeVAsunbxbGOJCTLs3yzvKweLA2zjt/rKwK7Rc/
         3EOZJW961Ehx4nYV3xrUXk1Ie282OnyJ3A2cSaHxzwnnKc+cPUzSBewjra6SaYcEhBPa
         WooWr3uGUoOkKBYY3AWdpE5k20Om5/ID29EXeZzya2mR5qcES/5uija4N98dANPXdL6u
         bBTZSGFmPEGpYNMo5B/8usRzemOmsDCm5WknVKTURxGdDnf26Ycubw+biGj6zsGDLFdp
         FsLA==
X-Forwarded-Encrypted: i=1; AL+hErEf3i1sv66dgfdPhT/BDVeMzKyjT2Wlu269bs2nKk46ZgmwV+9QWJBTKw+ifW9oI2fEeVApnuyYzcQEpSLPlX4+vL5LOto=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOJ8spQmmN0xYhC6TRoeYKVBPpzCf8pGD1BFXxKuNm684C4M7t
	XtXW7QWclZ8LQ3GPuOPOj+wZH7uyXLSEZkC23Uzp/NwH23Roj6AbIMXUh/kh13fzdljJtqH90GW
	m6J1vBNPqv/2KN3p6XHCqOxvM7kY+xg16pDINlfwS
X-Gm-Gg: AZFdTZeAkG4trZgI0DMouYJnwNPl479VRr5NwV3fKAOmE/GLvZViGwgJ58X4EA9PYLY
	RBo3P7dUfPxtWBIiDSZz5N0Z4UrpDnX7DaE0vjqqhEQiSHT38VfnQg+QFMphjkG3aDLMQByMzE1
	IGyTO2BaymyjoBz7KhOSgp81VGdfYOFh9uhuoo9RO9DUO69hDvhm0O3aFrBQNwEFHo0NIaraZ5P
	gtFLBsMfFF2mUcsa2CxCV7qh2bXNplZhx20Wm1ie0ofAkzib620X//iLgDddBtciPmQEzIWkluJ
	xpRMgARapZGasnx7EItgIULfNPwdZp88GUHr4E4zjiwU8iW6rZaO/Pndin7Cyr1Bcl/PGl2NevK
	A2Cw8AjF3LJ09u+gHla5gcepGzJJ2PQWtuzNOdgAZ/QTDQbGCNsqrmz+aDpz1nVIWCD8dPqJdpm
	awi4GJpydjnhnfn8HKCzSf7jKDZksUnCmVUZ4B9fKeP0QtTUOrjvcGWKfa/P3iaotZ6CCl4os=
X-Received: by 2002:a17:903:228f:b0:2dd:ad73:c98b with SMTP id
 d9443c01a7336-2f56b65fb3bmr1698005ad.35.1797545920526; Thu, 17 Dec 2026
 14:18:40 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-cred-group-info-counted-by-v1-1-11163d3c0bde@cressey.dev>
 <20261217041306.1569eb-kees@kernel.org>
In-Reply-To: <20261217041306.1569eb-kees@kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Thu, 17 Dec 2026 17:18:25 -0500
X-Gm-Features: Aa3M54qJmP7JDWnAfxpHHiS1xvDJ_Rp0PQi-RCyAUE_eSd5Y2kGCh0WUtXRW0j4
Message-ID: <CAHC9VhRzRzA4XoJoRN4mDNS6a46tu43H1YR4pn+yLSKxzsZMyg@mail.gmail.com>
Subject: Re: [PATCH] cred: annotate struct group_info with __counted_by
To: Kees Cook <kees@kernel.org>
Cc: Ben Cressey <ben@cressey.dev>, Serge Hallyn <sergeh@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-security-module@vger.kernel.org, 
	linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 11:13=E2=80=AFPM Kees Cook <kees@kernel.org> wrote:
> On Tue, Dec 08, 2026 at 11:56:39AM -0800, Ben Cressey wrote:
> > groups_alloc() allocates gid[] with gidsetsize elements and stores the
> > same number in ngroups. The static instance, init_groups, has no
> > elements and a count of zero. Annotate gid[] with __counted_by(ngroups)
> > so that CONFIG_UBSAN_BOUNDS can check indexes into the array at run
> > time.
>
> Yup, groups_alloc() is still the only place that writes ngroups, and it
> does so before anything fills gid[].
>
> Reviewed-by: Kees Cook <kees@kernel.org>
>
> Paul, do you want to take this, or shall I carry it in the hardening
> tree?

Either is fine with me, but considering we are only a couple of days
away from the v7.5 merge window opening I suggest we hold this until
after the merge window closes.

--=20
paul-moore.com
