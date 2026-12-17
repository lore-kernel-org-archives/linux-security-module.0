Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527500;
	b=XUc1OKX9tzltkNeGX49yWD05fMl5iegesAQldW7pVqILjDVt79JOjMWgXMlMYNQGTLV4
	 OzRGR1MAaFB5HCVmDq6c1llYSjmnEAIAAlmWEUu4pSdp73sM/3mSzUGGS6+PtRkqK9o5s
	 ADI3nvWGK0y4k/qJsOCDOyyFQhvek0dQSk6NAbYfbuBZ0a3Ql2PvaI7/b2JZxZoHuzdYT
	 zkMX3A3ewZ2dimE8/z6Qv0zfQ+sWEO1On3FxDnwqCdgLKKb0rHv1QsuhhGcuuRObMOslA
	 2KmKtRwChkqLCR6tvYyEnxN+FwvV+SGkNBdnL614F9/y/R6XHOUMlqB0qABPr30tgCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=2ad8GwqtusRFFTE6Nt+C54xrxdZ/PTTwkUUGqZxUGF0=;
	b=ln6IaPf+dM/DH5hskN3DexFpJ4sOZevvVG8KZKD2H58lk9NGCz6q+geYgU7wnnZXVNIx
	 +tcAWkaCYrq6PfA/JS8bzuCZhzp7wd2K8H3m51zVHSgakfmPaocHhuOHx1+6kC4YrgLBB
	 /vAAejpDqKm7L0ut19GTlWKJVKVqjXsDjg1aBthElZx/sVRJJtONh2mu60X3l+xQqXoJB
	 8JgDO3y7Vy5QSPrttM/2sUyYQHnFCvF9TNHdrgGdadB/F81wm2MWk13o5DAGuA5DQgbpp
	 AQM/dYVRMCtuRb8Uoig3qgpvVgcdxd07QyjZtBSA6QPHq1ovG/yyGG3v4pDgbTcuNQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0gJU1IAE;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CF9360A380F
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CF9360A380F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0gJU1IAE
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-498f5fa5103so580129f8f.2
        for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 09:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527499; x=1798132299; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2ad8GwqtusRFFTE6Nt+C54xrxdZ/PTTwkUUGqZxUGF0=;
        b=0gJU1IAE2SK7e00c8fZiZT6fnFPEcZCPN9wQjFWLGHnC2NJ7oJtCa4IDXZo7l/XXO7
         NeSpjYROk4B49fZx8Ga/BNwX/sbSfTWa5fmnp8rvpqE7ImP/L8pir+La58GXDkCOYwx4
         JzVZT0IwOD2PY29BAOoCfy2e0O0/bJqF6etLMEBoLsBPs/8VO2BUtJWlaDUiKdnAYooC
         SikmPK+URRGd8HQY1rM9l7DiLaVg34I0Ksoc1Sr5eNULZ/KSuCbLguTSNTDSJDmhXbej
         TNPyuu/LOVCf08XIKNWMQtzW+WN2G7rsZN+QQV+P6JcTUBmvQ9AI+2oIf1IfbV5IRK77
         0QUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527499; x=1798132299;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ad8GwqtusRFFTE6Nt+C54xrxdZ/PTTwkUUGqZxUGF0=;
        b=okc90gdycPkgFpbDFQGMu8hbNbtmMWB4lj1DWGcgzbvkiHiYbhSWqJClbvpenKQV36
         u/ZxXPUdWhVASAWaRysb1gVS5TVI+muRxWfYGSNMSTPkoli3hdRz75qp0px/E3CIlajN
         ddqQGmv5NEosCRidt+UresQcheyftu6Ojo/oGTk76BsXZr5AoBMeD9o8eulyiUdZGJW9
         7ulxY+Tu/lvS7uP/NqkWlhiVD7I0a2DvIAA5FUa+rbW5LlD1vZmxLY175O7wrh6iRRsK
         jZoBFzcwZYSH10VUCP5Hr5KVxfeDvE9YkghHfA1eBuokD7Ev30m4ifCdwlTre8DdCTvL
         ijjw==
