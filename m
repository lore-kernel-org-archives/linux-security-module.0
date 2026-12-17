Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527513;
	b=yJfWXM03N3DTv7skiIcpMqKeg5C30aEr2q7OxAI5uv1u7J6nKNSJKWbMLQJ6j/Do40SS
	 e/sgvEFamWt5yyCbYvt8zQSQYd5shr2jOPt6x0PB7e47HS7bQ+FwqDNCXOhj2POdO3Xhc
	 rL0rcZ+n+QLcX+8WYVUbfzD/iiJ2qR731ZzlSOu1s/4dlFPvv9xBV1jPaOxS6lC6lT5c4
	 1JlrFAOwpYhKeWmwPCcfgG8r7iq0kUAzOFJsmsedzNfLs+lgrlAw7SxF8Kh2hpeuft3JR
	 yPWDcWWEVC1aLLwzkKvuHv34QQgpxJIkrrc7YcDmJ81QtLxr3joT7t3ISBYiQJUQIOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=j95LkKtDhiRoOqSwEUfEYbnA2D8YtcaKjvCdMdfkMEs=;
	b=NDgN3fhlZdtXg4G2RQzd8fg8g0W9gBzObQDA+c9hrqGQSgpqRjbIdtKORpJLrzjK+rCz
	 kzWpi6/Ig1mTwvXTzyJnt3D6ixIIt1M2hycoaGqvThQJKKlX2ysfBNNwW7BKpO+0DcVWN
	 52N907yfxE6StpM+vb7ev9MhYZebUX1DdJ8Uk5YnqVvKP/OoSy/z/clzijONtO+5KQ2xE
	 k366IyDLyFmytcw3jFPqQYwH4ETaS6KV+/nt3sjezpxDtDGgDpilf1Z2zX8Jm+W/Z7Dc+
	 DhrKAR4+E4Cp+zKDiVF6tInSQiPVdLhLEdpinWCQcn7/vw+v0OLtqj5MQxElkj3vVqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I9LWn5QK;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E802607365C
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E802607365C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I9LWn5QK
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so8313255e9.0
        for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 09:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527512; x=1798132312; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j95LkKtDhiRoOqSwEUfEYbnA2D8YtcaKjvCdMdfkMEs=;
        b=I9LWn5QK9GptWTS/J27+h1gU80roVUSdfwcfRIjAkIIAmepxu7xy1wXnXvmnVJoXIK
         Mzj05Yoivdmja8CvYrenZnKgGQ+Px4tZ8l9eQubKqCKyzQXjTR2HzfUcz0QJtbRJsmLN
         vp7YOithkHPiWuZXP1t0MTx8QJDQO4xVrGLe8XZ8Mk0r2VeekuuFxugmC0p8NWamyRws
         sgEfEK5zsF5p1EJ4ERemgPXWDf4KNdDY6rv4Q+mSUNYQ+bsZuTQwAxM/s6tRE/LZMCPl
         fVJ8lOKHrFI6Evo8J+Ss9lMqj8cJe8JrOz+idhWoK2IjsLMI4cuYXt4ZsJy7K6OxOEpZ
         PTiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527512; x=1798132312;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j95LkKtDhiRoOqSwEUfEYbnA2D8YtcaKjvCdMdfkMEs=;
        b=zqKAOCgN01ERWFeva9RT26kIZU+cuqcrzf0oHVXOyo5u7OKQoJjRl8BOQBSdLVTtQo
         b/kwVZa+rXi7ZeoHLKnFi0ccCdaPb21xA4ouGVOEH8DPpqfwkt+ZQKRixuvXgd5OsoPO
         TPoFOWbL1Ps1vj3/BL4JVeJ3tw2F2cmE/QYjJps9Q/VmaQ8cDo/FwjlsN8z+62wxx5JZ
         vfcMF2l7SZCL8AheYi9A3p+OIzwcYbwXHKbI421+nGZKsbVAE2nabeS0+EvM/CergEoU
         JICizJFKFp2qo7V1XeSPZZXZATo1mfFV926HyNtm9jwOlrbYKnywX01gqvinohkzaxVz
         uWRQ==
X-Gm-Message-State: AB4q+uGnCaioj2Bk6dpw7aP0U3TIhqNFKB1yuCmAGc55ILFL2/kVNh7B
	3kj23GKPngp4Z8H5u4fwl2Gvoz9erqTcMiN15sHEF0LzzjEaF+pndQ49
X-Gm-Gg: AZFdTZfjsWE0p91mlML/Bk+oxPqQCK+MDL5GR6Or/gnbPqKUQ/ucZLuohjMGgy61Prj
	cBP/3QmYwJefpcIfx5pAd9jXaIypSwOsozXeYsVkIDqPfeM21Nuw4lLyEL2nJrvbq3sCRzjSHiv
	yqkJyuzQY/qpikmlduq5Usd/oRcPe1OYoRADAPTyYVNK1K9c+4z9S1g5y5C0CZ+NtxWkGdicCFg
	KGZNgS8lN/GSnmmG95gO7EY40DdX6KA4LuRptJfdaNjT9FQboSLi5e1Zw82qsLlaDZML2bbpLkF
	aSRxKm/e3SVscgS9Mf+9T8CksRWUMuV+dFMfGlUaBwvPf/2XvkQsJ+qP3hmwN76cn7FWelhM4lR
	9dFOwBvaG2qawCE6FuTBrUm1EfT19SSwwXHS9CDtSuMubtaBC5swxblyEo6IsA0ZPTTOmJVv+AJ
	rt3q7oRU9AhskZaYh801rQgxAPGAiRlWX85UQw7piiXkpDRmNHU0DrSNBH8RXPZ2DKtvObqjGsJ
	fhDPv7V3h1oXXVL0vRk0UsAxmE45+hlkV88BGKMK/V7G2vEP3oR0ISdo51DoTdGoN+7IBFQpPu4
	8fadO2beLtNdABjrZYcmuolEScDj/7lwrcIFr1XsOaVRO/hLOi9Ih/b2ydRhubQxu06nCjjvKZ8
	=
X-Received: by 2002:a05:600c:621b:b0:4bc:2730:fb32 with SMTP id 5b1f17b1804b1-4bd9e0efdf2mr42280265e9.9.1797527511913;
        Thu, 17 Dec 2026 09:11:51 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda36fcfd3sm2235475e9.1.2026.12.17.09.11.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:51 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:06 +0100
Subject: [PATCH v3 16/27] selftests/landlock: Check errno for combined
 VERSION and ERRATA flags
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
Message-Id: <20261217-selftests-refactor-v3-16-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

The errata test checks that combining LANDLOCK_CREATE_RULESET_VERSION
and LANDLOCK_CREATE_RULESET_ERRATA fails, but not the resulting errno,
unlike the other checks in this test.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/base_test.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/testing/selftests/landlock/base_test.c b/tools/testing/selftests/landlock/base_test.c
index a6d355807dab..9a1d5b8aacb8 100644
--- a/tools/testing/selftests/landlock/base_test.c
+++ b/tools/testing/selftests/landlock/base_test.c
@@ -136,6 +136,8 @@ TEST(errata)
 			      NULL, 0,
 			      LANDLOCK_CREATE_RULESET_VERSION |
 				      LANDLOCK_CREATE_RULESET_ERRATA));
+	ASSERT_EQ(EINVAL, errno);
+
 	ASSERT_EQ(-1, landlock_create_ruleset(NULL, 0,
 					      LANDLOCK_CREATE_RULESET_ERRATA |
 						      1 << 31));

-- 
2.56.1

