Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796847625;
	b=dT22VrNQ5/at+6lmkIgaHSzwxjoSvjAZPGTwDONBxrqPDzymv3ReGodyDY5FQk6yVYwI
	 Pe8WdsFW7FD7aFPMHwoVz768aCB00etHwZoiBSxLvfmxJeCEcq6NGLlLwHn+iqrBg7ztz
	 UrnSn2e/ExkBt9R5at1WXLCuMp3K0MktEaa8h7BerMQ7dNtdUm+IjYPkPPYLk9indZSp/
	 ELrqxAwcTCjBTUO21di6VwNQK2UYu6iPOoeNx5hG94qYbNUYsl5r6Uk7JpR2ugRkilFzF
	 rGNvMOhWGHOdvNSBkTlXbM5JpFUo7lhjHfoxM0F1GdLFUmqp3MKQp/aXNbqMLk3ZLIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aJG/NKrsBJv4JmI1u930pSjgb1Ky2h18X+FyDxn4JPA=;
	b=doauMItezzXdlUL+5B8GhYVqBhU+/MwCXHdkyjK3egUtffIGdhtB3pfkpTYjbMuH8y98
	 c7AxPAKlf/BpzzumJFEeQDo3N2TwT3Hl9B+SFlRkIk9aBqhQBgnAAh7Kn0OkoZs1RE+3g
	 B5nsn0vQMgJOQD6rsruXB+V7XAZbHZIqMN2TVR1jHjoBvJTGv4xHSyeX28Q0Z5f9YwO7w
	 J5LyqC4JQh+2UYjZT9cWOOlhDme7yc8Y7ovA5UI/0OS1dHES/lZHGiDIuqt8OhPJtTkE+
	 haln73ZRiLvJ73jTC4qljFnEubbomlYJV51hYdqDN2qoAfdolx+BN1sRWbv/ODHbrzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=JFhdqVQY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E98606A323
	for <linux-security-module@vger.kernel.org>; Wed,  9 Dec 2026 20:20:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46E98606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=JFhdqVQY
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f02f04a426so12504115ad.1
        for <linux-security-module@vger.kernel.org>; Wed, 09 Dec 2026 12:20:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796847624; cv=none;
        d=google.com; s=arc-20260327;
        b=Uvr0z4yVMR9WOqyuyOEY16buCZlciwHFFRUNPPEABY3+egg9zPlsZQdPjMVrk8JlIo
         jiZv1VvK1XGoLiynlKcV7ZCdIGLxGw8u8625NwDcF7JUKVehV8+gH2ghnX3CruoFpQtg
         fymkPJd/F4MZdgzSZ4wGotumQftui4sNBmtFIp1CeB0mKMLkeK+x4yjNFtRo8mDvXzw1
         4l6zr7YOXIzCXcCr6aaDzCeHBn9Z9jtMGUwHbblGdupnHN/OLTEsm3cErSA8/Wl/oEww
         huUo+RxX2o883tNkLZb+JdZBHRIPOldLmfjyOu0OVKLMrdU0FQTwXo9x7NVYQ82L16zn
         uKaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aJG/NKrsBJv4JmI1u930pSjgb1Ky2h18X+FyDxn4JPA=;
        fh=mlyexTIJjrZLJXkCc3TRBnf93QB4J58B0/k78bT79nI=;
        b=kr1la2aEfAqJ5imRtJrTkVYGgMLWob8uzz70AEq3gk7XgQMwukCUg51v3TotqzrhT8
         aIYNeMqPX0mCkyAVJ3sTn9cHh5b7QxcI8yLORSTrjczCuMr1QEEc7U0S6QZ8QO1qC9Il
         TQNizF/MubtaoGwyWvwAjoSfsRWDZ2SrIYWAvok+wRI7VEDpdDtnGrTMtAqTNGsJna3n
         Mk+dZrm43EjBM/zaisL8XbRW3QcM93gvYtP72AEKH9i/j/PkFR7VpkuM6Vah7mSlVjhi
         2eTu+tpeaRGCaKLooPZY3gg9JMv7+MUG2ByWLcXB8qN9b21Qsk787zp9z1l5oJF62Dcn
         eW8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796847624; x=1797452424; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aJG/NKrsBJv4JmI1u930pSjgb1Ky2h18X+FyDxn4JPA=;
        b=JFhdqVQYmtVkA8lB0trpFjhNr2azYUrE4wH402YPt/PXWqi9yqy8TB1J0l8nR4ep5w
         FG64RDkqjFIYVTnhSCFeLEX4bmDhtxzIvbxrsjJGyPVye2FIRcK/DxHzspG3wQGaQmPF
         vhgwhQBrO69/YIh9AKdNl4Vq2BmqmhqKX3i/IWdaV4PlBquKiG1mIjSv2YXGqv9xeHTw
         FfE1S5l+1V7rSnZeNEXM4yvd7Nj62I5WlUuHpUvHUgmyKWNjxlGA8FQ4f9qAuanJSQqX
         AmChUVuYllqAXfO6EKyFVF4NoIKecgvr4WW0OT+eLdhoPcbPAQKIrX8loq1+HAw//gAD
         Oj3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847624; x=1797452424;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aJG/NKrsBJv4JmI1u930pSjgb1Ky2h18X+FyDxn4JPA=;
        b=h6SvWwCfxkD6JZ3Xhl7tVLLa5GzfjE/77zXK5s6ZzvgCL10Q/8opsPGfKxvxwTlyG7
         uojuQMgsYY4aAjiD7ussQaSmxx1lnFTsv1uJ6uB8BkyNNSThgq1nDSh2CcfQgJpFf4IV
         QWOwcopNCBViEYIpMQP7wK0n/Y/pBkb4bWI3jPv3gTAxNCcl8ZhTZOWwLnVWnK186nDF
         2oqarFE6fV8r6dRwT2bubhU7UShUnS1qfMiraV/DV6hHXu+uBuISV3F5AJ50aFtHaDxU
         VHWIbx3RKtSPrEFIiTuNFCCxI/PsqdZY/n9umJbpJbW7qLNxM8x4pmEpl+D7A7WgpCG+
         I76Q==
