Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796078401;
	b=Ur/NobUcxzT9sz84/FRBdgJDHaKrc7Yot41bJZiyMujjl0zWGopgvzFLYsGCWH7cD0LA
	 l12rguB0TwtpIR9cnv6VlnOibJVss8vmed+pNtndiAwGIT0TO/Cj8GV+UiOkJs0n/WS27
	 slAK+eAvOFYLTgfUrm8kJTJ5LN7aWp/9hyDE+b+/ejgJ+tXiNqd+eDyCbWlyC295qSsm5
	 H8s4SDjF+x/CgJicGpVk03fRQolpEX5Y3w8Uho/CiZoXZY2U1yaZ7J+vGhkwirNEnsjRA
	 swhZVmSAjznkWoxouzu/XW4KcZlzDLIL3lJgNbyRJ+bW1g3rTsAS4ZW+yhDhZW0+HMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=k8DzWqYg7JDOBh3wV5mtE7tOZSPd1KGNJHJpgjyHjb4=;
	b=Kd4zMoVO7PPARZxtfDZgYWBJFc0GgcFbc5j4FuZ88qaPnB8XV+P3vZBUmEPItR2cJ4aC
	 KM4mRO3NojZMK73XA3e1L23GijrYiS2w2TnW2YXv5YxHRZif/oMbI6DH0rVPafztXgwRu
	 a5NbV/iPmNwxTfl+g293zwNGzYnFVUYyRacrYjVdXanRd2taaQcEvVOTbvrgO5zzCwqFg
	 rtKMVZMwqg03qv1CM9Rotk8R8CXtMgJRfjJd7MpL2DIbYCMTPqsNTLrtlGAjsp81aYqTE
	 PEEf3bpk6y4/U5SLgzdMd8AfiepmHREqsaXDhSRtHn3/YmdPTYtU+GMWI+5MxHMbw6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=CJXMC3Sk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D8CE606A32A
	for <linux-security-module@vger.kernel.org>; Mon, 30 Nov 2026 22:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D8CE606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=CJXMC3Sk
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f04ad2c46dso66610755ad.2
        for <linux-security-module@vger.kernel.org>; Mon, 30 Nov 2026 14:40:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796078400; cv=none;
        d=google.com; s=arc-20260327;
        b=QXeK4VjS5hRYcdmaHfkYAySW50macWfedofhkI5D75YXcn8p5+3nfbDZUC4FAUzGPk
         OlzlnzvsnGZaExpKT1P02hVGOLSMgh58St7TuHOlCwTWwi1KTsiP7X6H82MPncZUvsYd
         Afrt8cg8CPKhUtTA00bwWCPYJuopalUTuFMkXvYF/1+WJ/YiZha0N3m2cc57dlX25r6M
         t/rNijno/aPfSxHd2l/l2NsHP1Kx2n7y5SMJfEjqMYpQN/btu0faZh8mvWz9l1v9DVmw
         tFw5mtR9YHTohU4ICLc+rxVL/Ls9ekQ6oMTi44iFS82d4D5YDEr4p5O5G3FGDpG5BGu3
         fqcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=k8DzWqYg7JDOBh3wV5mtE7tOZSPd1KGNJHJpgjyHjb4=;
        fh=m1NCuN48in1ZvVJ3MYWHeWh+hV2koQYAEdze0YsySHY=;
        b=OukNqAECdNExy8x4xoc/UQBcXnmP1ELf0YO9IFS40gcSd6k/OOvuKd6Eav5EZAs7tU
         VC6apBvnGvYA20B7AFI+enb9OA7astP+RP+LcoGv8mthnv4x9uO6XnH0QW5tMVg6lyES
         7efQAayghPFu8L4sc+jtrp/z0p/ZW0EY/Zw/+tU8laYlKJodMasKroecO2E6D9AGRdJB
         FVzcZIqfQO5/MQmzMJPG/Qff0Ni0ENqw78JDqzpoOR/fD2RPdcckJ0290jT/J4al31vH
         r67+pzF4x2cW/fndMm+SmntYjhW3UkDYWmYISBIHjcGyrj4COZli1L+oudSS0vuHOuQg
         uBFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796078400; x=1796683200; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k8DzWqYg7JDOBh3wV5mtE7tOZSPd1KGNJHJpgjyHjb4=;
        b=CJXMC3Sk4UgUg36YrwXFhDH0ys4MlqRz0omYWAiyYEwS3iITzSdX4ZsMOzSwlw2uej
         UIIVeOnSFmAsXQBAOhTxpWPl6S0Ta+7GZezp0lHBhYdJzenplPA61KWinI59hVcK6Udc
         UsqQ4m+5K+5JiMHE7ZxKYWJOVkI/hwThxNiIpSqmKh+sH8wUB+rWwAqP2bZOeU3DAnaX
         wgQAVQlYvpuDBL5BxcJ/31ZihuFocJrK5WvDRKGlIH1xUbtjsCa5H9dFDodR1N8kbC0c
         Blpbk7BlLPw2jT80XDcOhfvJzKiIdewHHlaKESRPRMC0eUmdmF1uDFdIWRF9j8eyfc8h
         FlrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078400; x=1796683200;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k8DzWqYg7JDOBh3wV5mtE7tOZSPd1KGNJHJpgjyHjb4=;
        b=BMlE53y9OjGD78wvn7tQSavhFSn12DgKoUcmTubKq3DSxW+QfY+h+yn+WANYRGyH1/
         3yKvISfwgiYK9ZP2V6XY12MJJpO5J+8oD4nYfXpS8122NmNVmrZ0OwxCIY0H/U0X1dCq
         tp6J5W6NJpRZVAJz3b/FjAoIiQNX6ChxJfHT1I0LPySgziKNxxOn+ndhs87+8aoVzIcY
         EDcom+Q1PEIUbHKYKAnIlLIYCaFwyf7q/KQ16npQtZYN/4+JsnPr/gVT7wbPNm13eaZI
         v6mubI0rtD0BBiVoJTO+8Leh+EbKfZ/ybMK2wYxRAVyamP0oFnYteDXTs2urNAmSqhE9
         WYtg==
