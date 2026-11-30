Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796060408;
	b=2kzCmPRn4zytsj/UKPWrhXGgfL7NsoEPWC/4hhPwTOHlaabLhM0le1t1pBVIXTJZlMsm
	 kZXW4t7gqN+D1k3jgbpH+blnb206Cqltp6V4HZdOUeDJj6gEr0IVMfH1V3+6Xalj4BkYv
	 6qGZrcgDPuyOPnprh/cJSftcGln2Y7ueqNt64/U+nx3ABjhcMzINmrDMh6UljcRyEZe9B
	 D4EBBOCTV3llkmswn0adsCse0S2lS3rpbP3lyoUWqENL5m46i0bJNEwATI8DVmhiBN6P9
	 jPJBgVwo5bZImZuEOOcuaUXSTc1rh4TPSjHs7L9qUZvxL9ZPkhiPlNRAqjGcRgjAMkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=kmf49ltegSquNYm5xCXY0zHsTu2ZB51rPhI9ItqXi5I=;
	b=4kAb5AVGGkJhYU1WUiucQv8kfQzyWeQat3ZUZXWU+g7rv3Y4EjDFDBsrOCUGUyVMOXs0
	 t4gqE12qIjm1ltQaFxZzH3/m3NHHUUlBFBm/I8tUqWrN9yM0V2La5mKKJuiWdneplqQSz
	 DXJuosNJd9ldZGx+rgs65DRQ/oOT19GwQmJ5OvBPSQ52qvrNbNpE1Aewwc/FxBYnpH9n6
	 xMHr7nSkV2Qpp4YAjkamtvq64EbE36yU9Lqq6Mg5WFbRVwpBxJBucM29F1QMM2yfbrNQI
	 PyF38SzGz8dW24cVD/Qv+CEAHArBlVw5GxqghDcvDSC/OLnL/WVyZ31J7wD7l0lDPrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=M+em7rFG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.54
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com [209.85.217.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF192606A32D
	for <linux-security-module@vger.kernel.org>; Mon, 30 Nov 2026 17:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF192606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=M+em7rFG
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-7cc013095d4so4331973137.2
        for <linux-security-module@vger.kernel.org>; Mon, 30 Nov 2026 09:40:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796060407; cv=none;
        d=google.com; s=arc-20260327;
        b=Fuh/yPQJtNnl4X96hgRl8IM7qvpd9pb0QJ9GqaxFsXXuAdJaCLd41YMaD8WhNTeJHU
         TrhEGvxYCtdrLkghUulDQZOzMBpS6jTjVGC28ib77vdjvpQwQpCI9xvFdwjXf/DgUHwy
         AnVVw0CbqtPTSDMebE4wfXxNrGUW5zDWgWVVtHYNe13w6qwP6CkHyvmAr+cEuF7X+6dN
         btG4OCwElPJuqCdVh2RnBrunvErVl+3kPE8JxdhN4jsqAtwwCal8WB7Ao3nriSFK3Fbh
         LnkejkEYPxEa1P+lf8vI50VF59w4jl1CEGVlj+v6e0sBeFQ9d1CefV34c1ikgxkch1dK
         ls6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=kmf49ltegSquNYm5xCXY0zHsTu2ZB51rPhI9ItqXi5I=;
        fh=8IIv0Kh80z3imhZ1r5jmRPhE9sh80boZWS2R3j5hysE=;
        b=iCQj5i4/lMEjTcCzx5S/qVR+IPB4I7GPzkv5oIUosa0F/mpA9fNmhh9mCjkIMRfC9w
         TjeCQ8O+6mTI7uv33bNP+D1HY8X30r/F/iPm3JrQNYSMIKEyh6v/UJlx7/4LyDNOanwR
         pssyUq9rnjk+DDaUXgX8w4mZTUVf7q1ANl2m+GLU1Y44lVg346KYj2xIleoA84fLouAz
         JjrIeOhwor9Ev3Db1ErQT7DZURFDfzM7p9+yvEpRQjdrJggcWfpYwfE0hPXdwoE8vTkW
         bL+Wj4NrkxjNclHT1Oj0SwhBB24fz6TrBbBwJU4wxj+LMvpvS5kcOhEobkf74g3zVNVK
         xe/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796060407; x=1796665207; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kmf49ltegSquNYm5xCXY0zHsTu2ZB51rPhI9ItqXi5I=;
        b=M+em7rFGRTKhPONY/fahD2RvDHBoqkO3BFCE7xjMHYZJRmckDsfCvNfof7EsnkE3Ph
         1s1YWJoLU1tNnBgtDiZJTFfuZbVoVA8ZHTxsAhXNCVrhr5nHmZahQmq56Zqh7G3vc0gB
         Q3mllZecwzDPkCTFk6oxk1CdwgBbyDX2TKZlQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060407; x=1796665207;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kmf49ltegSquNYm5xCXY0zHsTu2ZB51rPhI9ItqXi5I=;
        b=NUVqqYWgTyIiH9vIqx+89jOJvvDPqwPVufX7EJX9Xzs5StrvxvhCHeBo0PlMvNVuej
         KqwV3ByiBBpialC/iInKR2Y2gcfG4Q6oVadko35AomGvFxQcrs5fN9E/BwgUalgDqgQz
         xoraKvjwdWhovWab7UnOMUh4wmEmujY4lKOVbNF3ZxnjrCw2c25VICL87y6RdCxr9wrU
         Ba1sxRqfxEikmVwD1LvX0GKIHdN60iQgQMx/7md3fLjU8iCEbvGodyQEdPpcWwlaHlBG
         zq1E0aekg3f+xoB8/p9MA16pyhOrpXTwMI5DozIBgf8KpVNrR8JnJc/oILXmtNwGYQ+8
         aWXw==
X-Forwarded-Encrypted: i=1; AL+hErH3iWgrMC7xZXmYXxffjTUTQZkiFMoD17geujBYkqaMGCZbB0DBm7ucomA5ciJcoxrg60egY7CYIbAcbP3hUSqPk3wyiLQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+GCOjmkmpT25dSgPGfnaYViizVLhgGOkxZtXejMsC0ZYZpHcle
	3vN53d0/A2mTOwEQ1gjZ64oNN2pSPrYuszAugFyUbm2bffDiW+5W7AebxK6zMasXDmvnZoJ+R3E
	1wTuk9KWPqRr4zgoGwEqEDqQY51NMi/zNxhec2GeI+iWxnbye/BA6Qg==
X-Gm-Gg: AZFdTZd2Ej72ibZ75PcXdJ5dYXUEnCb+MJAruqwWWQJQyYVbpDkCAzoiG3FJPSRThfs
	ghvdfvBjVoeF+GaoMhJ1fGVd2zYQc/BgEjIIIRLKzp2vJOc3vvHNl+c4otnW40F+t/jpmtCVRz0
	8ufCoR7oTp5BmlreNThcxIMcuxgvJUWUh9Q5fDNCO1q6O7gAVShxhVLrQW3akCymy+XpKfSEYWk
	iCnmRaN1R5NcgO3FFj6A00Rhd9fdxvfxiEspmir67tEd5qHk+fVWkyy1bYNh3RsgvKCthVHXpKx
	03GXaT68EI858dFddP9+v5fYLgWbjRZXNimCWuvRiE/+lZh/liGjLw0v9ItWdm3+hr/shs/r4MK
	zEUmGIWs50y+8Xh9l9rrf5SFgCEIj2UCRmdObUZalF3ROi6tStdQRQxmBXG8V5KncRmxp4g7ZY8
	/R/vp6U5GuKixKpX0=
X-Received: by 2002:a05:6102:3314:b0:7cf:61e7:e789 with SMTP id
 ada2fe7eead31-7d7395e3237mr19492765137.24.1796060406529; Mon, 30 Nov 2026
 09:40:06 -0800 (PST)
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
 <CAJ-EccMjtVkvM5bZzUKDAPcOAKZbd1Lc59oNrW0U8m=s+4R9eg@mail.gmail.com> <CAHC9VhSZVo-TMR7Z9xM=ECVB5xFZhdnHK-OHpE_i=1g4dhTfNw@mail.gmail.com>
In-Reply-To: <CAHC9VhSZVo-TMR7Z9xM=ECVB5xFZhdnHK-OHpE_i=1g4dhTfNw@mail.gmail.com>
From: Micah Morton <mortonm@chromium.org>
Date: Mon, 30 Nov 2026 09:39:54 -0800
X-Gm-Features: Aa3M54pUd_lcmrJsx9b0eNXQA1RJ1dPWTsTqrj-1_--vUmlydv9wxgM9s3ZN1qI
Message-ID: <CAJ-EccMqBPQatR1m_cKikB1K-b+XTLb75zGANFk6z+rzbp3Spw@mail.gmail.com>
Subject: Re: [PATCH 1/2] security: safesetid: use real GID for GID policy lookup
To: Paul Moore <paul@paul-moore.com>
Cc: "Serge E. Hallyn" <serge@hallyn.com>, tjdqudcks0424@naver.com, 
	linux-security-module@vger.kernel.org, James Morris <jmorris@namei.org>, 
	Thomas Cedeno <thomascedeno@google.com>, Shuah Khan <shuah@kernel.org>, 
	Christian Brauner <brauner@kernel.org>, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, security@kernel.org
Content-Type: text/plain; charset="UTF-8"

> I guess it's up to you Micah.  If you want an excuse to get current on
> merging patches and sending pull requests to Linus this would be a
> good one.  However, I also understand that it can be a non-trivial
> amount of work for one patch (which is why I made the offer).
>
> Let me know what you would like to do; both options are fine with me.
> If you need some help on the administrative side, e.g. sending stuff
> to Linus, let me know and I'll do my best to help you out.  If you
> would prefer me to include this in the LSM tree, please reply with an
> ACK tag so I can include that in the merge.

Thank you! Yes, let's include it through the LSM tree this time and if people
continue to poke around the SafeSetID code base and send patches I'll
resurrect my GitHub SafeSetID repo and start handling the pull requests myself.

Acked-by: Micah Morton <mortonm@chromium.org>

>
> Thanks!
>
> --
> paul-moore.com
