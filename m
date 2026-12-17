Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527489;
	b=J+2weo1dsI4Lk0V/d717+J2PTvIfsYRlZpz6pNZIr8ApI8aQvCFksZUHEvpnhBMm4dxq
	 9puK20Y8yuGKeJCMrGn5xCjG44oizYz8MoNk5Hg+NAOFVDCQo5Q8mGAIGAGFg8RgrMfUB
	 umCqfmPcKLVGS8cXLtg9OQUELOJojp0OkjROClPNx2tpd6tpNMYHSd+nDNqd8w+7aD+eF
	 KOBZoMQ03y7BG/IVdLzXfyfclAWud4QVbo76RrZ9IdMnC5n+Vxo4I4w76RXjFvHUZDuFE
	 ZQZhtuC3+UIN1mZFvdj8ANF/adeJ1dpVDwIctU7Ddj0B2LP21Z5aOxjhlQDlMirNqzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=0naJpRAN61k8reZ9sSf6jKRKY0FdX5QYKcnzLapHB+k=;
	b=kUVbjUPZMquXMwM/zsXLL4Av+6H2L5KN67fvnwPPT48UiyVwpnDIU7+Lhgx/dJLfW62c
	 jr2jsDVbBvAQKW7cIEFKm7JRpP6sCDfdXUD9d2KR7zWzG/aONQ4RKJxuLxSHmYSSyr5nK
	 Gm8cn6rcmL3ryT/NsPLzfKt3s3tE0B1Kj55++t3TqaN/QncLzZ53eTePb2ogJ5WZHKz/x
	 JmhBrmrioK6U0tG1+h9IwJ8cWfF6w4/o7DCKwu3Bq1moh0lzil3iadjmDFTR2tPKs83q7
	 UZV5M2LN852kWHxae3R62z3aGQlj6B9VC3NowCmCUF2InXiajU/h/pNjO+wfb3wbIcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OCaN9jSM;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E001C606A690
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E001C606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OCaN9jSM
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so7536655e9.0
        for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 09:11:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527487; x=1798132287; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0naJpRAN61k8reZ9sSf6jKRKY0FdX5QYKcnzLapHB+k=;
        b=OCaN9jSMD4YDesfG+4jlmBDQW9Db6orw6nUJnKTUbbL0vLcC9i69JTRJ11A+SG7L9l
         vIqluat9XDrnfHdxhmU7b9m2BDjR/QxwqWrT6Q+ZVilQuqyC7y/MxFlNeeBS/ijO/xkx
         BzxiWAQF6KJpH1p3WMHfAwlsw5inkAKW3NDRvr26kyQkb5yzo+MJztjU3A2nJIEfTgFP
         HM5P+ZnuivaIkT77ltr3VWERmYepL/Y2cinS1ZSGLcPgqwRZnJcTdYZsirWkfN3cNC9W
         DwUo44GuQE7SG9Fq5n/QNSCAnH8vU1sJCAGPs8h14YJuCGXM9akicQTEf3bbv9VTtmvz
         xMoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527487; x=1798132287;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0naJpRAN61k8reZ9sSf6jKRKY0FdX5QYKcnzLapHB+k=;
        b=L33d/3wQ5wux/ToXdOeIEct54QjMkApOIV8MEnCPkUVOsskPEVj5cjVHnc02rsV5bp
         0pIC0LxJmmUnvHMu8HsaQFA3wVJbOyy5eEmalYnZY5QZTvSBKYd9XjWjU4oHUBfa9Gdu
         K+cCit9JT7/heGCRu3IplWRPI/uem+Hqe+NnaaX24AJ09uL8JGgnCQGYBVVTx1No6srC
         BIef+aJrv8G9Q5MoMmyDyHBWmG2Po/erQWeLLhCUvKIDF6VI2nyX4jd/Dl25VYgG+U4h
         ZlBHJ2hgca0Nb1j3PCN9pguMLjH/6omjAB3yeesDG8cimrOxJFemEwK09zSkY2XfY8+E
         KGEg==
X-Gm-Message-State: AB4q+uFhjEvgA8YIRFue4amFkdoo1NkHS25TcyXeNjMvQoL9xYJ4Mvz8
	wQRT6Gb0/MBl6EQImdWsjWKrqCbdxQseOaLV1Wxk5xpLMIbV2Etxs3Wq
