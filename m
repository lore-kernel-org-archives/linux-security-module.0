Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962612;
	b=wENAbIVTUK2fpWTHbqUgRxpEqhOTjbw/hTyszPElZCG9Hw7xRCgL4wwkuJXeQuVOC3JN
	 7SSHQ6AuLLIYuiW6OlGMBrgV5sOea5s9rGRxdJ673839uM+OIBk90MYzZlZFlc1U/Zm7w
	 Hb8FaWOle2r27JO+5d7U19kbipEdnVwiA7slekpyuZfBVdeybx20BnqfAdo09fIPq+w+w
	 eLEmqx11+7iIeEafcVy8k+GhP70wrilvi5xNVl1e45zt+JIrk+JwCao/AtmAylJJ4NVnJ
	 Q162XBjBvKrR4a1N+yuAMRFE3jrusxcvLvMQQcmicjMjZ3O8AnLCyQyiJ1fGO3BuBPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=rgZvFYYUXl48I4fywbpeaaAh4iWJwOdOCW5kQSS/Igg=;
	b=odIitgOHgFLJPeCJNJfQCMw6+AZmPT+ZXR2Bho+qDmQ9PFDdvI2NoxDUjVYYEVh5xtU9
	 twVcflvcWblxGiMhukH9inaIem/5QTNAp/sXyVdMH93dUWI0R9Hp/sV/ThZUO4vRnREus
	 +uSfBb5FIfqyCFZjFYSdLOHn+WHF5BV6tnrzIpeSkWBUCISXZcLrslC79x8NAfOCU7VW9
	 wBuJ4ZgpZD8VF0j8hP/Nti7V9zyD0yQyArBiZSpjJ4yNrqRGBdciz5YNKxPvs+3cEl3OR
	 5C6YKuhwRdhSR/qNWodNgMY6J+2ZkmHUgPl07a/flEfCejvj4cmhcyzpG/ED7NrlFog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=juQo4cUC;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC98260A2629
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 18:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC98260A2629
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=juQo4cUC
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efdb556955so546077f8f.3
        for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 10:03:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962610; x=1798567410; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rgZvFYYUXl48I4fywbpeaaAh4iWJwOdOCW5kQSS/Igg=;
        b=juQo4cUCuLCSQ67fKCrtkv5mUWGBBAuk+ZaOvYUhqrCqGxh3hulBuAgmNxDKZg7l2/
         GTzBaYbAIyWb1/32XOCDN8IjLVqjHO6Dze7tGEKWwRhfbQZg74cdXGx/nBH2aPsxFsK3
         DlPB9oAdEO06w3pWU8heJJS9gZU8SVGFo8Hi5jQKbSYsVMZmZ0WJqtUQdIGzc4YVGZSV
         R9WHjtNctdO0q6Hp493rRnIoSrRgzr9HURyhEp41woPk00z/B28g9H5SNBTTjTtI71CO
         Wm6g0GyH1Fia12uBZx2cSOlghwaqfQWneObvf88nkGpQ6ApXRI7nC7pBLwy9WXU8wEuQ
         61tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962610; x=1798567410;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rgZvFYYUXl48I4fywbpeaaAh4iWJwOdOCW5kQSS/Igg=;
        b=Oh2or662cs4ORnPjyC+TebTD0q7bnnJDPbV2UxD4hso0hru00Ch8JNaqiso21If0S/
         M3ErLwnxvUuKQ/k3A4BwhbqnqH+B6TbBmTzmpKKW2XVQxB9so5XijvTiB2ZEbt8uEIpX
         59jMnHEb7X0xVl1ovgcVdjtM+loj+rHVhxvOOxqapJYYS8B3KLqdXP4Iziut8QPw4v8n
         +0DLvWSwKYYTcToeyhTffSEsrd9w7F16UbYZq6B7oViLzjePc+dZsHG/s6hnvlQQBR18
         xYdVkjwy6E0ke53uzg38G83VWCusat0TuJ4/koE400GWf/kP4hY72W2iFFnmcRBQIybq
         yaiQ==
X-Gm-Message-State: AB4q+uG4ePUSp50q3cTyMnvNil8CRjxnlt+l8vicQgbNDtUuRUxGTZJd
	r7CEJw97P1dLI/12pPeX9KI3p/OSlV83YsJf2j/jJG3orkmaZQjwZ3EK
X-Gm-Gg: AZFdTZdVvDbw9Sd7SAbe7VdbMAP0XuiBhQ2Z5xztB7DT4K40ty2Utfh8aJX9tZl1fcx
	E0SEzjJlYF48E2GOaMjdnlLWKmmakQmCB+HjNv8mpRIItyo16gA0I2AzrAtE0xVzBtLiClmkfo1
	7KF0hGV9gAx591GRJquro2Gc+Gz+CMWEaCTsf64/TOSVKSrKh9z1T/Cow0epiCic/oMk2ooImgV
	P7lESJv32Sf701k3XvARFuvFI8wXf8Iz8B/MrWfvJXYDtXGV+YMrPeM1PSxurTzIMJlqM1B5HBr
	bWVMWVlwKwKeRA6Y1vXPV6tjQtiJmoNZYIzh4YbwI6lGNVA0rcxLpcIRdlLzlxTMqgv8wT7/Zrk
	bp8Qk7OOzj3bCu2t3z4Tl4YCdhE1gf5xpLGRGHcHyxJVXNpC+MHf9N7n+EMTQey8KempehPLPIB
	dqIiZJ2PDUbDTKIqq05YWpCBKClSAom1p9Gtr101xnEN8c05AIn2BRtncFhP7VuczXeZGCRxgWB
	Vp1NtcNno0idM35Xk08vrmtn8flIceH8CGUMfvHRmTts9xBMKwBUQLy+o+HWnJiE+Pxo3MkAwHj
	owAhyARkpYExNT3S9f/2uZPiYjNQQl+L2Q56BSaSxsZtmYlFULzni2jwI2XOzcpWFKXdMRUD6zs
	=
