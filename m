Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502287;
	b=TJx9OohV+N4Zo1Zo+Z43+hoAigWAada2ht4DHWfnZN3xQxjL1JuBhhxRKZwHsVuXAQjM
	 z17tZftYdRtQXDcQpptIJLs+xdD3hzMPKrSRN/0GQZwzm1GZkiMnIZgDCSfrhFsdTH4zV
	 sfhMhO3owgQ4aiAtO6A9eQyT9FcuZeHzelEmVDheemgoJjwupl8kKGGdjvNwcauO2cK51
	 U5IEkY90T0dwVJ4c2c7G9TbJrY9WJXYGtm+OMowxJ7HMO4FiAzSKKv1K/BYfQ5rPRV+Li
	 X9AeQ6O6EYPuF5+KB/oG0XYOABDFSaNB87t2ULvGXd+OAE43d7r4bfM4AqrQT3Ma5MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=iESdSUcLJofz7sPSUh1Dxk6ERB/uITnF0nlxJRLPdjg=;
	b=rwXk7vs8Zia+Z0KWWbOKgt+/p2qT51GO7yUy28GJITQyZdkeh6APloxe4PTNq84+4jBM
	 wJTvApPjQWUU0pstG/Pddu4utD6926YbgbmgQ5+W7rxOvgZfPSFyOcTyQi8yaN20utu22
	 nxZ1sgrkltrw4KBaHDttId5X96ijOOlVGBTd7ASLmOcgHgUxZOMnPxJPibO7ngDr2LiUs
	 QDOg5pesCgntTWUORzZ1taI+f+fg8xy/ISOXoWEt/sQZpv46xAt3hEz1OHtAEuefNPM0j
	 ewe23AQMWFlbh3o1faqp3B0d9Yw9bMFughqsgUwHtHYBqeqq5l4ardNuX1WPmSEgXEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=biOfYX4B;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F64606A31D
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 10:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60F64606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=biOfYX4B
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso394754f8f.0
        for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 02:11:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502286; x=1798107086; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iESdSUcLJofz7sPSUh1Dxk6ERB/uITnF0nlxJRLPdjg=;
        b=biOfYX4BL3JLmoj7deI3WBhVe+fwM9AgsaIPa+PHmfnHRiRgFAoVgopTOAYjbRRK4O
         QdLnRleVWbb+1nXQUGM69gwAyrY0cPgvQhvTgjJ5awUh7LLsosW3KF63l32P28zJ6rjz
         nsxPorq/9u8+C62SAXcLA3dbjG01wRWa/JozOpmUdyxG6Cuhit/XIqexBfsS7DyDQz0L
         aJYRGy5KZkhk1Z4YnzChXLvYDps6puGAMnVUnpZvu1Mqd/UulNBVxZfDSABhqPRXxIg4
         cNJfsTTaYiUSOoSUgGvisml3xjUQHeXzG8BbOYnEdeTyTTf8GpEz9nPYXU0xMwln3Fnq
         pLTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502286; x=1798107086;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=iESdSUcLJofz7sPSUh1Dxk6ERB/uITnF0nlxJRLPdjg=;
        b=yty03v+OKyChS8lmz7Iyw4ki7ovsOUwsCwD6ww3PkXi1HaxpKS7x1+Ql+op2h6CnF0
         xB/LzhdaAkHcxtnDH/gCCeTzWZA3y2Pc76khPtCI6iamZnEp4pkoxkvHjfmAfZuHMNK0
         Tva225JMu+o+LMgfZHrFL364nLfo/yUBVEgD9z4goT2OPLGMhSzq2ltFGyY7OK9dMQzV
         Oz3TfojXa+HoVniHoUQbOmPg6BPaf2ZLJ0NAUh7nEpD9VR/8iE7sLC75vZlg6B97drFQ
         peGjT2e13CCabK+RY1rGnki3S6WG7vfjmpF9/X8HaUOMb56Lygmk0cz1KILHJhm0cNSR
         hvFQ==
X-Gm-Message-State: AB4q+uEtQ9o8wdFjvfYcnmHmriu/ZMpcnwtr85GH2PQjc4ZyiTy+vOcG
	3gR3ITDBOi5bVL2HRPCm2lyVjpUiNrY91oI8fSXlqOSuCD6UOrGysrzs