X-Forwarded-Encrypted: i=1; AL+hErG4jyQnCko9teBEEXKnxmBjZL4CxWftlcKkxlobQtNxvXSbRwaPX91DH/PzP2uBy0xY4jVTrysfU0YwvnlaVA1LlZqFsBI=@vger.kernel.org
X-Gm-Message-State: AB4q+uERueBfDzvtQH/LOrAkMN88vmyHakUGYzjie5BXmZ6LDZePgmOB
	qm+OVbfZxO0NencXpS/3l7mrKwpbKUVl1Zs7SUz9bf9OuFX+8rzvYVwYoT6C7oMXTPwv0CdRVAQ
	vzTUHTHvdxIWVsnv8TmNvGBvOyBMjiztN59S5Q6y8
X-Gm-Gg: AZFdTZeg429NGLWLLE1hVD8iedl/ikR+4mBZ8FHc6xyqRZfC99GllRNTE895faBu3td
	dHC0IAYdN54LBz5tWBFcPJXCrOPVmPBor+Tt6eRnHaMDCsI9YhsFJIyHKItCbqtJBXNC22xFM6a
	zQEk6fu7/ZwCGazRLwOn7pLvCRmtSX2gS3Jy5BxDK6zfCtvYHQTJJKRAd0JYd/HF7IeVFux8PaZ
	MxZ8aTvsMq7MUVI9BTsXtYVmsLjuTEj0ptWOPhNa7HrEBsPDe+6HUiQDRMgk/90EiGWBK1cTdN9
	AaDxM16aFB9OHweOsq0cg7D5l8+9QBq+m0XaPm7jsczSVm4iFZBHahRcU2oOcTQHZGxLtTeE6mR
	H0+bZgPPPe42/8x2MWbYPsP9G28D4pDda7QxRi5RXzBp4Zp0rIuQP24bCwXuqYOyhiBQy
X-Received: by 2002:a17:903:18b:b0:2ef:e8f2:ba28 with SMTP id
 d9443c01a7336-2f42c556443mr41160565ad.36.1796847623729; Wed, 09 Dec 2026
 12:20:23 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207114433.2340643-1-caixinchen1@huawei.com> <20261207114433.2340643-6-caixinchen1@huawei.com>
In-Reply-To: <20261207114433.2340643-6-caixinchen1@huawei.com>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 9 Dec 2026 15:20:11 -0500
X-Gm-Features: Aa3M54owmuuIIyepniIMywp02yzFVEgISTaNeLHCMQ4McxfLNFCSXuWc4EL9DAk
Message-ID: <CAHC9VhRF-8_nNWYGNobgMsXKXTDMwB63gugN25PTDNCgJWvr8A@mail.gmail.com>
Subject: Re: [PATCH v5 5/8] lockdown: drop an unused include and move lockdown_reasons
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
> linux/export.h is not needed since the file has no EXPORT_SYMBOL() usage.
>
> lockdown_reasons[] is only used by the lockdown LSM after the audit data
> was removed from lsm_audit.  Move it into security/lockdown/lockdown.c,
> make it static, and drop the now stale extern declaration.  The existing
> enum comment in include/linux/security.h already pointed at
> security/lockdown/lockdown.c and becomes accurate now that the array has
> moved there.
>
> No functional change.
>
> Reviewed-by: Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>
> Signed-off-by: Cai Xinchen <caixinchen1@huawei.com>
> ---
>  include/linux/security.h     |  2 --
>  security/lockdown/lockdown.c | 40 +++++++++++++++++++++++++++++++++++-
>  security/security.c          | 40 ------------------------------------
>  3 files changed, 39 insertions(+), 43 deletions(-)

Acked-by: Paul Moore <paul@paul-moore.com>

--=20
paul-moore.com
