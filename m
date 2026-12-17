Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527515;
	b=G1tb9Zagw2giLV77v03HcuzNdb/f5Vi7cJX3+pgwvNGnFm9jNFlA8exMqpFCn2+mgOrt
	 D1rf5FmQStEcIzDHY4D0/ieOthVpWeFNAw3gB2dFEscsbGUI3NVuEQXEaKHcuQgIyoIZM
	 IiB/PyMR4ZLlU7TixeFnfFrwdyR/QQ6oyPLERgj/URLDOh1zPu853IRE78twSyi4mkHcE
	 x1FOeFJih8PpKDIevn9C6Z76nEMGPmppSzYAGa1hmK4G6C86PnDZVp1qzS90F0bpD8XF8
	 U4kmDUVZd4/aoxn80ZJN7TXA53/QYThPbWszIghPzQClTQ9JFZhaUHAU89oQ7/2OLmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=VZNP9neEBNVz9Yvb5pteuF5TmtDo/ttpgCKplm3md80=;
	b=Arl8X4/vbf8nJ8swNVNsqxrwVCx9joR26e9G8rOvL9ugjlrArfptYIE/d2N03OgmeDAd
	 6vNakeyA4bJYjYCiSejkv56IOVqWG1rDMG6PsLvZqtPnbqVn5dphTpgvQ/dhf8p+N0aVm
	 owm+Md/xDbEVchmu2HHaJAngOHev6zQqZ7ZhxU6HbizEs+bCq/0xV8aTFnwGyeNnuAbnj
	 TI6Z3lwXa7b8tWpBPwhAbBX2puE93O0keaZ+3NmOq3VOS/R0jF6+mE5EZMscFwE4GoazA
	 ck3mLDp7rXWZk1dWnQgIBIvEi4PGm2fj3qrkoZ2bVIIRH9AsuH8i00bbT0L46zFVOQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJFQ1pUF;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4166F607367A
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4166F607367A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJFQ1pUF
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492690dd5daso757433f8f.1
        for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 09:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527514; x=1798132314; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VZNP9neEBNVz9Yvb5pteuF5TmtDo/ttpgCKplm3md80=;
        b=KJFQ1pUFYU+NsiW4/ZKKNpFkfbtxS2xeO9bSR0TK4HX13hdXjUqP95VTGt1CC1t3fj
         U2FMtV089jeS56npysjc0Xnqqj19mGUDXg2HIVfq6hN7NzDCW7XzA/yCOKjSvBnIYlAp
         29jxoJbaPmAdZ89VorUMLlPiQVFclXFbaXjNAFF/BxNJ6kVRb+RgCUjDLULle38zfSda
         ZooTGjDOmpyche86HFuWSbvPqDM0W5XAljyc7isZiykyGjhVClEvXWlKC4iHcvPjvDsn
         19dn2sgDSbUn1IlC+3YmQkVA999yF7UTZ0TrX/LNE7uzei/WBUnoDTJTMaCmi1bVGkkl
         J8Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527514; x=1798132314;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VZNP9neEBNVz9Yvb5pteuF5TmtDo/ttpgCKplm3md80=;
        b=npUHXF6Zxoc2dx7WcacQaf8kerIatmM1T94J/u38vjEyLuYxBCcBCrULZZfbiU9vjh
         8XMlYLZOkfAFIKKJYCQjkZe+7FUu3lklzbgKowz8rwiV9/GMln0wUn5NImq43LFhGy6Z
         iDHJVzaFoQf7XMao4I3BaNLt98i+i57G2QAMqbJDQzCUOOA+k+ywrT2Cejej8f1fhOqa
         xiHPM9xj+gz7imylaCh7fTGhDM6mq9LnpYRY7fG1hdWC42n+isac4YQ4jsoA34lMlrWk
         W5WzhZRnvg8syVcQkBfV6+HrJAbKVlc2yAo2htSF26fRUHbMAfnQ82ToMmUqqnXeQxu+
         qlCA==
X-Gm-Message-State: AB4q+uGpLIOCUhO6DF40r3FOlLqosyoTrUUc+B1KJAF54FwBbrKmA1Fq
	5xckC7hFCT6Etf9yQqjKuP6MSEMAihSGmNIjuzoSQjRmAO+SmuiaMpWk
X-Gm-Gg: AZFdTZeG8BARGyH+f0Y0R6IAaEIrPSa3pdvG9l5hAtentZfFLHU3xp3Blfv9R7faj1J
	1kDnsru4raq3ABDCYlGaSH1zbS+zj38NfojHLaJAZ2CCqI81gUGppx+1QKkyJ43VdC9zEvxEYzF
	VeACS6LsMjoJ0ffs9fyw55sAMFoXMSP/tsRjl3qM7JdHLMXdipPijxGyh4W2BiLBpIHQnT9AJvV
	4j06LFZ8wMkG88PN5otUhkWurg5/Od1P/k/f9k/ZojJJYF2NGwfMj/J/wf3bwuz+i8xdO460vyt
	/mLoy9jIZjssRD86RfbWad2qm2VzTDujNTbrnRyRAXRxYWXCTuuxpjtkztJy4xyABJF/n1S6psV
	BjYV/v5YBgxRlP1u0AkMUnzeja/GlIWa9T/Uv+USLFF+vcKHUmAoBufPuRioBvzGpJMVfnbJzQq
	JoGz9tcFvK1XGjWgIahE8fax9eWpoSakDn2tVHyjXbpjDeIZmqYgNdlE9uWPfGbJpr7QWaEmBJb
	ioUdMCuzpb43mLsu5iYfKzq72qar9jVgFJHiwR3otlO7e2Kyi1SiK6ZrMVFXzyDll8YGkzrD+1z
	xrOoXXJGmED5CEN3Fz4ql/w9FsJhdJQv/Ypl2S0XIAgwTX9g4a42pcHvUtCp78a3Si8cxttL2Us
	=