X-Gm-Message-State: AB4q+uGY4E4+QsC8lhMuZv+xh/vpB/n4tq4JesItRB8rlkVWqVC3t9V7
	z9978zj3iw0yE5qudVVlkJQZD01BUcO+4f+MK/6IrGib316PQ51d7blrhB/M6w==
X-Gm-Gg: AZFdTZelAkCY2SvtT9lrxzBiMEtAE4DQvvyDI6UXGZV4LOIZn+Xxv6gvBz5iQmUSJav
	56TRuSt+4BWB9R+8yrqmMX3eOfgHveWI79vTU8uuWxCsqgIhLf/P1FZwH8FpqV/41c+mxzTS7Ij
	ASHMF/nAoSp+GXeEgmwTHXa+HivHwPYVbjnpfrEbf/x3wvDGpzYXRAjgLdtjUV8Dia5C3x40taY
	vUJ3sjDexygIvwLSGU+v8X6kX4AvQYd11/uO7tbFcGct9M2gujQpFBdm7kFfIplnFAMeXIo9yhq
	q55baZjjlNXyMrso0LT1g3J+fwLsoe7bEuHN6rqMeQj0F5c/Xa//FdYRgSZKS/w5Cjil5A+nN4C
	J59HfXtKH4amF75DgN5ETHXPkw6Ma3JClgp/mcgvx9Ntq6dzEhPsMBqyMF+mPcrPKdpeFRGj4YP
	VbqJEBaQeH+8xsfxEW8Kh/tRcXx6yTAEBJwTgjjVL0xEnX/+lDFWbuOS4dtPtM5pSO+ApRdXrzx
	iyk11dp9I8zywCn1Z/9IJ55OXbblQoi26qlyDmWCM4McoI+gF9XN8dOZV5T72RAmuy4H0gSKkYw
	eHHHYhlgdmHvmAs2qOyG4cJ1L5CIUdEDMSxec/3PE9/sXEGfhR9Rchso9OPBQayaZmlLTgkZObU
	=
X-Received: by 2002:a05:6000:4202:b0:4ec:5562:2020 with SMTP id ffacd0b85a97d-4ec55622213mr3512324f8f.55.1797527498875;
        Thu, 17 Dec 2026 09:11:38 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb84ef5ae2sm8540327f8f.34.2026.12.17.09.11.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:38 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:10:59 +0100
Subject: [PATCH v3 09/27] selftests/landlock: Assert
 tracefs_extract_field() results that are used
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
Message-Id: <20261217-selftests-refactor-v3-9-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

Several trace tests check tracefs_extract_field() with EXPECT_EQ() and
then compare the extracted field.  If the extraction fails, the field
buffer is left uninitialized and the following comparison reads it.

Use ASSERT_EQ() for these calls, as the other trace tests already do.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/trace_test.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/tools/testing/selftests/landlock/trace_test.c b/tools/testing/selftests/landlock/trace_test.c
index cb49ce8dbeda..1795d41b779f 100644
--- a/tools/testing/selftests/landlock/trace_test.c
+++ b/tools/testing/selftests/landlock/trace_test.c
@@ -175,25 +175,25 @@ TEST_F(trace, create_ruleset)
 	}
 
 	/* Verify handled_fs matches what we requested. */
