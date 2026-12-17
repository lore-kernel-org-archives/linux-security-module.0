Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527494;
	b=XqcHhpAc9/iPnrbs4/AgR/rbtXo0ZtzY4A/2iu/LHZOnPNNugfn1iuU+KdaVmzn++1sL
	 KBeQYJGf3oc6bpZaKpBS/QSad5v01y5W/a5AoB2iF8K97lyc4mbxCMDhcrpxKuYZQNBba
	 HwSUwu3d6yRiPWyLPmwoRfGlO5Zwy98CT7CoXr+n+4KYwvlXU8J/aTZraRZXgCVeaeL3w
	 4sxNBnYliWnfeRgB6cJyaqfrUsPThznP9ag47ZGyo+tkl2AXWugurUklJYiY9rZi/imD7
	 jiy1uqXwIwM4znX5PhJBSLD2XnTFD5UADdzowtXg93cJyIl15BHWwqOTg2zvdBuNLTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=sOCKuqKAoUyLn4a4F7GbOPzt8V1RUliEGP/IFBKuRj0=;
	b=kYqYYTkKCmwV6bsOd7xS9AITFYSiVqUAylPMEJJwraiE5xqksmIxb+HEYy2h3K/dKLdR
	 xnYVeiTtTXieHvvsVhQerCUlml0qaLqOdZoxAzZkIa7mT94evBsc+ir3WFJpBuF5KFL5x
	 pm8i+zatOnzQC+h5IewvzbsaP4xJpB/r4WzCE9cvXr1gS9Aa0ib93OCEr7cGf7eBjxkEa
	 RvwtB/PXSIeEVjLrXHzDKvtEjH7Qvvs0pg4TQXdMAioCLFFiR6FYrPrADaBs0LQgDs36K
	 ofAlkhM0QPd1vmjcD9LTxz9wKoztgEA6Nb8tUALQFp2ulqX82d2hoxITph1j9lJscuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wHXtTcot;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E61C260A2600
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E61C260A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wHXtTcot
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd999df950so8163695e9.3
        for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 09:11:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527492; x=1798132292; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sOCKuqKAoUyLn4a4F7GbOPzt8V1RUliEGP/IFBKuRj0=;
        b=wHXtTcot/9YJoNXIHftcCYplz104ZnI04RlwIbgQSxOug0t7tVw5o1tq1SZ5lh3XoU
         BkQFO+n+Bm7XE7A8wc4ukW+O1evilxdGBDyPeIqOtgrLVtwQcTt3fLWiJMoQxRzO+mfs
         rwhcz39DgQ6yEU3ZnuaNqcV1luQr5VAL+mGjKjQx9P616Jkbwiv+xpyACfJCxVOgAI5F
         hjX0VOe6wr2Hcb6MHz7mPfPqLnmZBNzfPY3HaESOpJC/PPnx8eCMATpDhXVhtddN84tT
         /DRbzgFl4Z+Ej9QBRC+athxsKW56kC8gWsFuECAGo4FgBE4VTR4AxPzGHq5rPQapS8JZ
         CBNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527492; x=1798132292;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sOCKuqKAoUyLn4a4F7GbOPzt8V1RUliEGP/IFBKuRj0=;
        b=zDqL/70DnM6rooc5F4gE+Wk9KvuSaAUPx41pSi+8FSKwHY8v7GcB8ogUO/fOJdzweC
         CXxr9TkLRlhvGyqhAYZvajz90Aaq30pfeaYlWclxaFrNJVW0zvNBGF56Ou/ZNYa89W6Y
         kihjSRym0fAsqbN9M3S947QYKxr6pVsTNNmpzBQkmzqOXvxonIAqG/tOD9feNEROXAvW
         n8LI5qUlFICN4HgB7uAFpx3jtTVwMGzBlt9ZWRkw+EOdDWgCUG4o/bHEHs2hoCIzrT1v
         zVoqPhUVYIj/+W7opUJyD8eYX8D4UrowVUULhyLOjEpINsxts2Y5hU1pQ9BlLd9bA3DV
         xFcQ==
X-Gm-Message-State: AB4q+uH0pWKH5maUWfoQ5EepABo3jBs+335sci3NnG/DvSP577ws6tsP
	OpqjRCWxisL1Fd0OtEO/y+awb/DHW+BGShUEbPbTJXPjMt/I0+xLHlkk
X-Gm-Gg: AZFdTZdUwoNKYBcrl+sz/C7XjugZIJ2LEVNvGsPnYCYVbaMWQBKT5C+5Nu+4he8lumK
	HGLzL/foAJf6BqBqfI5fXciE180yGeGDXGjIV2O554ByKFG6QnjoIgvOjCWgxuejh2T4ODd+4DY
	3FttwxyCMn+HuhPKEQrqZExT+bw5BAVs2YWeWh9EeM7No9eiasXIp30KjBO6OqWLjfgQ3MtWopt
	g8rYhRPS+C44yGCQWMxK5HxVNjRefE8YNyok+LdGO73+otddibBBXPb9YxisbL8D62F3peEmIz1
	ly4DTE7QvK/iquhMf/cB5fC0NggSwIcC88RtrRYxxX3rL1qWMpyR1S/P1wobh7w4b3Jlz++C+sw
	zU/JuAx8Xk0VCCbO0GMb0OabTXbAeYCUvSeLVjeDo2pKhvYhEQWjxcW3quUx8LM1l3f3ATcRslw
	OijYffZpoUGMVuWN9e3uFPtvKQL3URJGrtgXk/hxYNObs7eyAIHOgE4lkEPIJkxV/34S4HQSN6o
	bT9WA5foY//fB+LL4ibLxuxD8Jo70GYMSO3JEPGn6GD6bgP2W4Ctp76gbr0ZmRXJILuizApZHmG
	YSvppBpXyluyYhLDgzpOVuVh8q9lurl4uB6A3zM/cUHftSQSarKXV7nRLekep3SHINe3thPGZUJ
	M
X-Received: by 2002:a05:600c:4694:b0:4bb:e5d9:d4f with SMTP id 5b1f17b1804b1-4bd9e0cc8camr45125705e9.21.1797527492212;
        Thu, 17 Dec 2026 09:11:32 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b5d08sm230207905e9.14.2026.12.17.09.11.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:32 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:10:55 +0100
Subject: [PATCH v3 05/27] selftests/landlock: Fix the openat() success
 check in fs_bench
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
Message-Id: <20261217-selftests-refactor-v3-5-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

fs_bench expects openat() to be denied when Landlock is enabled, but
only treats a returned FD of 0 as success.  Any other valid FD falls
through to the errno check, which then reports a stale errno value.

Check for any non-negative FD instead.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/fs_bench.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/landlock/fs_bench.c b/tools/testing/selftests/landlock/fs_bench.c
index d13a88dcd1ed..78d1efcb2d20 100644
--- a/tools/testing/selftests/landlock/fs_bench.c
+++ b/tools/testing/selftests/landlock/fs_bench.c
@@ -189,7 +189,7 @@ int main(int argc, char *argv[])
 		fd = openat(curr, "file.txt", O_CREAT | O_TRUNC | O_WRONLY,
 			    0600);
 		if (use_landlock) {
-			if (fd == 0)
+			if (fd >= 0)
 				errx(1, "openat succeeded, expected EACCES");
 			if (errno != EACCES)
 				err(1, "openat expected EACCES, but got");

-- 
2.56.1