X-Received: by 2002:a05:6000:1ac6:b0:4a7:1fca:e52e with SMTP id ffacd0b85a97d-4ec1f679c80mr4657873f8f.50.1797527513533;
        Thu, 17 Dec 2026 09:11:53 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eca70db00bsm3328175f8f.1.2026.12.17.09.11.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:53 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:07 +0100
Subject: [PATCH v3 17/27] selftests/landlock: Fix SIGURG handler setup in
 scoped_signal_test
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
Message-Id: <20261217-selftests-refactor-v3-17-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

Drop SA_SIGINFO, and rename the function to setup_sigurg_handler()
without the parameter.

* Drop the SA_SIGINFO flag: This flag implies that we use the
  three-argument sa_sigaction signal handlers, which is not the case
  here. (c.f. sigaction(2))
* Remove the "int signal" argument and rename the function:
  The function was already specific to SIGURG and this is better
  communicated through a different name.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/scoped_signal_test.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/tools/testing/selftests/landlock/scoped_signal_test.c b/tools/testing/selftests/landlock/scoped_signal_test.c
index 0f88a6af9c72..66fec3822812 100644
--- a/tools/testing/selftests/landlock/scoped_signal_test.c
+++ b/tools/testing/selftests/landlock/scoped_signal_test.c
@@ -392,7 +392,7 @@ static void handle_sigurg(int sig)
 		signal_received = -1;
 }
 
-static int setup_signal_handler(int signal)
+static int setup_sigurg_handler(void)
 {
 	struct sigaction sa = {
 		.sa_handler = handle_sigurg,
@@ -401,7 +401,7 @@ static int setup_signal_handler(int signal)
 	if (sigemptyset(&sa.sa_mask))
 		return -1;
 
-	sa.sa_flags = SA_SIGINFO | SA_RESTART;
+	sa.sa_flags = SA_RESTART;
 	return sigaction(SIGURG, &sa, NULL);
 }
 
@@ -506,7 +506,7 @@ TEST_F(fown, sigurg_socket)
 		EXPECT_EQ(0, close(pipe_parent[1]));
 		EXPECT_EQ(0, close(pipe_child[0]));
 
-		ASSERT_EQ(0, setup_signal_handler(SIGURG));
+		ASSERT_EQ(0, setup_sigurg_handler());
 		client_socket = socket(AF_UNIX, SOCK_STREAM, 0);
 		ASSERT_LE(0, client_socket);
 
@@ -612,7 +612,7 @@ TEST(sigio_to_pgid_members)
 	ASSERT_EQ(0, setpgid(0, 0));
 
 	/* The non-sandboxed parent is the protected (out-of-domain) target. */
-	ASSERT_EQ(0, setup_signal_handler(SIGURG));
+	ASSERT_EQ(0, setup_sigurg_handler());
 	signal_received = 0;
 
 	ASSERT_EQ(0, pipe2(trigger, O_CLOEXEC));
@@ -629,7 +629,7 @@ TEST(sigio_to_pgid_members)
 		EXPECT_EQ(0, close(sync_child[0]));
 
 		/* In-domain positive control: the child must be signaled. */
-		ASSERT_EQ(0, setup_signal_handler(SIGURG));
+		ASSERT_EQ(0, setup_sigurg_handler());
 		signal_received = 0;
 
 		create_scoped_domain(_metadata, LANDLOCK_SCOPE_SIGNAL);
@@ -737,7 +737,7 @@ TEST(sigio_to_pgid_self)
 	ASSERT_EQ(0, setpgid(0, 0));
 
 	/* The non-sandboxed thread-group leader is the SIGIO target. */
-	ASSERT_EQ(0, setup_signal_handler(SIGURG));
+	ASSERT_EQ(0, setup_sigurg_handler());
 	signal_received = 0;
 
 	ASSERT_EQ(0, pipe2(trigger, O_CLOEXEC));
@@ -1062,7 +1062,7 @@ TEST_F(trace_fown, deny_scope_fown)
 		EXPECT_EQ(0, close(pipe_parent[1]));
 		EXPECT_EQ(0, close(pipe_child[0]));
 
-		ASSERT_EQ(0, setup_signal_handler(SIGURG));
+		ASSERT_EQ(0, setup_sigurg_handler());
 		client_socket = socket(AF_UNIX, SOCK_STREAM, 0);
 		ASSERT_LE(0, client_socket);
 

-- 
2.56.1