X-Received: by 2002:a05:600c:4e45:b0:4bd:c09f:8d76 with SMTP id 5b1f17b1804b1-4bdcf8d6febmr57941845e9.24.1797962609779;
        Tue, 22 Dec 2026 10:03:29 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm259270375e9.9.2026.12.22.10.03.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:03:29 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Tue, 22 Dec 2026 19:03:09 +0100
Subject: [PATCH v4 4/7] selftests/landlock: Assert waitpid() and
 WIFEXITED() before checking exit status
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
Message-Id: <20261222-selftests-refactor-v4-4-b1eced66ad41@gmail.com>
References: <20261222-selftests-refactor-v4-0-b1eced66ad41@gmail.com>
In-Reply-To: <20261222-selftests-refactor-v4-0-b1eced66ad41@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>, Christian Brauner <brauner@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

WEXITSTATUS() is only meaningful if WIFEXITED() was true (see
wait(2)).  Check WIFEXITED() with ASSERT, as most tests already do, so
that a signaled child does not also produce a misleading exit status
failure.

For the same reason, check with ASSERT that waitpid() returned the
child's PID before looking at the status.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/base_test.c |  4 ++--
 tools/testing/selftests/landlock/fs_test.c   | 14 +++++++-------
 tools/testing/selftests/landlock/net_test.c  | 28 ++++++++++++++--------------
 3 files changed, 23 insertions(+), 23 deletions(-)

diff --git a/tools/testing/selftests/landlock/base_test.c b/tools/testing/selftests/landlock/base_test.c
index b1a729b94e7b..148de98a4a54 100644
--- a/tools/testing/selftests/landlock/base_test.c
+++ b/tools/testing/selftests/landlock/base_test.c
@@ -636,8 +636,8 @@ TEST(cred_transfer)
 		return;
 	}
 
-	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(child, waitpid(child, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/* Re-checks ruleset enforcement. */
diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/selftests/landlock/fs_test.c
index 857210c6e300..3c3ca8162976 100644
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
 
@@ -5463,8 +5463,8 @@ TEST_F_FORK(layout1_bind, path_disconnected_rename)
 		return;
 	}
 
-	EXPECT_EQ(child_pid, waitpid(child_pid, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(child_pid, waitpid(child_pid, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	ASSERT_EQ(0, rename(dir_s4d2, dir_s1d3))
@@ -5485,8 +5485,8 @@ TEST_F_FORK(layout1_bind, path_disconnected_rename)
 		return;
 	}
 
-	EXPECT_EQ(child_pid, waitpid(child_pid, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(child_pid, waitpid(child_pid, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/*
@@ -8041,7 +8041,7 @@ TEST_F(audit_layout1, resolve_unix)
 	}
 
 	ASSERT_EQ(child_pid, waitpid(child_pid, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	EXPECT_EQ(0, matches_log_fs_extra(_metadata, self->audit_fd,
diff --git a/tools/testing/selftests/landlock/net_test.c b/tools/testing/selftests/landlock/net_test.c
index 51bcb4740dde..24592f965ed5 100644
--- a/tools/testing/selftests/landlock/net_test.c
+++ b/tools/testing/selftests/landlock/net_test.c
@@ -902,8 +902,8 @@ static void test_bind_and_connect(struct __test_metadata *const _metadata,
 		EXPECT_EQ('.', buf);
 	}
 
-	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(child, waitpid(child, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/* Closes connection, if any. */
@@ -1273,8 +1273,8 @@ TEST_F(protocol, connect_unspec)
 		ASSERT_LE(0, client_fd);
 	}
 
-	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(child, waitpid(child, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/* Closes connection, if any. */
@@ -1372,8 +1372,8 @@ TEST_F(protocol, tcp_fastopen)
 		EXPECT_EQ('A', buf);
 	}
 
-	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(child, waitpid(child, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	if (client_fd != bind_fd)
@@ -1527,8 +1527,8 @@ TEST_F(protocol, sendmsg_dgram)
 		EXPECT_EQ(0, close(client_fd));
 		_exit(_metadata->exit_code);
 	}
-	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(child, waitpid(child, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/*
@@ -1570,8 +1570,8 @@ TEST_F(protocol, sendmsg_dgram)
 		_exit(_metadata->exit_code);
 		return;
 	}
-	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(child, waitpid(child, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/*
@@ -1641,8 +1641,8 @@ TEST_F(protocol, sendmsg_dgram)
 		_exit(_metadata->exit_code);
 		return;
 	}
-	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(child, waitpid(child, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/*
@@ -1676,8 +1676,8 @@ TEST_F(protocol, sendmsg_dgram)
 		EXPECT_EQ(0, close(client_fd));
 		_exit(_metadata->exit_code);
 	}
-	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(child, waitpid(child, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 }
 

-- 
2.56.1

