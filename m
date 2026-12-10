Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938632;
	b=h2NYviDF+3pWvlXT9/ABkiAsuqNZO2kES27F+cr0hbPgbAS1QYadO3EfrK8ly2u/5kcb
	 DS9iGAa9isBMZtYpF/5am2DJ8ctF9HVdm+3R6DX+xY41H9QU182nd1/USQivF2FE7b5NR
	 wBXUqd6WavlX1JkDcAqUqI2M0NfHLAoA8Ifu75J+fwXEA4AjvGVzc3ZfTSLwom01/i9YX
	 gmCjy8w930KpPbyqLJZTuW5YZVmgoKqvDlWe7Qukh5EJ74NO8ovOIQJbBQadgfzkTjoaf
	 WKGzvZ3DaGxv97M9XJdkIVnKLUz7NmpmiiyxMLgRh+hp8vxQE39VDLO3XgnTWadT7wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=JH5zTmL0C6OEqwENEhLt4akC+5ZTZp2n/AkXd5LlliQ=;
	b=t1GbMnJFqFoYvy7J96DjnvKzlBqtUuHpqPk1Do7529foyHKaZ/9vlxfs6F0bi9kV2RY6
	 W38AWk8+8B794iB/wvIWMIxL2QuwltTRueW9jM3B+N1FwQfXQCk3uFhilVVla8MHjnv48
	 0CRKHr2ThzlJw4vYvyCWOiflsCeOtySqP05nd4bJ2zzXDoDFWADKNniKFsTKsS07pOu28
	 RyEZp03Ca8Q1s5R/REXkKfziEaufXJu5VFRW1PNYe7CQWgI1vkF9XWAEfeXrjATUOS/bw
	 CtgOgvJVSEY3Tl5LwSmvIiWSqHp/H8qo7lA5CB8nToJbuduUxAsWJ+g5uThjF3/Qdww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=UCjXhFuh;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B13B606A681
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 21:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B13B606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=UCjXhFuh
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-9213922de73so4029476d6.1
        for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 13:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796938631; x=1797543431; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JH5zTmL0C6OEqwENEhLt4akC+5ZTZp2n/AkXd5LlliQ=;
        b=UCjXhFuhI5sfDxP33nAF4hp1iclQS/dkRFsFPVsTAwBwD2GIK4J9FQmg3gyQ7J8BPw
         IUly42LPU/Ovw8/I2gqPvkHgvp8vfsAbgVw01P8KblY9+xdKr6Bnf1716hhrbPjtQWmb
         hb7dQ1o249QIc3WE6LaiQwqSX5E8ovP9hbG4GZYm/EY7jMHYObjC1vd8Q4PMXSfhHoc2
         yLfesHBG1F1YrUFyBwb4SNobvNUxorCywe7V/9nLx9WyAE5I8S/C6ovKM1vbjaJomKJK
         XJ6TzJR5Z7Lgrdk3bCZMaGXNIktocuEXj0C3XBnj7xELwcImgSmSwsxOFj9vpdoxMBWg
         x9bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938631; x=1797543431;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JH5zTmL0C6OEqwENEhLt4akC+5ZTZp2n/AkXd5LlliQ=;
        b=m41cRB/GXi525F4LxADulZC6r6kfKPw2Buq0PmMuZUffdR0Fn0iHkECT42rBGgCYDT
         bKM5rCYtgObGoPfdf8p6InuyOI8ydDPbe5ytGTR6Ncdon3x7JNTMlwC8oZljMarmPPnR
         XyrR76BATTrv4VzIbglu8RPacy607pcvz9qx+pdXIZSzxFlTu0rlOiFtOiMvscTzFrgt
         yRQlaI3cwX1GfaI8qMmZKm6ADv64bz4TAg3bjX8ic7UgLLCYqs/nCepfwpZeEsYcjCnY
         Nll65A1tgxggEUMcwXYKzyeNfeutXE5qkR0ZvFK8TrpoJCRf0A/3/RQhLw+HtKdSuhoF
         KXjQ==
X-Forwarded-Encrypted: i=1; AL+hErEM8kcK9oQX+zAkk3v20oqDp1zSdEelTomDYjTmamOX6ivZYRsoVjjzfKkYPvWZO2YxDAUk7QV/dOAQBuLkNTQ450cYakk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+iazykWl+99UebrZs+PXSNbPFSjbqz7aoPSTuqNIXl1XT0ye8r
	eox2Dr1TMozIxTX+2ky2YqKO5ADUOKDNAHz+8YMniqSwz6ogmW6eBNDmgsJ/wTVvsg==
