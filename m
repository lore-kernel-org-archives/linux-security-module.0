Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527529;
	b=IVfgg8tECmIoFUHbMOs/zdw+Fs+QDhXPTXvi90FXUE9gRatFjU4NHwIOduZ/bImgjr77
	 iUr+zhghfc/LYpSD6Jy9A0XmCVkAki6CJIvNKxhuhyyOJPc796VImav0x3EJXQv+40rE9
	 rw4jOh7hdWwOoC1okswj+HLda8RbPV/O6BbDCBO9cZ31wGj5HSnZxjqme7rIacTKdTo4p
	 OqHAthlrjQwI85zdshx3mZ6fxqmKtTFCsSvxk0Dr1+9wjIv6Zf/oI/C7eohN8RhuCmgoF
	 FqJYMjRE8VkobMflhUL874tQ3JqQKLqTNjJWBLYNz3Q1sXEuBBMyP35IQRqVuCdLX7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=JCNUow5jX5Kmb4hC5sB5sFZPSWHM2kXqbwYCHXceO18=;
	b=n/zePMKgtbHLlUn0enJTpDGTd06whJ5g/xZSmMfj+hwfMwSqccPv6w+fMY2829Z4ysme
	 0QkRVWHIwTcR5fd0Xcp9nl2YXJ2k20whFG4svurbS/rbU6PPvHanwYDyLueF7sWQOopB9
	 rNluZsyD404NWA5f4BdhwmjQAsl7S29EJYZVULNdjR+BwXU/1h09419PugAHUSBteG8+L
	 hdWCMalANRACBg8V7gZ6WxiSIn1JI6GazopNn05N6hPiDaZTNKGD2ioQUpjL+THK3xK5e
	 DokMS5PSjinau7BjChMz3iZ+axr2JNa53NoQhCE2UhPzLymdfoHjMx3ZimnX3ewyCZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eursWYbA;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E904C606C0A7
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E904C606C0A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eursWYbA
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so6489375e9.0
        for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 09:12:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527527; x=1798132327; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JCNUow5jX5Kmb4hC5sB5sFZPSWHM2kXqbwYCHXceO18=;
        b=eursWYbA6CfgX6Uv9Loh2UhKJMOnvmvmAX2ypMWWZ7kCbkd+B9WnVMc5MS6Z8SEB/3
         +CZoknvZF+TlL9KZ/k+xLxGH1AhnCAKNzJmRXwBpNMwIEP7J46INgEVIy9A0kyK2N5KY
         q1kPGMbUbCq/n2o3ose6yPO8tMIIWg45yY0dOJ8mBjeu2OvD+N827wlDoCsSdudH0o4I
         ZvDrrhBXAzuVQ0QIPztf4qUZTsOtPEs6hsJaTiMEiqjqKFMzu5Lq1vouFX/pM3yFgnny
         tQRlYYS9rfJE1KvwbhWrbYu9W7JVvFrIa4048WGXmuWFzqSZZR47c0MrEC9UWtwdDn7U
         sMQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527527; x=1798132327;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JCNUow5jX5Kmb4hC5sB5sFZPSWHM2kXqbwYCHXceO18=;
        b=u44JmsdzwN/xAXZHPPS4CXbe06QkraFYt9RyArkHF7+gVDpe/wIpbpReuzv3hj7rZ1
         kLlmmrKxbxy5+KVbSUZgQOJlIeRjyxCUHljSvZ9KBY8OAmQGGqkpp0aI1RMaQji0i7jc
         WX5XgtNgPLj/wMcvxsOoyFLvwTvMDs17at5lhx45i7kLYwPdyvzQY1AeF8GStBCMCfCD
         D+DeMMSmFXRBrl/A70eXNYyt0Sh+o8hz0rgZPIJ9i35UAAqXR4IwfDwZ4ux2njCMl+Xv
         ukjrTPwEt+O8zekFNzfEtoRPh9PG1zYaNGzdRNomVbtkEiP/ly2j3Z481rbRf4ARGKbG
         1gcQ==
X-Gm-Message-State: AB4q+uGlfl7jso3rsNzrW0kcIzwAPOZQ5MlDL/pm0sP2Xg2enBuQUFWd
	vypDGUVFPK5L6YMqNkIxVKaFxaD+6P4zaWJXidtiyx9ILjqVO5HaAN8V
