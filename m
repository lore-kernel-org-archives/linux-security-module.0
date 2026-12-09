Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796847565;
	b=S7EqyH255LFWA95xWrkdjvIS7yHswAZsZj3grmrI2If923jgcXy+WOgJzPk5mpRMRS8t
	 lQ+1lQfrz3mBfu0Knfr34s+5c9lcTLBR7dkvLVbDKAvfmQI9mFEWiUNmErswp00HRGYkA
	 IA9gYqoCd2fq9qwFCv2yXpxGB94mQkMyYuG1IgUxg3sEG0iwU0CAE62pEm3ZgcwrhrNFx
	 ZAHliPNgckTvigFy9EWAr7xvgXCn9oxvmGnyevznVWaDe6SS7WI8scQCDT59ayiWSY3sU
	 8tje5ZTQaRhQTUPvse5/PX8WLTUhqF5sDE3yDqf8Ix3VXA/oLFmSsbXHez2FOKuXE1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yCYhdprR4+LQyue7D1eM2va2AE7UDIhk86ewQ4WXPqA=;
	b=BS/0Tznn+omHLNdHgj/Il5XvnTQYRZ8PTIzf5d+nFHxROuLi8kPkcDZUQwHeVNBVEXy1
	 jSM2iQnUgqIBjCaTeNoQu6HvrUNlH1C7vN2eN4J9yGHmVAtTqIJG3YvHaXD/dz1LjQtDH
	 KxoQwPhctI1+pMeAfdIOS2t+GhstTUpTBxqlVEQbcZMr3Z/z0Yzi4v4fHz45I0yB72qHg
	 e/3z6Tgwp9oEg97WKX5OlXPEGVqMGXXzGJt1mclGJsSPAXuYb8dUitaa517BzCdh06XUY
	 BVeK4u69tlLTRxw9ZoId3boNh/OtuKvuxNx2JoWmbRb1OqFEGXgSDKfWXzDY1i9XXRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=c473jT5p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA546606A323
	for <linux-security-module@vger.kernel.org>; Wed,  9 Dec 2026 20:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA546606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=c473jT5p
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f1d18fbb98so10031015ad.3
        for <linux-security-module@vger.kernel.org>; Wed, 09 Dec 2026 12:19:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796847564; cv=none;
        d=google.com; s=arc-20260327;
        b=ZNIgqqa9Jr/Ezc8v5Exe5eSI0Wdg1Nq+ZH9dq4GFrDOBmFcD2uDkxai+ZNJKSJ3NJY
         8swsinQ971aFozLXNcjlvjDXmGZPcnW6ixdh9KOocQXBhhrQEDTKrpI8dPzFU5yFxH29
         vP/aTRa07F13x2HLIrt0l26koArvmPUIhkfJ3h8I90Zir3IusyhiA+dVljPHiZDOo+sJ
         2zvtvCCKnSR55WdHkirs10aLkpv68ttDjWjjtURppSbbQ5Twu/NCuxk8FXolMgm2zYwL
         Ru6z6vvLfT5WxEw9kCsY0fvG+qlKDeU7Jsp/xG5QLj6GkywSyTENQ0Sj2tUHgdDEMv3Q
         K3og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yCYhdprR4+LQyue7D1eM2va2AE7UDIhk86ewQ4WXPqA=;
        fh=nvxqPWgIW+AN1gErR0eqCPQsK3TiwNp1KfQOV9YCfoY=;
        b=OqZBtqHgYLy+AUbIkvx3wzv8ubf1T0TMY0LmiIP+GL3f0bkv6QFpKp+gMewOlD1bFN
         uFfgKYj1rFhsj5Qil3QGejMOIaxnoJ7ezseAdfsodXwpT+3OgQLfxdB3QASaaE2bB2H0
         prVVsOT+W/gEYsIAoyllMdkgqA+Kvzzxhmfb0fv8+9W9o+D97CyPXrignqG1fZ6Gk4hm
         tsqZD6bO+C0OxzbZN+aYNyw0t+8JxSCwwKkWoTO7Q22Bg+jLffj4TU1i0NxsMzuIkXJi
         Hb31YyDyddA/xmhMSv2pEOZWN0vyj6nVMA39PK5zzUWlcp8d4QOm6lCWeuejsROZstbI
         PmXg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796847564; x=1797452364; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yCYhdprR4+LQyue7D1eM2va2AE7UDIhk86ewQ4WXPqA=;
        b=c473jT5p2pZYiFYPOD6S2S8sPcjDgrk8cQ19LfkZYipTsYV/5OpiMg/bVK9ZwK6rHR
         K+B5m5drkDv22bhW6y9UEeYAPGbeNpju7JeW7TQbcwotJuBfh9HCStaddfWD4bU3VZIa
         yJQkmZaIYb2zYsUBIzg9+ZbbArWGy7qPvgDRAKlj8brT7RloAolxZuCEBjv7NwjzQwC3
         ozNhGhJAiyyIdL8QCwevWRquCL8EuMLJzlrbRyY8zokLDjz9h7zcodd/N2OoNE5P/S1y
         hMzRbJAMK8R0FiR2UfxiE4GEYfpgHtVct1eaX2QPOfMmYnJQQU6v9/4qYtwKY7MmsgBE
         VZLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847564; x=1797452364;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yCYhdprR4+LQyue7D1eM2va2AE7UDIhk86ewQ4WXPqA=;
        b=t0Hq85d5322aueMiVHOeF2AoVXgOkW/6tbSZerqgSBk47bJJbrHeUKftfEcBIvRuVG
         ZG91UtahqOqmyGGd6kabi35IPV+V14rgSL7a8ejiXKhc/wlVyvkT9pN+9M+ZtbpHl+7V
         Hoo3Al3qtXyojhPoIwTtWO/WFrRVkCfEUdgfMMi8wDckyEucueOejGBfG9A5u/PufS2I
         Qq92AITzny1YQHNgNNx0aOf6bYndZuk4fOGdOSyhfiry1npZamyxfMBQdOPpVgTHefMg
         tmSy2bzzFQ2+soAJZup8ICBUkkMvMirUUSR+fjXOaZuwJNWPky+CmIjpTJoEB4DaDdV0
         UAtw==