X-Gm-Gg: AZFdTZcXhPBwky33oAwClkD859aWPviq5EKMyJ1TKhUGO4OnDfPoBgiFbWC+2cLviSv
	+TuKJHekvv9MbL4VubbtnF4D/0qOpCoJhI3Jgnzyvb9IW9riiZRTcCyJoyISm68w9z2y3cchU3E
	9DvQZ6kqpizumvg1KwHlYjTiDWwUPZY13l0mm4TtMGenkkMzHiRlsX8tJHvXf0QRLEK39yOu5Ug
	e2xqxH/yqWmZtf5sg1kgqPmRGdVyltCXvAkCRMagWXbaZYaFkP7v3T3di7kNARPMgm/2FLqLci3
	nGhZT2pxX1jo4CdYs+hDh4VAUfJasWApLDSghSReQGZsDE4y2KeOsf1VpxBQbzP7h5460/Hxus3
	XazPshFKMES4EJUM2/UBHYRGq9pRCKOUNoj0LsaqaFEInbIpsvI7EBBD0sF3K3lYFGVQFOOqnt4
	kiVPq4jpHc/NYBCKV+8Ql+pozoNswzRrUmpDqXjtnKf18y+ayuJpJqKgprGk+o38KkI+m4an9/I
	gPpBtsTDb89MDbWurthjWD98Ow+32lJqVcUfodOIbakw/BMJWPvyFRQO9DDejdoVcr41I+b+YrH
	G1jTtT/03R7oWKjWTNqB+t5iXL9eOtMtoZA2I2Oe9owIhzpjMLL6pjzAmYV/FB5AAof5QSZ3lTO
	Mv/3H+YD36oTYNJbViuLPX12hnP8DnQ==
X-Received: by 2002:a05:620a:178c:b0:949:74d8:4715 with SMTP id af79cd13be357-94ae6da9a13mr49763185a.52.1796938631439;
        Thu, 10 Dec 2026 13:37:11 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae5113766sm60448085a.43.2026.12.10.13.37.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:37:10 -0800 (PST)
Date: Thu, 10 Dec 2026 16:37:10 -0500
Message-ID: <9d81c4e101a8088b8ddad7ee5bb7a37e@paul-moore.com>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0 
Content-Type: text/plain; charset=UTF-8 
Content-Transfer-Encoding: 8bit 
X-Mailer: pstg-pwork:20261209_2027/pstg-lib:20261209_1724/pstg-pwork:20261209_2027
From: Paul Moore <paul@paul-moore.com>
To: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>, =?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>
Cc: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>, Ada Smith <adasmithgt@gmail.com>, Hungyu Lin <dennylin0707@gmail.com>, James Morris <jmorris@namei.org>, Josef Bacik <josef@toxicpanda.com>, Serge Hallyn <serge@hallyn.com>, Serge Hallyn <sergeh@kernel.org>, kernel-team@cloudflare.com, linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org
Subject: Re: [PATCH v3 4/6] landlock: Mediate CAP_SYS_ADMIN for the admin  memory reserve
References: <20261118145217.2551053-5-mic@digikod.net>
In-Reply-To: <20261118145217.2551053-5-mic@digikod.net>

On Nov 18, 2026 =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net> wrote:
> 
> With vm.overcommit_memory=2, __vm_enough_memory() keeps the admin
> reserve for callers with CAP_SYS_ADMIN, which cap_vm_enough_memory()
> checks with cap_capable(), so a domain denying CAP_SYS_ADMIN cannot
> withhold this reserve, meant for an administrator to recover from memory
> exhaustion.
> 
> Add a Landlock vm_enough_memory hook that withholds the reserve when the
> domain denies CAP_SYS_ADMIN.  Like commoncap and SELinux, do not audit
> this check: it runs for every accounted mapping and only selects a
> limit.
> 
> Cc: Günther Noack <gnoack@google.com>
> Cc: Paul Moore <paul@paul-moore.com>
> Cc: Serge Hallyn <serge@hallyn.com>
> Acked-by: Serge Hallyn (AMD) <sergeh@kernel.org>
> Reviewed-by: Günther Noack <gnoack@google.com>
> Fixes: 97c8386f1d74 ("landlock: Enforce capability restrictions")
> Signed-off-by: Mickaël Salaün <mic@digikod.net>
> ---
> Changes since v2:
> https://patch.msgid.link/20261117101157.2520463-5-mic@digikod.net
> - Shorten the commit message.
> - Add Günther Noack's Reviewed-by.
> 
> Changes since v1:
> https://patch.msgid.link/20261110202436.2408244-5-mic@digikod.net
> - Add Serge Hallyn's Acked-by.
> ---
>  security/landlock/cap.c | 22 ++++++++++++++++++++++
>  1 file changed, 22 insertions(+)

Reviewed-by: Paul Moore <paul@paul-moore.com>

--
paul-moore.com
