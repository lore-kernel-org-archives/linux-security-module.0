Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527491;
	b=FibSMlxB743lAu0NHwSympsMCPGV6D3fwTQ5X8km/MoqJS98VCfYvnD0O+kgIPF+bIOJ
	 mXPVeFN2tOkkqzP46VYgq29f+H6diHpWshZFI5ZHZKx+79GU1ku375t0SSYQ1Ow1B1kLj
	 fQUM4+JfcXNAwuBqQNj8MNhAp9cil1gmpUdrKBsmQ510TQSIJ+tgI8dG+jyPY/p9O321r
	 dftDm/8Yp8tqCAGHZixjlUx9OeY2kIiWGbtfC8QqpXf6RqPEnnVUsCUfrXZaSBI2+uPNr
	 De6DUsr1lDUED+e2KcCLbeWBniYmsxiMOSgx++TGq5GgqZ21khi/38UAedkWuwBzAWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=DbDYviLLu9G7istOaHg+fk6iWxYjAwtGtLU9KlB1Yos=;
	b=WQe4Q1eElkTs2KE/nMq8dWQDYhTPy8Q/J+7Kn0M9FXbTDlkaBs2OucbDSVfhyKaYgYYd
	 Bjr21FFQROKWanN9MeZaLrmZZVUV3kKqBP2R3lQl1ARu/S+aW9oxkiixWgWl8tkZ6Nt8L
	 8szpOp1vdfrgz28RZdjirT6Tjcya8+63NKiwUpGbaEDMkbCltGaNlknhFPy2+Er1/zMMI
	 412U1uBjQ0YyIGQklmpd9p8uekblqyoOi5MhAwCE/W8eNzaNZ1PPgUCKeXJRhgbGqAy7Y
	 BVFri9tzEO4H+9VCqOGEQ7R5J+PZvLst+caMDB7Gbn6EyVRlfMb5g1sg3ryzTG2zChA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H8AfYdQZ;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE60606A6A7
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:11:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDE60606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H8AfYdQZ
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so8791255e9.2
        for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 09:11:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527489; x=1798132289; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DbDYviLLu9G7istOaHg+fk6iWxYjAwtGtLU9KlB1Yos=;
        b=H8AfYdQZpXV8HWntz1SRG8IFDifb6zzhO5hoLaXPvEGT3oYdDpU2mnnmOsbcJs0DVm
         YcMhVCLeFCW/kc0LvtApYi8CS79YeYEP6fA1Em5XSa7L2wW3IWM+3XHzAalCQ3Tig5vK
         EXrSGrwKtth7eCdHnMZBf9sTpXoDKfOoeuKyRnC+H4T+zFXKGNOCw0/wpfE3dcnMt0Zy
         nf4F4N5TUD3hixAP3guN0wVuRoJIkOfjjNIkkGrBUhHGLN6wgIOzKcbUzz8J4wRzykyJ
         dY5ivqen2eprevtBBM+/KysBIq9i0i6UAuFJtB+QVWnI3lF7VNY56Qpj+B3vRkLvhp2T
         hYww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527489; x=1798132289;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DbDYviLLu9G7istOaHg+fk6iWxYjAwtGtLU9KlB1Yos=;
        b=y3S2Lnj1WpUxAilqwo1xuFZ3T3ws1CJD76w3nkdFGVZXtAhsGVFjRrG9z7C9QSD0YJ
         MPRDf2bY+a942XAZbIhQxMiBbn7oAOTmQJfi8uHc4eE7DlCHts2vMspeEqDMjzV8Dp+Z
         IACASPFULPwd+FAtJU3fOhyOQTh51iEw5Byh7Je9Y6j2Ar5S31RqLqKoSGaKVKTrJPkq
         Q9PSAkfFdjhVh8Slb6Wx518H47Nik3OaHbIVivKUb2/NLFOVbC3F9JRAETv9eGoqHZfz
         4LiJe1inzLEAClzG5g9ZfNJKrU6ZUzcqlS+W7dSFukeZ15PsAg2yiqdHq0eEbs+PKwes
         qJUg==
