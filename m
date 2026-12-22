Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962605;
	b=qo91m30jT+RBaCtsQ1WTdDrkTuv4JIZBcsQdU3+lFKI0FPZcMHpsir1imU0IlCaUpxl/
	 n5soNjSMOsplCqyU1OVCqve7MGqyWGUFNj7v1FKbB8SPHP7nahhxuc+I6rHla4RLkzdwP
	 uFwhWU/OIuhPTVc+VvOuVDcvJix5IfAoy1EUQPh7wg8QIn+nc/zwbHCQCEnjOC/wlBGxG
	 adxQhA1xl2rsDOwPwixb+OfrTXjY9hzS+RrSfFbPOkIchV+lRbyMCTKXTIqRFF80qBBNa
	 Ai8vJxDg+kXqvsRDe7ZSGIk/0uYf6KwM3SGt0plb5UuxJABse0H1GFLkyyJEyVOk1UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=z/70GvcZyVU0+vWvHml3Qsdo7PH0uyPMBMVUz/v3kcI=;
	b=CK4XP3obXHgVhbpTaEXSEZdIUN6G/GI3FddxNDc5KnPRXZ1Csa6/pjRb/mRrZS7uvn5G
	 EMkzSF75gameYoOhEsSvdIWk95ugmTjyoZGzuTz6np54RuRRS7X8Mlbwz7llPVmd7UzvB
	 66YxG9dmA9LFyXkqSnp5ekTFEAioxIFiy8kyk1+B8AW+CtR1nfAZJd5eK3DjV5FALQbex
	 ESRAoQScWqSN7AaquFnXOat6F5qf3GE3LGs5hGf2i8NnSjOO2Uz/MDtq218ViwlVkl3kT
	 atwZ/6gcN6EigbVq2yCFIJjVdDUOod4ud2lybYes59jnWJAwRUrk6xkm309My36s4bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UVTSWEVv;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7594606A698
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 18:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7594606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UVTSWEVv
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so9003215e9.3
        for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 10:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962603; x=1798567403; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z/70GvcZyVU0+vWvHml3Qsdo7PH0uyPMBMVUz/v3kcI=;
        b=UVTSWEVv8c0HBchz4BcxZznsKOtwRwtMqcKmx/FU39QFGLXW/t+Zk4kQSPgfpEWjdS
         hl/AudWstoqxeXlh+WQv7PnFrfnyEmOG7TUkOQEhh5I6+AApc27VTnztxhXJ33KFIhgp
         xRSK+rPzvau4yKKzeXm77A3TTlCnwvRJG0caQUJfbFcrLMCtXEhFVm6PdW+pBF2bUUjv
         RxJgY34YjWTM5RiWSsaNl6iG4P+LRarCxZBEAZ24B5Trg7OLAGB34Tm+Z4YQ6L4ZbTxI
         Y+FRVAGREII+om1SPhGzNqhopUdx18uL2FeK0mW56YfdIx4DgMJZm3V268zAJvsjR2CQ
         +tRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962603; x=1798567403;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z/70GvcZyVU0+vWvHml3Qsdo7PH0uyPMBMVUz/v3kcI=;
        b=MG06xFVdbXt+GiQVL1FX5WoY/fQk7UhYgT85r64X3OOHpL6rbf9Vo5xXLjpXX+TNsV
         SwAfhW5YMuk+wgQGmITb1WciiipJStLczXEuSwBmVyzXxa2ulAvFSIIJYtPkBpPRyr0Q
         w9MJXy4RWNLb41k5y4+goBOKvmoT2tce+t1QvWs0IPqFNDCeIbmO7JtStKwx8xQZi0jG
         AfkWic4ov6bC4fKQVUqb0+p2jyxL3CrhZgIPkScaJDAGJj/6M8KanirTS3iaS3VY+/vm
         8b7GBCzIGqbav69m8Jaotqvo3G0040jofEPM4lbGVUo4aqqx1hqS8mb7MeDz12ueBmRy
         ZfHQ==
X-Gm-Message-State: AB4q+uFnPc1Z6mkrFZIAWb7r19iHAZqURZDje930+arA3AYKV5WTWwS3
	Sz4GGXiiH9xfgsdDYdA+MB7tV+n/qLLKaUqKNnNDJZ/ETTZpoytjdnm6
