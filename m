Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938629;
	b=1EqVnb4m89bEx4X2HxrsETLha6VZzQrTB86786cjfzdi2QtADNlLNhvg15HfFsSGrobf
	 CA47G02Ae8DfCdh+9xtJLlMn5eOxCmwqCAF5bGcsbNYjabcNHUUhepH5xCxH+HBHLAkLj
	 WDixT+1zN/6mVajlOh/Xm3zamX28OfLavFvrHYxXJl7UiqjFZ78L0FoONOj7qCDw3ZxmX
	 eNygU3mLT1/LpC772Z37G3dToOeqi1unFZ6RzWbqUWvG6tz0Bq+ncGBQyANkIUy4zkf4V
	 84GfSXKnJzVMLcwJx3ZA+A9plwwc2wjCXoeTjNpMm3K0OeBpdZnsqobF2jet0lZB1kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=gYjX5i+yHsR41pmpIH4rICMVH6r5sVGZJ0nxOD7Pqs0=;
	b=VI8bBponYfsnR2dcg1TOsnMP7+2vMnC+0TcVHpnyVOw0k9QqtHXlkoxSb58ruaXu/2Dc
	 79jUXAlFh48W9YKos/y9CzA8JxyiswcyofzbAwmTk2vbhJTmncnj2MPwMkeISjTQup64V
	 HIagExL3SzSsZ4eGh6Wjtrrm+0FG6T0q5hRB+CSZwDYlYuo9WZoGUJ1J6+9yDtsj+YoUT
	 xj85TVttejCRIqQwr5BAt7j1x/6KxRoHjNNHRl/J1XZjarfv8jBHPICAhFDwqFHjLqYch
	 OFAh+89vqLGWzsCdhD2tRpOvCdtQcVIOzXf9vQx10enQXmItopHCyi8BpyRNJtUz/dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=C5W76bQn;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8BA4606A31D
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 21:37:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8BA4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=C5W76bQn
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-92123f02faeso2729686d6.1
        for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 13:37:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796938628; x=1797543428; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gYjX5i+yHsR41pmpIH4rICMVH6r5sVGZJ0nxOD7Pqs0=;
        b=C5W76bQnxNmGdw4amY4IREmjLzOVFRWyo7JHrIA+EywznY7iD+8xMSVBhHWQIpRQRv
         a1KXVOLB1ibIKlg0VLFVJ3BITfwu3ofmCIRIqjGeCuJzvLmyPddgF5a8rfiv00uhh7Ym
         UEDpAW8+szNo4BxGCfYDD6dUr1WM0siKs8kJ4DK5j4FNDTm9ihga5hDmA8Ip4edsRO6/
         VqNhu5WpzFbrmGktjBtrCRb11arlIOT3UnXDuBbPZoa1AgJ0lX1XhqCBcIOBZ3NeID79
         lVLH4BGDUqbWxYJYvDXO+wEjMNQV/vSuQmS8yRHm4DTV1OHku09r1XIR3+coVCmPSUT9
         ZnrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938628; x=1797543428;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gYjX5i+yHsR41pmpIH4rICMVH6r5sVGZJ0nxOD7Pqs0=;
        b=ycDtfvHKaZnvTGNZT8tZfGbEpWihUEcXu2j+t5dFvmTY0hQshaizW51s1T1cp+87tn
         98yv9S/p3SbQRw5QDL5UDyPm9DOyWiX3DRvzqWihTg8FOcmHGfKEnr0EYZ9DrgfDIG+T
         taJXavLzkCo6JWTrxMONQacNIoR/9aYDglhRo4tuIP/1LQdxnveRZ1F/APxs5n1ZO8OM
         uSQVwyQ2evihaZ4RHgxXo41QS3r8kP1kjWW5FRnH3y67krwD1L7iPNdFV0LbwiqFgPRL
         lImyW6TrnC938ggsiF5QL+uNMiu6SgdhGZZNr4HyBXsLMlr6P4puj9giHiDQkQ/ftb8c
         P9rQ==
