Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527502;
	b=XipZ5PiNd3NB7RkmxcSLGTHddReb/z/vyVpFeOKKbHtkD7boIW++rZvtbmX6NLBQcnYY
	 t4V9PUHiqCwjlQA7NSVNMe/MNGJJpt0G+wjTVYyLoBT3v78iFPtqAZPa9G9/nKk6bWIIh
	 ZVCnzpzxwOruHG262azYJD10d58gvUSGkosRtof/HQfLcD6cfKYNdZHRsqvaNHHfBN24O
	 B7ikAl4JII1et1RBxswPi07Xyd1Xqm5tRpO8tRKPNCE0q5GRtlzsjvcvkIU+Q571FxX6g
	 njjWU2KgL9woLG4/5pwPUHT+FdYYbVPh81bpzYIi/qNzI0+LhLr7zGIMLfCmy+GL7nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Pq5xst+fgRIwGsAAhY8oJJadLIuwjvtieBTeTRBbVfs=;
	b=x4S3F76x33oqYc3RdkXCtCzDIjpyRD6vMx6e3V4nXDq4+gqS+7YtRV/ICsP5XbRjIjkl
	 KZPKhncUTUoA/PEAPbSsya2VB2K1B73VcoWuS6Tt2eTQMBaVGQGIFGBZuHsd3xmKkIzeh
	 xjQhoa/VZdyMBlOzk5DbnQ1F+uqFNHismnSHigo/jryPMfw6F15I1uIazQVIv/5pjC5A3
	 0H9BCo+9rSxkA/G27x+qRqFIqQTe6OPdtAcsxGyUVV8i3sUNMWC0e78IefR6VheP5Uy16
	 al1Wd4ZJXF8lWz5uPhEt1+yd9NFMhjmuFn32a72ib9OhC6/HnrnzPmMqZQDn2c+vrZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hdMnNjFL;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB1A60A3823
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:11:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CB1A60A3823
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hdMnNjFL
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so9780265e9.2
        for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 09:11:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527501; x=1798132301; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pq5xst+fgRIwGsAAhY8oJJadLIuwjvtieBTeTRBbVfs=;
        b=hdMnNjFLF3h4O5RvXiwOVel71On2S+YHATOKE0mNDfdHPIVDv8PjFEx7r7RwIJ/MUC
         +nENQkY91xdv6FUDhQ83Qv28gfypdTExNDxTWO/Jo/l9Opk2oyh+g7W5XVF1LqnD5T96
         j6KwKVGd5ka7YRCIrly/X51oaQk0kmvmXPPdNsTjY9cls/zoeLMfp7nFNsky6T2LLWAm
         Ku8Wi2tm4Vvlt0+U5JasTIlZ0veyk4sYUql30WA42Q66HaZxFPBU765uOlhDnO8qE03u
         IufQmqWlTQCi5ftUfGlB4uoP6ztagTfQ2Y2yqpwrlbyjVbDst7o4uw+b87UN9lg0fxX1
         Lh1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527501; x=1798132301;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pq5xst+fgRIwGsAAhY8oJJadLIuwjvtieBTeTRBbVfs=;
        b=CJCccGNsX6c+e1U8fUSW9az2ULMcpc2pnLrLN6muEqn1xpj+3nRIKtDuvV+14e0WXQ
         xFJU0wpE3Zn9ER1pLAL0kvAgSlUuCg9xSxhD7v1FeAb50YbaDfCKkMSveooCpm2rWXCk
         mQDaBk4fUiMaLNFZF4x5uzLrZZ+ZyhNnU7ivbwQuJwqPlo74LRyjMiq8ore5Xa+l7Nfs
         N95e+duPLNrwg9xnOsMXwR9OnkKMYnqhrgsK/9O6PMsi6mFJMLsXdfqdW8aST+Az9eP2
         Bg6EVce4fIotwY7qHLSEBHosbXC9sXgpiCD8Ohue7V/bGsVE3+M8KFAgZilA+0y7SKNV
         zUSw==
X-Gm-Message-State: AB4q+uFV7pspPZIW23on4PBm+a6aceOe79v2v+jxF21DbKpjYI9Xfqmf
	x+ygefymGpRBtpsekZXlKBfeWiNVyAw+mQmbvjU4GdRNRcf3xyfrecGEtWEuRw==