X-Gm-Gg: AZFdTZf0VLPxReiO+OTkfs1Zcm1iauuunFlRubj+DO/5m2IfHJ3JGe/LuxpqnyOdJNO
	7lqGY8aqofn+3Ev8tRkFgE2gNHSejD3OyG0W0D6Q+0vSvxssWR2LPrPI+UzMijfjGCmvw/yMyNR
	V66WohTsTm6nK/+Wp7jgU1rZNXhzKJQcBs11aG4G8skOAUrQ0NySiRt6RsggHsDti3ft1Fz6Ukd
	Sl1/MBxKyVfMC6tCsfAO8Vmn4CJlUosWlGFMDozqPuCE0rJHFJtVqlj45ZKLn3ddADKzn+1jlfL
	1aLegeDnhLVH+vfRY+rgfIEAfH+vR3TC/G4lRsebJTKeJv4d01zP2fjR7huIEUv3yQ1vOrbrMRz
	/YaDCk8fNwzhafFjbinoI4Q3lCH0pLtvzVgPijKjjrgJdlpzORynrnnmvPbzazEn85f7if7llt3
	3xv6cfn7DjybjvRZhmZMbXT5Hv9omEP3K8W+Mt51Txg+Rj+IURStwM34Ccc3Im6whUNBa++31BO
	IFkGBoqNy5nUe/z/kXGFTKmime0wGR1aEVj3wMKZsvjHdhwZ7t1Zt8yubTNR0ZwTt6AbG6Zgt/w
	SVtNsCJWXv4lT87AQd1cRq57AwV0k3wfv5kIdIuYlIskZO7jkGdzgsqXbasj14nV90OYpBvttIz
	joqbYXksTKdYxfuFNX1/6
X-Received: by 2002:a05:600c:8b74:b0:4bc:549a:d53 with SMTP id 5b1f17b1804b1-4bdcf8958e3mr46774845e9.5.1797962603189;
        Tue, 22 Dec 2026 10:03:23 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm84708205e9.3.2026.12.22.10.03.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:03:22 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Tue, 22 Dec 2026 19:03:06 +0100
Subject: [PATCH v4 1/7] selftests/landlock: Assert helper results that are
 used afterwards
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
Message-Id: <20261222-selftests-refactor-v4-1-b1eced66ad41@gmail.com>
References: <20261222-selftests-refactor-v4-0-b1eced66ad41@gmail.com>
In-Reply-To: <20261222-selftests-refactor-v4-0-b1eced66ad41@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>, Christian Brauner <brauner@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

Some helpers check a result with EXPECT_*() and then use it:
cap_get_proc() in _init_caps() and cap_stacking.two_layers, and
landlock_create_ruleset() in drop_access_rights(), create_domain() and
create_fs_domain().  On failure they pass NULL or -1 to the next
calls, which then fail with misleading messages.

Use ASSERT_*() for these checks, as create_scoped_domain() already does.

Keep EXPECT_NE() for the cap_get_proc() usage in _change_cap(),
because it does not result in null pointer dereference and is used
during teardown.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/cap_test.c                  | 3 ++-
 tools/testing/selftests/landlock/common.h                    | 4 ++--
 tools/testing/selftests/landlock/ptrace_test.c               | 2 +-
 tools/testing/selftests/landlock/scoped_abstract_unix_test.c | 2 +-
 4 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/landlock/cap_test.c b/tools/testing/selftests/landlock/cap_test.c
index 0bc248cab5f6..ca648375cfee 100644
--- a/tools/testing/selftests/landlock/cap_test.c
+++ b/tools/testing/selftests/landlock/cap_test.c
@@ -519,14 +519,15 @@ TEST_F(cap_stacking, two_layers)
 
 			ruleset_fd = landlock_create_ruleset(
 				&fs_attr, sizeof(fs_attr), 0);
+			ASSERT_LE(0, ruleset_fd);
 		} else {
 			/* Second layer: cap allow or deny. */
 			ruleset_fd = create_cap_ruleset();
+			ASSERT_LE(0, ruleset_fd);
 			if (variant->second_layer_allows)
 				ASSERT_EQ(0, add_cap_rule(ruleset_fd,
 							  CAP_SYS_ADMIN));
 		}
-		ASSERT_LE(0, ruleset_fd);
 		enforce_ruleset(_metadata, ruleset_fd);
 		EXPECT_EQ(0, close(ruleset_fd));
 	}
diff --git a/tools/testing/selftests/landlock/common.h b/tools/testing/selftests/landlock/common.h
index 9789e17069f8..59f6d28db272 100644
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
@@ -229,7 +229,7 @@ drop_access_rights(struct __test_metadata *const _metadata,
 
 	ruleset_fd =
 		landlock_create_ruleset(ruleset_attr, sizeof(*ruleset_attr), 0);
-	EXPECT_LE(0, ruleset_fd)
+	ASSERT_LE(0, ruleset_fd)
 	{
 		TH_LOG("Failed to create a ruleset: %s", strerror(errno));
 	}
diff --git a/tools/testing/selftests/landlock/ptrace_test.c b/tools/testing/selftests/landlock/ptrace_test.c
index 36eb926484de..1553011b0ed1 100644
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
index 0b9e678b0a29..33339910dce9 100644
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

