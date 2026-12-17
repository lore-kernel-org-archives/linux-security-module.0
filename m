Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527492;
	b=wzIE4bEc+FQiDTJY/K4MnVu8ELU+9yPfyZcZvafciUA+vajJunYWK2JtFc9Cpk+9xTbY
	 tHAKwdIFkS0XEbwJUaco3pH7L54jxCUS9rD9WL1uaiPSRRxn65/tbTEgviuHtY0zB2YdL
	 Dwdv3U7jHTICtoh8IRX7l8uQorG1l1ys9iRHQW7DQZClDmQ9kWyQte78krWJCUWvsDXVe
	 Tnjzqw2mx969UPJxpArp2SatAZQZrb3lG1RbPJfxVBGcv2t5odow2KERkf+wBoUdQxs2/
	 UEJM8FkDdgNLCfouEhTkVxffpRJZ7kFiIl0HZXrCjscLd5QqQS14noVfb6OGK6Ifmyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=b9tuEJM5R1+6ylELPIWk8kJsKJxf7IQcxYuE5tIqN5c=;
	b=uRoOC7WH6iAWhFk6d4MjCDdC6LUiefQtAPdcZPJe11RiRw/LI6x4tdfJ+EwPOrXqzbKT
	 F1ONUQyDjsnoU9ayF0Eg2nQT8WZEyAEqDLtXnLd45dddHQQgZFZpxpezdokMa260LB3tt
	 fdjOkPtE4lU8sCXXX2CyVwXqbmySYJy/IN7yNeU7t+wbPaHwhVXUiqRMM1FY7rzAvYFKb
	 CRrsxkXAKzsJ1ReIx0WnndrtWFxEuFFRAwlXEZ9Lbs427YGDk+IQJn2QqNZSw3hjrqS5u
	 FlYo9sx/d+Y0g9o9QkgsNQFvDNs/N5xVpwQ587m8HeoKEv1l8xN84xWyIhD/OtjeBaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Upme29bR;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 321AD606A692
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 321AD606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Upme29bR
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso9827895e9.1
        for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 09:11:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527491; x=1798132291; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b9tuEJM5R1+6ylELPIWk8kJsKJxf7IQcxYuE5tIqN5c=;
        b=Upme29bRynwk2pt4Q0GADBvDaAnb25bG+0z4P/EMjZScaTa7rnrUzZpEplOmltdZ7x
         VPzj7fxulgo86clIBd0xDBxT9LVCHe4xC8RSU93wz1QD6PHVTgXcWxGO2qUj3mDtL5XP
         RQT6oJDOno9OaGBQYCWUnpQ/f4VRAB13+24+Wimr2wJqOaDuI0aN4Q1iQhPjYLAZq78Q
         nrqxRALRgmLxHptZ3DVjdUWSzdxi1+E6l2Sk9wV1qvNLjFuYmrHroCG27kciHHESu22W
         RI5420NOu0ntc1nJsQuXvGlRzdAFaFp39Anrc6tJGz9OpDSu16CakBoQdDDaQLDhDUh+
         Zaeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527491; x=1798132291;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b9tuEJM5R1+6ylELPIWk8kJsKJxf7IQcxYuE5tIqN5c=;
        b=mOgSxdjRQDPuTLA/2uTr5DnlBuU4I4WOi0k85L6hfqBopzG9CvCGEcEUaxyXlPJqDR
         ZWhMX4ba8O+v2lk4ap8EIhHWBepSg6hM+kDEcALw3ZIlNqSP8XZgC6/o0GWgMCBoETzk
         3JFO7bEGaqK3ro5w8kBIOkoVPcViLZDXDhgfZeX7Mtt/O3KO0uTMf4P4egK2oKk41raJ
         BUBuX5B486W1XV5xvZGok5uY/8kVkKgxXrJ5bKcwUvKCHqQ5GEP8J59Uel3F7ujIW+dG
         dXqP1j50KkFc7/FSBciPWj1w5q9GxhmcIrJG9T8YSejVe206P9kd1OkVZxaD+CbtD1Ag
         vwLQ==
X-Gm-Message-State: AB4q+uF6Xnup8Clebg9p53uKS5DXr80hgg6DMcvvrf/lQ4Ybc7ty2a6j
	698IiKGxyw8hZCUyM9dW1mfQNCgWTRnlvILRxgIOv9rSgVwQnuIUDQEW
X-Gm-Gg: AZFdTZdsIkSQmRMUkTVdBzeKzMQo22jQHP15oa9g8uxq1mWplr7JWpJZRDTQqdzTtdD
	wCBE2/lMe9BYjfREmN8fuRVxs6r9rosBzEmQYhMQgx2J5dWsQRaAwPllqmvCpAc5wljDZUYgYgE
	Vm3amASiH6s4WOiEsO62Osf8FCrqFRUQar2/CYZMqZW1iAmSix6BkesMEMtkHK7rRb5iq8AC4TP
	po+1meLnmh8T52SvOrlx706aPEKNOcvnvmalpOVoAkE8goffw4wXOss1qapQugj+xPwhv6pzIUg
	my3WCkcvD+7/FJEGXOi+385mBplP1IIr5n6ZfoJG+HBH6jSjSuKTwgwVh5oEEaJk1nTKKLkl6fl
	OIA5vUpnKE055SuhHVAI5+KkFqFuvA29Wor4P7Z4ONarT4eoJ0Z5bPX3STHdYhJgLWXgeckT5pf
	xelUWNu38V41gGHKX6OvK/h3wAT7TZExnMXfJVWccEb3e/AOzAHR7ft0osAOhXPMFcGIcUDoDvW
	6PQKLR5SsFUzIeYBQo6Fm1yEy4eVM1KUwbgp9lqUTetjZ8GrlQCt5hpm07tY9IlgtXkv4p0yZOg
	J9myAt7Wtz+GGSQ6Fdu9MCfSfBH03p9HHe1reFNgdSpGe4oQryrel1o5n+8Ld6R+TaB5W4NQL7g
	=
X-Received: by 2002:a05:600c:8b2a:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bd9e0d8af4mr49807615e9.27.1797527490509;
        Thu, 17 Dec 2026 09:11:30 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3687802sm2937265e9.2.2026.12.17.09.11.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:30 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:10:54 +0100
Subject: [PATCH v3 04/27] selftests/landlock: Zero-initialize the buffer in
 inconsistent_attr
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-selftests-refactor-v3-4-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

This buffer is passed to landlock_create_ruleset() a bit further down,
expecting an ENOMSG error.  This is only guaranteed when the buffer is
zero-initialized.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/base_test.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/landlock/base_test.c b/tools/testing/selftests/landlock/base_test.c
index 89c0d96607de..0bf8632b725f 100644
--- a/tools/testing/selftests/landlock/base_test.c
+++ b/tools/testing/selftests/landlock/base_test.c
@@ -25,7 +25,7 @@
 TEST(inconsistent_attr)
 {
 	const long page_size = sysconf(_SC_PAGESIZE);
-	char *const buf = malloc(page_size + 1);
+	char *const buf = calloc(1, page_size + 1);
 	struct landlock_ruleset_attr *const ruleset_attr = (void *)buf;
 
 	ASSERT_NE(NULL, buf);

-- 
2.56.1