X-Gm-Gg: AZFdTZeNar3EfaDWg32mMk+h1vf1MJWIvcKqyHO1rK8MtixybPQEVc5vVPuFe84PdSI
	a7wfm54BPplQZkq1rLmkLpw1mL2YNBsE+LV+Yq6igeLa1JUkLcM3eR9TdAXBuCLMOKdDqmbvt/4
	UbGZsoxFL013c7Oplqhwvt6LRr8XDdZTL1zmMY6KHv8vljImk+Eb/l4mIUEE8X+13+JPISqT5s3
	xYp2A6pU3Mi9XTAOCKzYkHars5dublKWeyUNdVyLR5yLrCReMthM9W1Hv16hjxqsMz1Mkm1MBLI
	st3S1lMCXZqxZDoE8SKVV/KKQXnEkkiQmtA3qhTJwxhTladh13Q8N6bGuPHcDMOsQxF6D5u0Y23
	UVLSoub3w3ehpWM9X+j21e7H1psRnBt/BkhlUqecVow5dzHNF+3Yy5idZhmhafmn3lNmZq6mB6u
	K5/8Mzd5SqRaQmKCQLUohSkYB1STFu6AgaHW5oILCsQJnVQUv5TL3shVIKL9E60jJWjQBlvkXXy
	Dlc9GFded7EsOs3gz8fhDqjS8WFGKeexxOIv5V/3Jxh/jrenmlMlsuOHr9aWOYbG4FofIkxrhja
	5vJy7RivUosVcw2DWt5mXH+dtRqZAMjGRWCLTyqTDgYgtSZXezJThId1YTy7exbD7Lg7c3epc3a
	Q1UZUreckf7nb5bbiVLxh
X-Received: by 2002:a05:600c:3b8c:b0:4bd:a39f:2316 with SMTP id 5b1f17b1804b1-4bda39f2499mr1963765e9.12.1797527500798;
        Thu, 17 Dec 2026 09:11:40 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda36fd65bsm2585015e9.3.2026.12.17.09.11.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:40 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:00 +0100
Subject: [PATCH v3 10/27] selftests/landlock: Assert audit initialization
 in fixture setups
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
Message-Id: <20261217-selftests-refactor-v3-10-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

The audit fixtures check the result of audit_init_with_exe_filter() and
audit_init() with EXPECT_LE() and continue with a negative audit FD
when the initialization fails, e.g. when auditd holds the audit socket.
Every following audit check then fails with a less useful message.

Use ASSERT_*() for the audit FD and for the audit_exec filter
initialization, whose result is used by the following calls.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/audit_test.c                | 8 ++++----
 tools/testing/selftests/landlock/cap_test.c                  | 2 +-
 tools/testing/selftests/landlock/fs_test.c                   | 6 +++---
 tools/testing/selftests/landlock/net_test.c                  | 2 +-
 tools/testing/selftests/landlock/ns_test.c                   | 4 ++--
 tools/testing/selftests/landlock/ptrace_test.c               | 2 +-
 tools/testing/selftests/landlock/scoped_abstract_unix_test.c | 2 +-
 7 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/tools/testing/selftests/landlock/audit_test.c b/tools/testing/selftests/landlock/audit_test.c
index 81cb31aa32ad..63b1b2a04eee 100644
--- a/tools/testing/selftests/landlock/audit_test.c
+++ b/tools/testing/selftests/landlock/audit_test.c
@@ -49,7 +49,7 @@ FIXTURE_SETUP(audit)
 	disable_caps(_metadata);
 	set_cap(_metadata, CAP_AUDIT_CONTROL);
 	self->audit_fd = audit_init_with_exe_filter(&self->audit_filter);
