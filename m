Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527505;
	b=Lk0+iaXMTqLNSBw74KbJaQjpkbReNOxO4PDV//NJCcoKLlFyw9OapzBaFJeUI6SyZ7mC
	 gFV+23i7eXd6RBqK6ONt4JWBlraaSXFveIwz4OPfctRaXIrJYnLd0JLHYCmEGASUfdo5h
	 1zJYM6JQXOvDl5ojoJ6geEZ4M8RXm6ndBSonWSc9EcmbkUiXiwHox81Dcwm4kWjev7TTs
	 B/9CJMkdOuu3K2jTG1Djajf3APs+ZJD1gIJrs1OAU+ck8ublsPOqMu4LPVz2tm1fWTI88
	 rZau9otXnvT416YHXb4Bjow3E76UNBhmfN91Y4e7GEcQrybpWkgei3i3WpvqwUe2/Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=0nFAdaH1wN5KSoMhPNrSkMndpau2aJY8gWTQ5I8+wQU=;
	b=v4PLP+lQz4eJ5ypG6yZhw0+u0X1ugIMDlM+IFv9CNTBCBDqp/F4weESkX4hi0i3CIw/9
	 3VM7c2BrV7+9TYWYcgqfYIc8AZIyAdG4zwZ+YFQh89qYkaykm22lLdDS4qibh7e7CA2mC
	 cYxHOsbcMdAkIcSLLr7fzSp6IDX3Z7ullzMTt1cdm9rKVK1umjMsFaWq0dxKdO5mar114
	 BLvPnFXYc+SHaBEj1ekSM7FUCOVb5Hw66wz3Zdpq9eh9OjsoiUp3dUGx+RAG+tkaonyiL
	 ydzFCTlRwZRpXeR5bGYf0YHNy+6KKOEmhUOgqyAgMOMMzwmavXAFxv+1atDYiHB6OlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndrey4W5;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A99260A3835
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A99260A3835
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndrey4W5
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso666093f8f.2
        for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 09:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527503; x=1798132303; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0nFAdaH1wN5KSoMhPNrSkMndpau2aJY8gWTQ5I8+wQU=;
        b=ndrey4W5rtQAgEDeqDbWPmsehji9xX0GIE9F2I3F8lbTxytmhiu6SV+CsfdK8vEW8x
         oSly7DXfHH16U3vV/NfqcNkTv+/qV1dgSoENezEXpDGs7UQ49Vv/BDX8APwV8Cn1UweJ
         mPO2qdKPwEw5vg7O6DDJ+EECIUHj2oP/JS9tJkHBSPv7EnQZj3qTW4ZY74hgXiOnPOY/
         c9MGQ4Y76ssOeekwAhFuYcPdl7uhMswiofEgpzqkFTAJe4DhJ0OrPY2/yPD+MXR76IQs
         kfHWsOQiT1UoKrWdE0xJC3ED/GPY76DeS8W0Q3Bgn/LQ+CSJq4OEMLNfqybeoXE+MSx7
         cxpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527503; x=1798132303;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0nFAdaH1wN5KSoMhPNrSkMndpau2aJY8gWTQ5I8+wQU=;
        b=NNdJIiqkRz0BABRcFFKEuA/BkDfH6T78Fvys/Wfk8FaKEROzfrU5FDoluyD+wGS4/a
         6VnB6yFcIUEk1y1A1BnGo3/esypBTEIoRrTwE0DvjR+mA1BAD2dIyQqGm5PK7RGqvp3F
         UKtyBUI2ZsbsMjuOWWcfzH8BC4q4LjT+lytTpB0Hev7a63Q0J/iu4yHmljzR3zKD3dmv
         9a+IA7GBgVyb+T1eE+LxZf16VQickDtSbwy9K5JuPUThq2ltAcckK3qY+xby3k5CpzSE
         e6oNZpILNECvXP7/mlvFbT8SPnUIFl1/xF3Hu44NV0g/nZE55xzssgGcIbfIxUCDJPhs
         Veqw==
X-Gm-Message-State: AB4q+uEoErKr6otYkbKo+f+1ERY9I8XDOkGQ6hnXX3Lcf93AvQ/+2mqp
	ZAu5kFoejYxXeczYsz7fX2IKZbWMAox0naFFPo/aSkgu5dgZSEyilXlE