X-Forwarded-Encrypted: i=1; AL+hErHefzDdi+IKImsev4T5UuAmRPS47ls0K7wJKROm/uXZb33ekEha5Z44lFvUeec2NnZTz071tFLLCTkDfoGtUzJdIr/y5zk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHf3ovsC1tKfaUiRxqcCz4CHvUpBF02uXWE/rEPXXcEV1DguOfO
	t8b6x6NqknZq9+t99888sMthKcULgCZl+GUlwNRzdprY6sX//Si6HRvAoylyhS+WSvOaf0c5e6/
	C2ENJQrZTZht9GOUdDkqT0vLWQMalLI9URhf7W3rw
X-Gm-Gg: AZFdTZd+/Nm9iWxpY40EMbFf3lZ8zo5o8t1dPNBlvPooZkhtZ9GUXiDdM+tCSOv6O0T
	sjQQ6b47rvfkK1jnjQBuB0pd6/84H5JWMqntUPDaPbz/WUl77mMoEF9KPgITgiN1AjcFp8PFok3
	1NWs9DT7vnHZ5VEc9Uhne5abgU8NU+0EtIM0gTLsAio2sDPlQR9JjLQlOX2jZk1UQTTqiCrTj3N
	9bzsih3OBQdvWDT5UryiTzF6uQO4h/ClMXfO+VezzYrb8j4UgzEtRyPfQl7wDP/0gkZwYdyYJZP
	uo0JqfGVjWXsXS8CXpaqRUPOXQOY87mTX9UvWUr6DKAL5pImjjhOalM+Jr93IS/bAncV3DnDp2M
	0OTnfOm/FwtjKBZOXKWbZKTu4TPUuIbqgdqMJo0jpGuSV7nqQH+TYf+qQtvRHipczhvdB
X-Received: by 2002:a17:902:f60b:b0:2f0:6576:2815 with SMTP id
 d9443c01a7336-2f42c34b922mr38269465ad.1.1796847564184; Wed, 09 Dec 2026
 12:19:24 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207114433.2340643-1-caixinchen1@huawei.com> <20261207114433.2340643-5-caixinchen1@huawei.com>
In-Reply-To: <20261207114433.2340643-5-caixinchen1@huawei.com>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 9 Dec 2026 15:19:12 -0500
X-Gm-Features: Aa3M54p2l8WDMy-AuAmfthS4_gazSOfs3anQSDo6sKOTBkN8pF5jp6qcJOFL_xQ
Message-ID: <CAHC9VhQR3gkf5H7hc2uG+nGHCvJVoDg1vQyv6G2SDx1_usAVdg@mail.gmail.com>
Subject: Re: [PATCH v5 4/8] lsm: remove unused lockdown audit data
To: Cai Xinchen <caixinchen1@huawei.com>
Cc: nicolas.bouchinet@oss.cyber.gouv.fr, xiujianfeng@huawei.com, 
	jmorris@namei.org, serge@hallyn.com, shuah@kernel.org, kalevi@kolttonen.fi, 
	maguicai@kylinos.cn, linux-security-module@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, lujialin4@huawei.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 6:13=E2=80=AFAM Cai Xinchen <caixinchen1@huawei.com>=
 wrote:
>
> Commit f5d0e5e9d72d ("selinux: remove the SELinux lockdown
> implementation") removed the only producer of LSM_AUDIT_DATA_LOCKDOWN.
> The type, the u.reason union member and the audit formatting case are now
> dead, so drop them.
>
> Reviewed-by: Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>
> Signed-off-by: Cai Xinchen <caixinchen1@huawei.com>
> ---
>  include/linux/lsm_audit.h | 2 --
>  security/lsm_audit.c      | 4 ----
>  2 files changed, 6 deletions(-)

This looks fine to me, and we can probably merge this regardless of
the other patches in the patchset, would you like me to take this via
the LSM tree now, or would you prefer to take it via the Lockdown
tree?

Acked-by: Paul Moore <paul@paul-moore.com>

--=20
paul-moore.com