X-Gm-Message-State: AB4q+uFsRTEHYd7NH1kP1ceBvsfue3bJxi2CyitBu8B1IEyT4QT7CjKk
	LL8Yk1O+g0X/9JZSUU861lIIRB0xDkhrbotxRy7L/rVLYA2cVohAmirm
X-Gm-Gg: AZFdTZeey1A2wS82ZL0FMMYwP+rGWZisLv9Ev9PYOvcfr3fpm9b5UkdZO2Yl8+cMKNL
	DlbLE6hzusySOO8KZndkApEElO7aFq2CC8TErvAWm2Zpg3bGjwICZC7hxY+/sytCBMiAb1BMazN
	lGU6hpVcym+sdbqHiZYggly1hstS2+uuZul9KxUbcR+0b7xI7kcz/vgreNAoDfwcpkWhT39jijA
	KDnOkPVq4kU//rLRV5Qvbj/QbOfpvZ4N7PtYHae8VmTBAlDoHXec7zbgHGrPgyAgRFUREFGtdUL
	4NTpAAfgjbcjqaMXffpAGu+sYfY3WBqbSVOg0bl1SIXOhqUC/+n4NHi92yoTRXscL+mc2CQeukk
	Foh4BQbhbInImJ+eEP3Jj8io7tSdJRKIyFeP8JvcuhTsIC0P9IqgRcl0NPCdyz+zfwzW5cXa1gH
	fkEVBT6pauffgpg7p8stFbFZ4363rWD1OX8zX7G2ay/9khQMzOn6yOX176r10XwcxeCXWmgYl43
	V3ivChvRVH90SOVFP7V85ihZPce/ER2zXHOtObZ4xzprIYI6KqxESq7IzQKlcAC5albTF3vIGPi
	VPgkT9hkmUTEg2hh6AsvXHUuwAnx/PjB8PQ2he03DuuT3BRW1JO6Zao/fin6GHAtKQMrZJLj7Bs
	=
X-Received: by 2002:a05:600c:8b6d:b0:4bc:1e19:74d2 with SMTP id 5b1f17b1804b1-4bd9e0eaa05mr39921705e9.35.1797527488790;
        Thu, 17 Dec 2026 09:11:28 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8c775a68sm231792125e9.9.2026.12.17.09.11.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:28 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:10:53 +0100
Subject: [PATCH v3 03/27] selftests/landlock: Check the thread result in
 audit.thread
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
Message-Id: <20261217-selftests-refactor-v3-3-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

thread_audit_test() reports failures through its return value, but
audit.thread joins the thread with a NULL result pointer, so these
failures go unnoticed.

Check the returned value, as the other thread-based audit tests do.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/audit_test.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/landlock/audit_test.c b/tools/testing/selftests/landlock/audit_test.c
index 502a0825d877..81cb31aa32ad 100644
--- a/tools/testing/selftests/landlock/audit_test.c
+++ b/tools/testing/selftests/landlock/audit_test.c
@@ -227,6 +227,7 @@ TEST_F(audit, thread)
 	__u64 allocated_dom = 2;
 	__u64 deallocated_dom = 3;
 	pthread_t thread;
+	void *thread_ret;
 	int pipe_child[2], pipe_parent[2];
 	char buffer;
 	struct thread_data child_data;
@@ -270,7 +271,8 @@ TEST_F(audit, thread)
 	/* Signals the thread to exit, which will generate a domain deallocation. */
 	ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
 	EXPECT_EQ(0, close(pipe_parent[1]));
-	ASSERT_EQ(0, pthread_join(thread, NULL));
+	ASSERT_EQ(0, pthread_join(thread, &thread_ret));
+	EXPECT_EQ(NULL, thread_ret);
 
 	EXPECT_EQ(0, matches_log_domain_deallocated(
 			     self->audit_fd, 1, denial_dom, &deallocated_dom));

-- 
2.56.1