X-Gm-Gg: AZFdTZe4BszZCMxIKGPxb1FHrP7/Gf2NCJnES6cWqjb+CEbfktRvCN1t2PrbNGx+bgm
	lWpB2dMQf4TEFNW5sJOqB9pSqbak4k8Winwy+Mj13N1LZGjZ7+s25TdsVXN1NPzzTwiWf0KPdrk
	Bs1JlCmy7Bj+sr20HEa1nbW8Bsa6DNojSolN2/QHtrTKH362LIkW60uZoJ5NIjvXSqTh4zCORkp
	iwObP4K3jaqigX7Egl/1rzHrXnIcB41LAFhWIYint9ib4lGkk5CwgJWT5MryaZlNz7Frfr4t1wt
	TT6mg8xjcpRzf+lvncJeS2vtgW5XTuLC33UWVA4kQAsfdmMybnP/GpQ1UwONSSbzn0FKUEPnAgO
	dPs27rii/Crv9QN6o4n227saScHRtc4BACYne1CoVYdch5ibyfCA6YvU/5wR3ZoriKEvrVKQUel
	we0+z8nKJK0EGxfA7pmbVybL4/SShMhhlhF8V32mEqRPb9Aw54wGmjeQ8dkOlq7ZUtoHTnwJ2sT
	Bk/Dks4CqKwA5baFksSyKryqip2lkEx5NYgcSu+mTjgqRsgjOqqFLlyj6takfRu7qoZVPSOY7PQ
	2Ff6lgvmBk0qGUqsjqUaROf52THoYeuvD+tl5bx8ddC2U0Nw894xUz9Gx7s3X8SvhK8JgSkxMx4
	=
X-Received: by 2002:a05:600c:4f0f:b0:4bd:92fa:2589 with SMTP id 5b1f17b1804b1-4bd9df4daa8mr48172965e9.3.1797527527329;
        Thu, 17 Dec 2026 09:12:07 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm231244205e9.3.2026.12.17.09.12.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:12:07 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:15 +0100
Subject: [PATCH v3 25/27] selftests/landlock: Assert WIFEXITED() before
 checking the exit status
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
Message-Id: <20261217-selftests-refactor-v3-25-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

WEXITSTATUS() is only meaningful if WIFEXITED() was true (see
wait(2)).  Check WIFEXITED() with ASSERT, as most tests already do, so
that a signaled child does not also produce a misleading exit status
failure.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/base_test.c |  2 +-
 tools/testing/selftests/landlock/fs_test.c   | 10 +++++-----
 tools/testing/selftests/landlock/net_test.c  | 14 +++++++-------
 3 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/tools/testing/selftests/landlock/base_test.c b/tools/testing/selftests/landlock/base_test.c
index b1a729b94e7b..4cb30b943aa8 100644
--- a/tools/testing/selftests/landlock/base_test.c
+++ b/tools/testing/selftests/landlock/base_test.c
@@ -637,7 +637,7 @@ TEST(cred_transfer)
 	}
 
 	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/* Re-checks ruleset enforcement. */
diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/selftests/landlock/fs_test.c
index a1d361686de4..7e55b62a653d 100644
--- a/tools/testing/selftests/landlock/fs_test.c
+++ b/tools/testing/selftests/landlock/fs_test.c
@@ -4695,7 +4695,7 @@ static void test_connect_to_parent(struct __test_metadata *const _metadata,
 
 	/* Wait for child. */
 	ASSERT_EQ(child_pid, waitpid(child_pid, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/* Clean up. */
@@ -4794,7 +4794,7 @@ static void test_connect_to_child(struct __test_metadata *const _metadata,
 
 	/* Wait for child. */
 	ASSERT_EQ(child_pid, waitpid(child_pid, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 }
 
@@ -5464,7 +5464,7 @@ TEST_F_FORK(layout1_bind, path_disconnected_rename)
 	}
 
 	EXPECT_EQ(child_pid, waitpid(child_pid, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	ASSERT_EQ(0, rename(dir_s4d2, dir_s1d3))
@@ -5486,7 +5486,7 @@ TEST_F_FORK(layout1_bind, path_disconnected_rename)
 	}
 
 	EXPECT_EQ(child_pid, waitpid(child_pid, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/*
@@ -8040,7 +8040,7 @@ TEST_F(audit_layout1, resolve_unix)
 	}
 
 	ASSERT_EQ(child_pid, waitpid(child_pid, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	EXPECT_EQ(0, matches_log_fs_extra(_metadata, self->audit_fd,
diff --git a/tools/testing/selftests/landlock/net_test.c b/tools/testing/selftests/landlock/net_test.c
index 51bcb4740dde..e194fd78d8a1 100644
--- a/tools/testing/selftests/landlock/net_test.c
+++ b/tools/testing/selftests/landlock/net_test.c
@@ -903,7 +903,7 @@ static void test_bind_and_connect(struct __test_metadata *const _metadata,
 	}
 
 	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/* Closes connection, if any. */
@@ -1274,7 +1274,7 @@ TEST_F(protocol, connect_unspec)
 	}
 
 	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/* Closes connection, if any. */
@@ -1373,7 +1373,7 @@ TEST_F(protocol, tcp_fastopen)
 	}
 
 	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	if (client_fd != bind_fd)
@@ -1528,7 +1528,7 @@ TEST_F(protocol, sendmsg_dgram)
 		_exit(_metadata->exit_code);
 	}
 	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/*
@@ -1571,7 +1571,7 @@ TEST_F(protocol, sendmsg_dgram)
 		return;
 	}
 	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/*
@@ -1642,7 +1642,7 @@ TEST_F(protocol, sendmsg_dgram)
 		return;
 	}
 	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/*
@@ -1677,7 +1677,7 @@ TEST_F(protocol, sendmsg_dgram)
 		_exit(_metadata->exit_code);
 	}
 	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 }
 

-- 
2.56.1

