Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962617;
	b=MMQLvjjMzUjxGFnmQbQMFxVUfkZooV+AeY5N1UAeq3thKUambbehIXDWcVsPJedqKe14
	 9UxBvmayc/W15psldjYeNmHKiS9V6LO709OTPDsKL3YTAnJlztxzRb9oRtz+/IVRCbYB6
	 /zl8fhk5/J//F1KUFNPKhv82OTuBZfPSofiwMgWM2M4GbI9xerKyxFmh9Jttzom2c0/Kq
	 cml6bKFxtEAJlj9vxnL5H3HT4lVPRpiBpKYcIZMLa0NZ+EblgPvSWxDbw4L6AC3VcztQC
	 5fVR9c5dPiNexsqXi1fPqnf/4H+sGaARag65OUCffqyPLHS1r/Yda7xQgWs6w52WyEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=IOs+fyB0LwsFvHgnbTuhVtIxDOhwKMxwmFBXH2U0Oa8=;
	b=lCWC76hPfl0e9Bz1RkRr0nAptbYhR2Vqp37StXjB6A86GNv0IGBARGZf88npy61/UQg5
	 2IMnIGsbuuwDNhwRIR/U1lbnLC9c4eAXKJyxPTLcJhsvPJK+dvG1IqPAWPgm1srLBUr7o
	 DA1FKfnUCH0z7d66vfDfXvvyncKaS3A0DFLQ1Fo+7EnLbSC8Sjbq7wdod/87jtqb45FGr
	 jk2q5aT0/qa725iGaOCYeFAVJuEObrfANAtv0pCN+v+wcrti3Pg8COZlCEVZF9UDPt6Ip
	 qCoRJqgMWCqNLz6AtlcRhtlbAJR3NTJnMu5qtH+pwSMyoT6JRrvcbSKK7S2ffKdRe4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tlX2UzeF;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1413360A382F
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 18:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1413360A382F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tlX2UzeF
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdd16d737bso8142345e9.3
        for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 10:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962615; x=1798567415; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IOs+fyB0LwsFvHgnbTuhVtIxDOhwKMxwmFBXH2U0Oa8=;
        b=tlX2UzeFzvoHTVrgWPvy/dcjLAtQu3QtiQwqcVi5TA37Pab8sCX0/Df8Oh8vabFalF
         vMUfVC96ixo1NrVd38oRUhnrsfiLOETJUzIz32KgUEY0iUEAwZjLVTcqlUufgt5AqxIK
         KQ1fWywcXMo9fiEvg9nFP2ff/4WOJQmcw4fPieEYtx90w3YzJF0qGKjHGHBndO7N3zIt
         YAMXRJ73KpH67a+NqRYO0xkMjkQzFErtR1GrrGf2AEh2DHcjVybedJRfcctY3kdUwngj
         9R/gxR9dZCTKF4QNYcAbOp4UjYe1/PtKLbMbQn0zWkKQxFNnQViriJPv60sEo3a/gKWN
         qnmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962615; x=1798567415;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IOs+fyB0LwsFvHgnbTuhVtIxDOhwKMxwmFBXH2U0Oa8=;
        b=zmDQ9qyFq0yqqVfcUxCH41ik/mlGQ10FM96NOYMUdneCPX3Eanl7EFX2RkVxP0wGD5
         L/sNpKWMQG6EZllZ96Cb0OqEm5GQLVaT5uozpbOW9h9jeQ7mLywUm8kqBjJ1IJvdFmth
         yrqyUEMbvcSECakiWhEItecPoU2oTOl0vBY/6qHMzufPwolUKu90fwTGrVhKYDmr7JTB
         fG7llqq3cxKjhssWEqEPOuoGhRCX8TNowWy73BSQ1V6smaAoTrdlvSG+fHszp8Do94lV
         uK8/X0IA4CCzQ+8s+QP6Rcd7y7bAf/ssbxfHbNBoSZuFrd0m6D3PE3TF4Tdg37aEdwhr
         aOaQ==
X-Gm-Message-State: AB4q+uHgz6Avr8VVQOtlv6WyEdsMNjUEaXw8tgKsA3eT2HBfc9hnhfjt
	G3FKbBTU+XbUvAMPFKjzsm/q/xQJkSVbZp3SM+AO6CpiD96xjGSms5Yq
X-Gm-Gg: AZFdTZcxzJ7EuAnK+q+iwyp8zQOeKtVxsWGzeiPJSOclXnzS7apPnSShieOSQCSz01q
	bK3LecLp4KI+1AzbhVcbQzRGGMKo+52xgFRSaYz3a5IQhg+0rlLJVDof/TZO9hytjxvqyIg9WsJ
	C7dxeI+6lRyJMVDC0xT/jl/UZXICD2YjhYnA0aW8ot/HYC2B/sh79LqrVJQy6+Es7dBVlqenBdP
	b+3hz8DLeHOwMi/JP+pe6HLQFQ+D9zQyhEIad1KC9fN8u3KwUtbESt6MmIoaRafpmdRrO8o0+iM
	yBiMV3zVz71/Po35fGu5wlP8xc2lSS2So0djA1lkDN0V4SQt81qi86wQ8A/xjY/2UrCFRmU4iKI
	j8a5ZF7e68sJce5sl0q1uIuaAcPt0R/lOFm0L3YnHAAu17iuwjUTH9PF3GbIeVeJWA+1MKdt7tm
	lGEj/7oKizi+PBZM63VFiJ8gF0/rH5tMyAEQ8FO3zrRoxb2dbHOEovO4jd0G+qY1iiAcCLVpJtT
	0REPh88MU5/3mHUyqcWL205uPH0gytCCIJPrCqog60I71iIWnT/6tV5KeUV+RqBL0nGLdC0UiAL
	sMKHganW8eGe6sWq3nMrNMUsr/chZ4ySuIStw15a+6p4ducVtX5On2EF7b0oykkjHqJV3MgPEoU
	=
X-Received: by 2002:a05:600d:2:b0:4bd:cbbf:ef26 with SMTP id 5b1f17b1804b1-4bdcf8b1e9emr40660275e9.25.1797962615470;
        Tue, 22 Dec 2026 10:03:35 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm21656941f8f.19.2026.12.22.10.03.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:03:35 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Tue, 22 Dec 2026 19:03:12 +0100
Subject: [PATCH v4 7/7] selftests/landlock: Do not inherit audit socket
 across execve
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
Message-Id: <20261222-selftests-refactor-v4-7-b1eced66ad41@gmail.com>
References: <20261222-selftests-refactor-v4-0-b1eced66ad41@gmail.com>
In-Reply-To: <20261222-selftests-refactor-v4-0-b1eced66ad41@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>, Christian Brauner <brauner@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

Pass SOCK_CLOEXEC to socket() so that audit sockets don't leak across
execve.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/audit.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/landlock/audit.h b/tools/testing/selftests/landlock/audit.h
index d23bb2ad3a30..8dc21bca8eea 100644
--- a/tools/testing/selftests/landlock/audit.h
+++ b/tools/testing/selftests/landlock/audit.h
@@ -441,7 +441,7 @@ static int audit_init(void)
 {
 	int fd, err;
 
-	fd = socket(PF_NETLINK, SOCK_RAW, NETLINK_AUDIT);
+	fd = socket(PF_NETLINK, SOCK_RAW | SOCK_CLOEXEC, NETLINK_AUDIT);
 	if (fd < 0)
 		return -errno;
 

-- 
2.56.1