X-Gm-Gg: AZFdTZcUWTtJzJKxmNhFAALFwVM57D7lhT5W40HyZOyIYa1GizOioz5yNcfQakksPdn
	4OdHTfdIYRR6DqvQ+sKSm1iv2ctZX8Y+e6OSjcSgbovVuWtHam/Wz3pcOD+Nn80ACTd7xV4WeIc
	KxBe3cBzRTpIQUMJuyymdUj363+Bi7PD4K37kknQCIbmp1EEOELGyVGRC1znbGht9bJ9HV3seEc
	CQvuo01SOZOQCZhSC8Nv+/4YjaOjJQEb7/N7zhumUE/HNaL3gwiu2Bfsu4xsgAU2jSoSeT/abv1
	XhrcPuVNsmFYrs0gneAyd9hMs3rg7Sn7UH+JDmUaOp5h434ucllyZzC5VGgML+d0b8eHljPuwng
	FORAIjIG3Rh6EGfxoUDfqUhQyfEGnrLzQj3G5Iko37PDxhZtFIVLDHedzyid7d/GzBuX8j+vgDb
	4NljV/nkTEKaQtQBirTz0CNr7x2saVVzvdXmMM9YKx47Z2FY+mUwniuxlG6mpoiYjRlH43yj5nG
	YMA5ToofHx8j5TQZ6vQB5PDZwXANzWn2pTbBNrGGLzcR28qGw9y4Uxl7aMIAyPjoluMai5NH8C1
	SU5C0q/k0CWoFgjsemPz6U4UPExuxtBHbeB9x6uJeoaA2UKJ680R/zNfPdQogovfGgTG/m42iro
	=
X-Received: by 2002:a05:600c:e551:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bd9e0cc192mr35528365e9.19.1797527487146;
        Thu, 17 Dec 2026 09:11:27 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm231208925e9.3.2026.12.17.09.11.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:26 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:10:52 +0100
Subject: [PATCH v3 02/27] selftests/landlock: Propagate EXPECT failures
 from forked children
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
Message-Id: <20261217-selftests-refactor-v3-2-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

A failed ASSERT in a forked child calls abort(), so the parent sees
the child die from a signal and the test fails.  A failed EXPECT only
sets _metadata->exit_code, and a child that exits with a fixed status
of 0 hides that failure from the parent.  The child in
trace_fown.deny_scope_fown has this problem.

Exit with _metadata->exit_code in that child.  Do the same in the
audit.log_subdomains_off_fork children.  They only use ASSERT for now,
but this keeps them correct when a check becomes an EXPECT.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/audit_test.c         | 4 ++--
 tools/testing/selftests/landlock/scoped_signal_test.c | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/landlock/audit_test.c b/tools/testing/selftests/landlock/audit_test.c
index 4bea8c880a4d..502a0825d877 100644
--- a/tools/testing/selftests/landlock/audit_test.c
+++ b/tools/testing/selftests/landlock/audit_test.c
@@ -314,7 +314,7 @@ TEST_F(audit, log_subdomains_off_fork)
 		ASSERT_EQ(0, landlock_restrict_self(ruleset_fd, 0));
 		ASSERT_EQ(-1, kill(getppid(), 0));
 		ASSERT_EQ(EPERM, errno);
-		_exit(0);
+		_exit(_metadata->exit_code);
 		return;
 	}
 
@@ -347,7 +347,7 @@ TEST_F(audit, log_subdomains_off_fork)
 		ASSERT_EQ(0, landlock_restrict_self(ruleset_fd, 0));
 		ASSERT_EQ(-1, kill(getppid(), 0));
 		ASSERT_EQ(EPERM, errno);
-		_exit(0);
+		_exit(_metadata->exit_code);
 		return;
 	}
 
diff --git a/tools/testing/selftests/landlock/scoped_signal_test.c b/tools/testing/selftests/landlock/scoped_signal_test.c
index 259cdcc8aa5c..47307dd2e242 100644
--- a/tools/testing/selftests/landlock/scoped_signal_test.c
+++ b/tools/testing/selftests/landlock/scoped_signal_test.c
@@ -1090,7 +1090,7 @@ TEST_F(trace_fown, deny_scope_fown)
 		ASSERT_EQ(1, write(pipe_child[1], ".", 1));
 		EXPECT_EQ(0, close(pipe_child[1]));
 
-		_exit(0);
+		_exit(_metadata->exit_code);
 		return;
 	}
 	EXPECT_EQ(0, close(pipe_parent[0]));

-- 
2.56.1

