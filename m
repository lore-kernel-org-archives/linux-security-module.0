Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864101;
	b=jchiY1eaX8gBb9br+Xsf69sjh906UHLCo0+EampHSO0Z7ABswQpWy2gmainGnw7pZIiE
	 6ioXUD9AU7PpHmmViD7f2BksQsloJjbu2iHMDS+nDfN0guTIFKXRmp8Tmnl/xZkynfuKE
	 kr8t1/d00btTxDGBzi/H1Q7YG6RQNVVoRhNOrW4m8oA8Pj5EwDWzLFkX9cW7p5ikF0PAw
	 J7N5ypwxbwWsQ+m/wQVCgFore+eekZ+BfyHL+OfMNQuKWna7/TKoqMDesabe41tT3mP7F
	 uf3lqDgfTgMcrct3D9KomgxQw8OJuJJKRAwaP9ekrpjRBwjeNcxjkJCuh6iztPjAajA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=AZwKR0D8gMLlErQQ8mWq3lq6WZUrmVhfAPJS6aby9LI=;
	b=RPgv7/fjfF8F3C+bxzAtQb7AIIPeG/tJ5tkmQqKVkIoYj5xG61zRvBHDuhpClRLNYRFb
	 fUwrvjOPCP8DrmsVravHq02lJMRUQFxeBxgQDloWE6Gedn/BXBReIX9Mo38v4nYs2Nocv
	 e1W6DAKruNZYK1WFPrAR7CrRFZY5h/xSbb0+a0MyU62KOD4ScKkuYcj1rDnc4pGf7l8gm
	 zuaM3k6/tSDVGKsJk+6PAEOcL1ikVHMEWYAQoHf8OIk7WqNA1EULh5arcB6V6SgSOS/Wk
	 KQaTuJTNMGiDbgkNo7VdCtO+23foF0wnz7IVtQYvYlIIpi5FyERqtjdLqhUCao/PUTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cedxlAFP;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16AAA606A333
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 14:41:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16AAA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cedxlAFP
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso43000345e9.3
        for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 06:41:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864099; x=1798468899; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AZwKR0D8gMLlErQQ8mWq3lq6WZUrmVhfAPJS6aby9LI=;
        b=cedxlAFPiRXOA7iLuMVYuc2tUVkwnSpJY88QLNHnU3L8z7c13emhjyydU86fF+jlAJ
         yaU8thOljHgdXA9ku+RCJC/MCP1GUQfNG3jirqmVqRpEhctYDaS0UTP3sFH5rlFsjQJO
         SAy7LruiFXNydeHZkQhaTXqQ7RcmuWK0lt+nCP5MCIjcP5u3ZCdsZB4SsvD8opwOHYpl
         mS3ctqsLuhvwveZqxTa3fscwr4U48sfGGMqUDoaA3PCbdo8lmE3KO4Tde6A0+V+kdPJ7
         ff5fsA8BoTSVj/3Rc9hyXGF1oysuOgY70jWu3orl9F0qJegni5LCVJjdj9qrdcrqx+0l
         6i/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864099; x=1798468899;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AZwKR0D8gMLlErQQ8mWq3lq6WZUrmVhfAPJS6aby9LI=;
        b=Go6FvNDurI/nK3ViQrHZooRmUPQBmvcBmzmI58K0IrGii7pbZlkeDMLqSODvzZvG0A
         5PlAWRgHLngh9GmnnpZCIyRmANJgHRny07ZlCBgHvDGKR0NUO7pmj2kj42X2zqyZuciC
         huHB20a1xn24kAtOp2L1NRXY3a4ts6j+NHBGDWDfSUI41Uy/HzQ6msf3SCa2MBSIZR2t
         b8gFloJ+N3cvJtqU6ph6OAgc+GRYkMKmzdH3LxnNf80X8gD25zgk+F4C8mfj6Tx0mQRR
         WXKC+hUVmBAqeQWqbINqJGPTR4I8GHW8BJaFMuKBdKwJW0E3NESsbtlE/NrDtCTDWxnV
         CEMA==