X-Gm-Gg: AZFdTZeche26G6AlYE0wnDI137xeO9V12YaS5e185+eUQXywYd6brNYbJqM8OS+Ja2+
	R/5azw2N5ycfGRq2uqkVJVp079bWMz7LJa3GPxZLXgqBGG1Agzr0GbA1RXpD+B+vlfmausM0yMS
	dUGiibiURltlnv/oYFGxa1tgRQBD+GmixteMNRm5RgBM3scIUrpp7yeKOlO8bWx0ZqXlXXWJuB/
	203d3R38p0vOC27ZsnYZ8AZNjE/079EvJk0wUJRJYcbD4FitdkXDC4d2F+/GCafFs+taCikEMFA
	buuEa/UtNZf5/Yfy5dCNuPOvKflikL25YpSHc64Wq7Mt0R+cNrez2GogpaMEXA6gz8e0Xx9hCW2
	WMyL0IpiFsJQEinFsO0qmTcFI6FbixgVSYaDtfpTM/1gSea+5QQ/FRFnNQ9fQZxKT5rFCFyZ5va
	suCYrAgtB2pGBW9t0tH/jWbrqg9akAdjLkv83Uyqa/HNu3Dy77QOmb36RX7HVti5dStC57g/p0G
	qfHdOrunSkQ1Sx2p1PnUsEfMuxQQUKzGEkocjr/82kDjHbAy6sForuH8dICn+pDSDAfFNnh570C
	7/wgWyGb9/xSH+MJaK9RafI2Zxl1f+z1262BrJuiWfVxSJ32pSxtiXpgN+4s0oNrDJVEXeTm324
	=
X-Received: by 2002:a05:600c:6308:b0:4bc:3399:c9a6 with SMTP id 5b1f17b1804b1-4bd9e0cc8e0mr45290115e9.16.1797527503341;
        Thu, 17 Dec 2026 09:11:43 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm187251905e9.9.2026.12.17.09.11.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:42 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:01 +0100
Subject: [PATCH v3 11/27] selftests/landlock: Assert helper results that
 are used afterwards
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
Message-Id: <20261217-selftests-refactor-v3-11-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

Some helpers check a result with EXPECT_*() and then use it:
cap_get_proc() in _init_caps() and _change_cap(), and
landlock_create_ruleset() in drop_access_rights(), create_domain() and
create_fs_domain().  On failure they pass NULL or -1 to the next calls,
which then fail with misleading messages.

Use ASSERT_*() for these checks, as create_scoped_domain() already does.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/common.h                    | 6 +++---
 tools/testing/selftests/landlock/ptrace_test.c               | 2 +-
 tools/testing/selftests/landlock/scoped_abstract_unix_test.c | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/landlock/common.h b/tools/testing/selftests/landlock/common.h
index 28375d0383d5..d26002a8ee16 100644
--- a/tools/testing/selftests/landlock/common.h
+++ b/tools/testing/selftests/landlock/common.h
@@ -57,7 +57,7 @@ static void _init_caps(struct __test_metadata *const _metadata, bool drop_all)
 		EXPECT_EQ(0, cap_set_secbits(noroot));
 
 	cap_p = cap_get_proc();
-	EXPECT_NE(NULL, cap_p);
+	ASSERT_NE(NULL, cap_p);
 	EXPECT_NE(-1, cap_clear(cap_p));
 	if (!drop_all) {
 		EXPECT_NE(-1, cap_set_flag(cap_p, CAP_PERMITTED,
@@ -93,7 +93,7 @@ static void _change_cap(struct __test_metadata *const _metadata,
 	cap_t cap_p;
 
 	cap_p = cap_get_proc();
-	EXPECT_NE(NULL, cap_p);
+	ASSERT_NE(NULL, cap_p);
 	EXPECT_NE(-1, cap_set_flag(cap_p, flag, 1, &cap, value));
 	EXPECT_NE(-1, cap_set_proc(cap_p))
 	{
@@ -229,7 +229,7 @@ drop_access_rights(struct __test_metadata *const _metadata,
 
 	ruleset_fd =
 		landlock_create_ruleset(ruleset_attr, sizeof(*ruleset_attr), 0);
-	EXPECT_LE(0, ruleset_fd)
+	ASSERT_LE(0, ruleset_fd)
 	{
 		TH_LOG("Failed to create a ruleset: %s", strerror(errno));
 	}
diff --git a/tools/testing/selftests/landlock/ptrace_test.c b/tools/testing/selftests/landlock/ptrace_test.c
index 10371c1830ad..b951889cd6ca 100644
--- a/tools/testing/selftests/landlock/ptrace_test.c
+++ b/tools/testing/selftests/landlock/ptrace_test.c
@@ -37,7 +37,7 @@ static void create_domain(struct __test_metadata *const _metadata)
 
 	ruleset_fd =
 		landlock_create_ruleset(&ruleset_attr, sizeof(ruleset_attr), 0);
-	EXPECT_LE(0, ruleset_fd)
+	ASSERT_LE(0, ruleset_fd)
 	{
 		TH_LOG("Failed to create a ruleset: %s", strerror(errno));
 	}
diff --git a/tools/testing/selftests/landlock/scoped_abstract_unix_test.c b/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
index 5e8224623780..55a1599819c8 100644
--- a/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
+++ b/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
@@ -40,7 +40,7 @@ static void create_fs_domain(struct __test_metadata *const _metadata)
 
 	ruleset_fd =
 		landlock_create_ruleset(&ruleset_attr, sizeof(ruleset_attr), 0);
-	EXPECT_LE(0, ruleset_fd)
+	ASSERT_LE(0, ruleset_fd)
 	{
 		TH_LOG("Failed to create a ruleset: %s", strerror(errno));
 	}

-- 
2.56.1