-	EXPECT_EQ(0,
+	ASSERT_EQ(0,
 		  tracefs_extract_field(buf, REGEX_CREATE_RULESET(TRACE_TASK),
 					"handled_fs", field, sizeof(field)));
 	EXPECT_STREQ("read_file", field);
 
 	/* Verify handled_net matches. */
-	EXPECT_EQ(0,
+	ASSERT_EQ(0,
 		  tracefs_extract_field(buf, REGEX_CREATE_RULESET(TRACE_TASK),
 					"handled_net", field, sizeof(field)));
 	EXPECT_STREQ("bind_tcp", field);
 
 	/* Verify that no permission is handled. */
-	EXPECT_EQ(0, tracefs_extract_field(
+	ASSERT_EQ(0, tracefs_extract_field(
 			     buf, REGEX_CREATE_RULESET(TRACE_TASK),
 			     "handled_permissions", field, sizeof(field)));
 	EXPECT_STREQ("", field);
 
 	/* Verify version is 0 at creation (no rules added yet). */
-	EXPECT_EQ(0,
+	ASSERT_EQ(0,
 		  tracefs_extract_field(buf, REGEX_CREATE_RULESET(TRACE_TASK),
 					"ruleset", field, sizeof(field)));
 	/* Format is <hex>.<dec>; version is after the dot. */
@@ -363,7 +363,7 @@ TEST_F(trace, create_domain)
 	}
 
 	/* Extract the domain ID from create_domain. */
-	EXPECT_EQ(0, tracefs_extract_field(buf, REGEX_CREATE_DOMAIN(TRACE_TASK),
+	ASSERT_EQ(0, tracefs_extract_field(buf, REGEX_CREATE_DOMAIN(TRACE_TASK),
 					   "domain", domain_id,
 					   sizeof(domain_id)));
 
@@ -371,7 +371,7 @@ TEST_F(trace, create_domain)
 	EXPECT_NE(0, strcmp(domain_id, "0"));
 
 	/* Verify parent=0 (first restriction, no prior domain). */
-	EXPECT_EQ(0, tracefs_extract_field(buf, REGEX_CREATE_DOMAIN(TRACE_TASK),
+	ASSERT_EQ(0, tracefs_extract_field(buf, REGEX_CREATE_DOMAIN(TRACE_TASK),
 					   "parent", parent_id,
 					   sizeof(parent_id)));
 	EXPECT_STREQ("0", parent_id);
@@ -387,7 +387,7 @@ TEST_F(trace, create_domain)
 		TH_LOG("Expected check_rule_inode events\n%s", buf);
 	}
 
-	EXPECT_EQ(0, tracefs_extract_field(buf, REGEX_CHECK_RULE_FS(TRACE_TASK),
+	ASSERT_EQ(0, tracefs_extract_field(buf, REGEX_CHECK_RULE_FS(TRACE_TASK),
 					   "domain", check_domain,
 					   sizeof(check_domain)));
 	EXPECT_STREQ(domain_id, check_domain);
@@ -621,7 +621,7 @@ TEST_F(trace, free_domain)
 	}
 
 	/* Verify denials count matches the single denial we triggered. */
-	EXPECT_EQ(0, tracefs_extract_field(buf, REGEX_FREE_DOMAIN(KWORKER_TASK),
+	ASSERT_EQ(0, tracefs_extract_field(buf, REGEX_FREE_DOMAIN(KWORKER_TASK),
 					   "denials", denials_field,
 					   sizeof(denials_field)));
 	EXPECT_STREQ("1", denials_field);
@@ -906,7 +906,7 @@ TEST_F(trace, non_audit_visible_denial_counting)
 	{
 		TH_LOG("free_domain event not found after 10 retries");
 	}
-	EXPECT_EQ(0, tracefs_extract_field(buf, REGEX_FREE_DOMAIN(KWORKER_TASK),
+	ASSERT_EQ(0, tracefs_extract_field(buf, REGEX_FREE_DOMAIN(KWORKER_TASK),
 					   "denials", denials_field,
 					   sizeof(denials_field)));
 	EXPECT_STREQ("1", denials_field);
@@ -955,7 +955,7 @@ TEST_F(trace, add_rule_net_port_fields)
 	 * (landlock_net_port_attr.port).  On little-endian, htons(8080) is
 	 * 36895, so this comparison catches byte-order bugs.
 	 */
-	EXPECT_EQ(0, tracefs_extract_field(buf,
+	ASSERT_EQ(0, tracefs_extract_field(buf,
 					   REGEX_ADD_RULE_NET_PORT(TRACE_TASK),
 					   "port", field, sizeof(field)));
 	EXPECT_STREQ("8080", field);
@@ -965,7 +965,7 @@ TEST_F(trace, add_rule_net_port_fields)
 	 * net access bits are unhandled because the ruleset only handles
 	 * BIND_TCP).
 	 */
-	EXPECT_EQ(0, tracefs_extract_field(
+	ASSERT_EQ(0, tracefs_extract_field(
 			     buf, REGEX_ADD_RULE_NET_PORT(TRACE_TASK),
 			     "access_rights", field, sizeof(field)));
 	EXPECT_STREQ("bind_tcp|connect_tcp|bind_udp|connect_send_udp", field);

-- 
2.56.1