X-Gm-Gg: AZFdTZelk7WXUAhgC6mRP6h7uuTlnXsoC0ml7GMl2MS7TidBxSxyRq74xl9Uc/tghcQ
	Do5HIyWGxIwlMQyYg7UAEK+VVoKldUHM1bF9PJ+jsUloJFfVcsUUX6MegyaBvnBGhh74lUBjrZy
	zaJYAu9XN66D6bDsAU6w59hI3pfmsFwE+xaRI+SHf0fmNvQHQsc+qkDbNR0WVJtrk/7S9YfJWzl
	qOohpoJDwtRYwWkA64qplftQYiQhqPoThn6PqfX29thZVXuv5TA2DHtMqw0lbU7F6pW20Hk4yhr
	jw3XzSYpjrZawg1swfCxYmikKOYp+8wACodtEfNCcvbIUX/ab7yNP+4QiQg1HX4wZciCS/HWbNa
	w+0kA27Bz+ZtfvdQDOtv03G3/hIkTrAQlBOj/IPBDhdmmsY4ejr0TmD+TpqLGZOAhgyevp8Aw7M
	xER0cA2T7f3tSDPYtPFJvIEZeKMZ7otm2s+fbCggf22JSiKX+ZzhDja62t9gC0thP3BaGGOXdaA
	W16NhHmgI4eelAWyQNgmSguSAeqbbTIdRsKvWtS2wCruXa+gVPpcFR2sg9uk48P25QW6J14tlX6
	HoxzWKHsPHkNf2jz2TpDaevBQp9+DKPKcAfo4IHVQitA/CwIfnkmNm05nAxIfHDZffQ2AmLcNlg
	=
X-Received: by 2002:a5d:64c9:0:b0:48d:f99d:a0d2 with SMTP id ffacd0b85a97d-4ec1e6125acmr2281367f8f.15.1797502285771;
        Thu, 17 Dec 2026 02:11:25 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e6asm11986298f8f.35.2026.12.17.02.11.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:11:25 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 11:11:12 +0100
Subject: [PATCH] landlock: Document that FD_CLOEXEC is set on new rulesets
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
Message-Id: <20261217-landlock-cloexec-docs-v1-1-42ede0cb3e32@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTsJLQSjVzEu2umAg01rOmpIC
 He3yPIt/l9BuQgrXJsVCn9FJacKc2qAHi5NjBKqwbZ2MNacMboUYqYnUsy8MGHIpNj1/uKdM91
 IPdT2VXiU5f+93Q/rx89M730G2/YDy6T033kAAAA=
X-Change-ID: 20261217-landlock-cloexec-docs-34b9baa13fc4
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
 "Serge E. Hallyn" <serge@hallyn.com>
Cc: linux-security-module@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

Various users already rely on this (e.g., the Go standard library in
the upcoming Go 1.28), but the documentation forgot to mention it.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 security/landlock/syscalls.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/security/landlock/syscalls.c b/security/landlock/syscalls.c
index 29e9d5d7399d..2c164defbd31 100644
--- a/security/landlock/syscalls.c
+++ b/security/landlock/syscalls.c
@@ -212,8 +212,11 @@ const int landlock_abi_version = 12;
  *
  * Return: The ruleset file descriptor on success, the Landlock ABI version if
  * %LANDLOCK_CREATE_RULESET_VERSION is set, the errata value if
- * %LANDLOCK_CREATE_RULESET_ERRATA is set, or -errno on failure.  Possible
- * returned errors are:
+ * %LANDLOCK_CREATE_RULESET_ERRATA is set, or -errno on failure.
+ *
+ * For the returned ruleset, the ``FD_CLOEXEC`` flag is set.
+ *
+ * Possible returned errors are:
  *
  * - %EOPNOTSUPP: Landlock is supported by the kernel but disabled at boot time;
  * - %EINVAL: unknown @flags, access, scope, or permission, or too small @size;

---
base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
change-id: 20261217-landlock-cloexec-docs-34b9baa13fc4

Best regards,
--  
Günther Noack <gnoack3000@gmail.com>