X-Forwarded-Encrypted: i=1; AL+hErG2HBnGSTOTiFmtyLBJ26LaEHubvTKJv0jFI8XJmiAndkjw+5Fbn36TR0dZYBMHiaSaf8sS2dxotwrpMIvH1hjLTErgbHM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BzgmzA3I9arogaHB/GbgRvTPoJK7GdiXbO2QRFGsVQ+MAr78r
	5RS9dbDYmY8ujwa/uLlZeYdfkL2CdgcOWExR4h+4oEAJ7AQsQpfXGYRhBmFpi1xQ+NGTTHR8eID
	EDUrWcPxqovnAS1PahmmRK9YjHzEA29XHxKFHwDTJ
X-Gm-Gg: AZFdTZfTtbcWD+RssGWtSEUUXKsFpbdnhlv5TZsOLoIIeLg+XgIrUh8cRWx1zu2ZHDf
	V94K/XN/5P6XOzRZ0MH9pYy0o7DGCPbzkb5fWA2L3P5ICrQyxS+EC2Qrt6JDT1J2E/sH21Kf3ND
	4e2xpfnD3PTTFIIkGrPRBw87JXqJbc9rLxsARQbTrkR9peYUvWxAcWUO38L9zGXxPWTika+rcEr
	azSAeg3M8LYExPfOHDxyDsVsq6JjLEm0kiDc4hwSinNjQKN1u8U1sNnaQ1wwLx9t42/kDULmpRo
	Ys7S1QMCsYoOTdRSyORUSZSXrvlK9/aViNdk9CnNKNhV+ou/cGW9MmVvwPqUhLFiKgWXoanIyS+
	maff6JfVU0OxvXAduOrr/fxdRGnJ/UvlDNy8YLygkrRSYFMXWpq3rb/G6vPJyiPhpI3Ok
X-Received: by 2002:a17:90b:3d92:b0:3b0:91ce:672e with SMTP id
 98e67ed59e1d1-3b41c8dc8a3mr31744288a91.17.1796078400438; Mon, 30 Nov 2026
 14:40:00 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1791023194.git.tjdqudcks0424@naver.com> <d7e10b50556ab3b79c7132018249f6f7c608411b.1791023194.git.tjdqudcks0424@naver.com>
 <asLNxHYQ/xQ6KaWy@hallyn.com> <CAHC9VhRMCfahvx89HjSoHfyKR27swLdt2HZuM1enmoi_gxRyRg@mail.gmail.com>
 <CAJ-EccMjtVkvM5bZzUKDAPcOAKZbd1Lc59oNrW0U8m=s+4R9eg@mail.gmail.com>
 <CAHC9VhSZVo-TMR7Z9xM=ECVB5xFZhdnHK-OHpE_i=1g4dhTfNw@mail.gmail.com> <CAJ-EccMqBPQatR1m_cKikB1K-b+XTLb75zGANFk6z+rzbp3Spw@mail.gmail.com>
In-Reply-To: <CAJ-EccMqBPQatR1m_cKikB1K-b+XTLb75zGANFk6z+rzbp3Spw@mail.gmail.com>
From: Paul Moore <paul@paul-moore.com>
Date: Mon, 30 Nov 2026 17:39:49 -0500
X-Gm-Features: Aa3M54qtfjKnCTUeMRCWDw1_BvJoH7S9UuWxAlJ14an4zksQC_1w4n0F7YmRENY
Message-ID: <CAHC9VhScpZ-Jg=ifwJmy3rz_Q+_3fQa2+K63ZkzxxyBrcRCm3Q@mail.gmail.com>
Subject: Re: [PATCH 1/2] security: safesetid: use real GID for GID policy lookup
To: Micah Morton <mortonm@chromium.org>
Cc: "Serge E. Hallyn" <serge@hallyn.com>, tjdqudcks0424@naver.com, 
	linux-security-module@vger.kernel.org, James Morris <jmorris@namei.org>, 
	Thomas Cedeno <thomascedeno@google.com>, Shuah Khan <shuah@kernel.org>, 
	Christian Brauner <brauner@kernel.org>, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, security@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 12:40=E2=80=AFPM Micah Morton <mortonm@chromium.org=
> wrote:
> > I guess it's up to you Micah.  If you want an excuse to get current on
> > merging patches and sending pull requests to Linus this would be a
> > good one.  However, I also understand that it can be a non-trivial
> > amount of work for one patch (which is why I made the offer).
> >
> > Let me know what you would like to do; both options are fine with me.
> > If you need some help on the administrative side, e.g. sending stuff
> > to Linus, let me know and I'll do my best to help you out.  If you
> > would prefer me to include this in the LSM tree, please reply with an
> > ACK tag so I can include that in the merge.
>
> Thank you! Yes, let's include it through the LSM tree this time and if pe=
ople
> continue to poke around the SafeSetID code base and send patches I'll
> resurrect my GitHub SafeSetID repo and start handling the pull requests m=
yself.
>
> Acked-by: Micah Morton <mortonm@chromium.org>

Sounds good.  Are you also okay with the selftest (patch 2/2)?  If so,
can I also add your ACK to that patch?

--=20
paul-moore.com