X-Forwarded-Encrypted: i=1; AL+hErF1+u60XUzH3zzmuC3Kepx6wXmPLGfNeDEKRlZCFZZI55CElsCa0sDaPWnlKCg9MV4Dg2XfC3h0g5VYfFOPsLJj4YqcUCI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHM9thRtvG38UB+u3k/LvI27G08dp4RsUxDyeA59obrhZ/3UFUB
	O4Y0HQ+vRo8m4XBMhoGrpy8JHsnOnduesOrwpcuFpWXAAB4NdfeXGzDs
X-Gm-Gg: AZFdTZdmnGudBRThMIysA6Uojr8Jk7aGXB5dilMUEDN3KkN+Fyjubgv+m2jlHD3x3GJ
	LXSbPIg4J1cFtyF9JWD4vFDVdgf6Ann7y+S90K6PHPwa/BsprkEvvXjNtyZCg3vRtl422c6A8Rn
	zzaMg+/w4MOm++71411bjL/HPUPUXg8y3OLwhAOFzrxAJ95Np1IhIuJvUve40cEgruAmYL2qnKf
	hP3ev8j8nhZTYHKFEm+sZdbBL2JWNZNnTvqZNXETCG2I1/vrhOfVlK+wUS8VCLlDMZorUisCXxv
	1yLi0M5bFJgUZTpgMdVAQ4tXiCm1LRM8TFMMPoz3xYTatz8IW6u+hx4TDGqkOW9FsE1Xg4gd1C7
	x0Y24qF4UJ8HsmYbsHrJWDJ+cXAKqooWcz7/aIp2WwzPv8/4wgZnpOtk8obWF09GBwLkHJo2Y+2
	ho68DEoP2SMAn1mjhBOusQI2xhQ6LN0V+6+GSQafNueoGF4yvrTgXqSlfC5gzipp87/xU9Hlk0l
	KR3pDwNOrYf4KivCKF+i7odglKVls51lYWyKoH1hxOKKU6HeJFAoHGsxQJnE6zhZpLvHhehBKW4
	USLqcsuz1of2/7IH3l6SBnlU3AiIOhnSkMttsAnFNdw3+NquTX0sIEVkCzU3krIGBicz2Y2PcbI
	=
X-Received: by 2002:a05:600c:4f87:b0:4bd:b6b5:6a33 with SMTP id 5b1f17b1804b1-4bdb6b56af6mr107646085e9.7.1797864099118;
        Mon, 21 Dec 2026 06:41:39 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm167936985e9.12.2026.12.21.06.41.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:41:38 -0800 (PST)
Date: Mon, 21 Dec 2026 15:41:22 +0100
From: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack3000@gmail.com>
To: =?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>
Cc: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-security-module@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 12/27] selftests/landlock: Assert
 audit_count_records() before using its result
Message-ID: <20261221.8018a8a25339@gnoack.org>
References: <20261104-selftests-refactor-v2-0-c52f23f7ce33@gmail.com>
 <20261104-selftests-refactor-v2-12-c52f23f7ce33@gmail.com>
 <20261204.Eem7IuNg8Tha@digikod.net>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204.Eem7IuNg8Tha@digikod.net>

On Fri, Dec 04, 2026 at 06:07:44PM +0100, Mickaël Salaün wrote:
> In audit_exec.signal_and_open, the helper is still waiting on a pipe
> when we count the records. If the count fails, can we skip checking the
> counts but still close the pipes and wait for the helper?

Good point; I'll change these places to:

  err = audit_count_records(...);
  EXPECT_EQ(0, err);
  if (!err) {
      /* use the results of audit_count_records() */
  }


> It shouldn't
> inherit the audit socket across exec either.

Adding that one as a separate commit to keep it separated.

–Günther