X-Forwarded-Encrypted: i=1; AL+hErEkrRwwqAtRFltMN36VavDlQsXy7gMeGjItfQlFkkSB4gsDebW0V+5ZWlcjN5Q5YeudgXh3RKXAlHT5E9R6zGZ/taXOdxU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5YQ2h8k2XAzXMcfRukZJMrgTg/K9cVbxgNH5RyN+GQSXyHm2v
	SJ+c4YCCr6RC3GP7mcsxTZjEelxuWqXL8dSM5S1czKN17/iWNdQ9QGk+Y9YtkUtNsw==
X-Gm-Gg: AZFdTZdqEby+iI+zjvKNOcGvCQ8a9bVQh/ct6kX+oVgmUYoNmqdmgewGiC2RGiSMEbq
	TZHjNJ7g8jNVw0BCRnvjZj2uE2wH0II7uucDCZrbDpUZD28IFgLquCDjv8rtuFNNVisQqdkOHIV
	Arx7MynJgVnXOzhXZOhBZmnzuBmrDVElsG6G/YoNsgbOMsVfYtpzBjLUJBPLewvhfsHmaK1tNWm
	q2ubCCX60fzwPfXcYze5slz6+j6rOqDHRIC5uHZHAZxIOEn0T32VS+vcCow/6xcinYSToV9VDeM
	7xGJ6QmyGu6NjEi4qRqJQYmVbCJUL7EBlkxVimsqYw6JQXf0/wVx7EvDluY6gRiQLnJr1ujKo1V
	Cu5nKY02HVaLcrH4oz6mSPuNp41pxv/51MRvekv7ww76egCDuMZDCfRwh8qKt5Vhb9kOFNdbXLr
	mzbvd5YW4HwRVjaMFvP2Xfw1hGdIriwgFFBwYU8exEqfz6Yksu4DNmwSuzQYT7ZAzEkkfLl3n9L
	cVXQgLgpsELE0MKJ43UMqH0F6LHj5i+sWj21Tg9c57B9uQUvQmRU34/G/hPqu3egnN6lTLqv2Jt
	sJvSaGsTH6omGVzBJln35QKvZqq8rM/CSY0uLTkd5/58oRnRSAuLn/Ix7fg16t8DCSU0fCDttzQ
	DLnn8cWjbrUN1BF3qpnJxz88mLbjH2Q==
X-Received: by 2002:a05:6214:ac3:b0:921:18e2:4c2 with SMTP id 6a1803df08f44-923e5704e34mr6771356d6.36.1796938627613;
        Thu, 10 Dec 2026 13:37:07 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1198bsm4581756d6.38.2026.12.10.13.37.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:37:06 -0800 (PST)
Date: Thu, 10 Dec 2026 16:37:05 -0500
Message-ID: <c33bee8b712a08f8fc1c294f949d312e@paul-moore.com>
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
Subject: Re: [PATCH v3 1/6] landlock: Factor out capability denial checks
References: <20261118145217.2551053-2-mic@digikod.net>
In-Reply-To: <20261118145217.2551053-2-mic@digikod.net>

On Nov 18, 2026 =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net> wrote:
> 
> commoncap also makes capability decisions from LSM hooks other than
> capable, and the following commits add Landlock counterparts for them.
> Move the check and its denial logging from hook_capable() into
> check_cap() so that these hooks share it.
> 
> No functional change.
> 
> Cc: Günther Noack <gnoack@google.com>
> Acked-by: Serge Hallyn (AMD) <sergeh@kernel.org>
> Reviewed-by: Günther Noack <gnoack@google.com>
> Signed-off-by: Mickaël Salaün <mic@digikod.net>
> ---
> Changes since v2:
> https://patch.msgid.link/20261117101157.2520463-2-mic@digikod.net
> - Shorten the commit message.
> - Add Günther Noack's Reviewed-by.
> 
> Changes since v1:
> https://patch.msgid.link/20261110202436.2408244-2-mic@digikod.net
> - Add Serge Hallyn's Acked-by.
> ---
>  security/landlock/cap.c | 36 +++++++++++++++++++++++++++---------
>  1 file changed, 27 insertions(+), 9 deletions(-)

Reviewed-by: Paul Moore <paul@paul-moore.com>

--
paul-moore.com