-	EXPECT_LE(0, self->audit_fd)
+	ASSERT_LE(0, self->audit_fd)
 	{
 		const char *error_msg;
 
@@ -652,7 +652,7 @@ FIXTURE_SETUP(audit_flags)
 	disable_caps(_metadata);
 	set_cap(_metadata, CAP_AUDIT_CONTROL);
 	self->audit_fd = audit_init_with_exe_filter(&self->audit_filter);
-	EXPECT_LE(0, self->audit_fd)
+	ASSERT_LE(0, self->audit_fd)
 	{
 		const char *error_msg;
 
@@ -841,7 +841,7 @@ FIXTURE_SETUP(audit_exec)
 	set_cap(_metadata, CAP_AUDIT_CONTROL);
 
 	self->audit_fd = audit_init();
-	EXPECT_LE(0, self->audit_fd)
+	ASSERT_LE(0, self->audit_fd)
 	{
 		const char *error_msg;
 
@@ -854,7 +854,7 @@ FIXTURE_SETUP(audit_exec)
 	}
 
 	/* Applies test filter for the bin_wait_pipe_sandbox program. */
-	EXPECT_EQ(0, audit_init_filter_exe(&self->audit_filter,
+	ASSERT_EQ(0, audit_init_filter_exe(&self->audit_filter,
 					   bin_wait_pipe_sandbox));
 	EXPECT_EQ(0, audit_filter_exe(self->audit_fd, &self->audit_filter,
 				      AUDIT_ADD_RULE));
diff --git a/tools/testing/selftests/landlock/cap_test.c b/tools/testing/selftests/landlock/cap_test.c
index 35a419c46764..0bc248cab5f6 100644
--- a/tools/testing/selftests/landlock/cap_test.c
+++ b/tools/testing/selftests/landlock/cap_test.c
@@ -1018,7 +1018,7 @@ FIXTURE_SETUP(cap_audit)
 
 	set_cap(_metadata, CAP_AUDIT_CONTROL);
 	self->audit_fd = audit_init_with_exe_filter(&self->audit_filter);
-	EXPECT_LE(0, self->audit_fd);
+	ASSERT_LE(0, self->audit_fd);
 	clear_cap(_metadata, CAP_AUDIT_CONTROL);
 }
 
diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/selftests/landlock/fs_test.c
index fb7db4e1cdf3..dc7b147abdd1 100644
--- a/tools/testing/selftests/landlock/fs_test.c
+++ b/tools/testing/selftests/landlock/fs_test.c
@@ -7559,7 +7559,7 @@ FIXTURE_SETUP(audit_layout1)
 
 	set_cap(_metadata, CAP_AUDIT_CONTROL);
 	self->audit_fd = audit_init_with_exe_filter(&self->audit_filter);
-	EXPECT_LE(0, self->audit_fd);
+	ASSERT_LE(0, self->audit_fd);
 	disable_caps(_metadata);
 }
 
@@ -8083,7 +8083,7 @@ FIXTURE_SETUP(audit_quiet_layout1)
 
 	set_cap(_metadata, CAP_AUDIT_CONTROL);
 	self->audit_fd = audit_init_with_exe_filter(&self->audit_filter);
-	EXPECT_LE(0, self->audit_fd);
+	ASSERT_LE(0, self->audit_fd);
 	clear_cap(_metadata, CAP_AUDIT_CONTROL);
 
 	if (getenv("DEBUG_QUIET_TESTS"))
@@ -9660,7 +9660,7 @@ FIXTURE_SETUP(audit_quiet_rename)
 
 	set_cap(_metadata, CAP_AUDIT_CONTROL);
 	self->audit_fd = audit_init_with_exe_filter(&self->audit_filter);
-	EXPECT_LE(0, self->audit_fd);
+	ASSERT_LE(0, self->audit_fd);
 	clear_cap(_metadata, CAP_AUDIT_CONTROL);
 
 	if (getenv("DEBUG_QUIET_TESTS"))
diff --git a/tools/testing/selftests/landlock/net_test.c b/tools/testing/selftests/landlock/net_test.c
index 50b637354b51..c1b6e288c965 100644
--- a/tools/testing/selftests/landlock/net_test.c
+++ b/tools/testing/selftests/landlock/net_test.c
@@ -2957,7 +2957,7 @@ FIXTURE_SETUP(audit)
 
 	set_cap(_metadata, CAP_AUDIT_CONTROL);
 	self->audit_fd = audit_init_with_exe_filter(&self->audit_filter);
-	EXPECT_LE(0, self->audit_fd);
+	ASSERT_LE(0, self->audit_fd);
 	disable_caps(_metadata);
 };
 
diff --git a/tools/testing/selftests/landlock/ns_test.c b/tools/testing/selftests/landlock/ns_test.c
index 52206ad94eca..e9963a464fce 100644
--- a/tools/testing/selftests/landlock/ns_test.c
+++ b/tools/testing/selftests/landlock/ns_test.c
@@ -1948,7 +1948,7 @@ FIXTURE_SETUP(ns_audit)
 
 	set_cap(_metadata, CAP_AUDIT_CONTROL);
 	self->audit_fd = audit_init_with_exe_filter(&self->audit_filter);
-	EXPECT_LE(0, self->audit_fd);
+	ASSERT_LE(0, self->audit_fd);
 	clear_cap(_metadata, CAP_AUDIT_CONTROL);
 }
 
@@ -2614,7 +2614,7 @@ FIXTURE_SETUP(ns_proc_open)
 
 	set_cap(_metadata, CAP_AUDIT_CONTROL);
 	self->audit_fd = audit_init_with_exe_filter(&self->audit_filter);
-	EXPECT_LE(0, self->audit_fd);
+	ASSERT_LE(0, self->audit_fd);
 	clear_cap(_metadata, CAP_AUDIT_CONTROL);
 }
 
diff --git a/tools/testing/selftests/landlock/ptrace_test.c b/tools/testing/selftests/landlock/ptrace_test.c
index e0e7f95e889b..10371c1830ad 100644
--- a/tools/testing/selftests/landlock/ptrace_test.c
+++ b/tools/testing/selftests/landlock/ptrace_test.c
@@ -323,7 +323,7 @@ FIXTURE_SETUP(audit)
 	disable_caps(_metadata);
 	set_cap(_metadata, CAP_AUDIT_CONTROL);
 	self->audit_fd = audit_init_with_exe_filter(&self->audit_filter);
-	EXPECT_LE(0, self->audit_fd);
+	ASSERT_LE(0, self->audit_fd);
 	clear_cap(_metadata, CAP_AUDIT_CONTROL);
 }
 
diff --git a/tools/testing/selftests/landlock/scoped_abstract_unix_test.c b/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
index e006dba61652..5e8224623780 100644
--- a/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
+++ b/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
@@ -288,7 +288,7 @@ FIXTURE_SETUP(scoped_audit)
 
 	set_cap(_metadata, CAP_AUDIT_CONTROL);
 	self->audit_fd = audit_init_with_exe_filter(&self->audit_filter);
-	EXPECT_LE(0, self->audit_fd);
+	ASSERT_LE(0, self->audit_fd);
 	drop_caps(_metadata);
 }
 

-- 
2.56.1

