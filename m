Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527510;
	b=Ua+zddx9lLKDVGsvQRP2pKOYqcktVIm0snLkAfAWT5sxvCdPxs/g+O3h0hTnHa+Bh/Sf
	 7OAUsGSt5U9WAPdvd2bJdOyhEsbcqOY9QtA2CrsDSUdjNzmI0Q6DCL3F2BjhOmtpvG5UB
	 mCKjwK61pTuCd8ckAHk8cwWqD5Wl3Tes0CUIvw+f6+EodlUuMLiCFVd6P5NKcsfUtrDOd
	 yIVE9s7O/++xbp1o28IYVMtK6msAFkirR+lVE8vRtTkhKEKzhs0+7WWUu0BIdZWwj1vre
	 RtUXwp7CgkAzKpHU6DPyTJpbzz0Fz//JM4QaXUsCxY/MArEE1jTAGhZujOe+SiSX9OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=pkPamppEdi3X8khJaTNnLy6mlGXm8gkJYhk+1xytw20=;
	b=ejT1kSRXyXjwdD8L0Rm9mDwFQYsHRXHS9iOus58NTp07WM8Tf2fBQb2uAcB7p7Zi6Dmo
	 mLNhmlkmaq/XLqpoU3aQmspCK8KSXFg6W3YuVUTepPW7wJWybNAq7qTXib0zNlsbEodqb
	 G7SLyiq2hYXqza5hrPS0HHSiWB3HY98D8gY2sOP11kW+veoSxI+NdNx7Qtiw7YV9j/aOV
	 ZBmsued4ghcvCdGZ3TYhd17nIWB6YuTBHP1KQMhP7Ye//08fk35r73UxWGmHGKHruF8xf
	 AURU/yvbBodv+O6cu8scmKdpq0jisTUfnQjH3v+ub4/OKoRH6JCPDVlihP+ePsT+Ohg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P/epvi+C";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B1760A6F4E
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2B1760A6F4E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P/epvi+C
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a358881793so666805f8f.0
        for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 09:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527508; x=1798132308; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pkPamppEdi3X8khJaTNnLy6mlGXm8gkJYhk+1xytw20=;
        b=P/epvi+CR6P9sFHrjzxMLFZqE71JUMnqlPwe0NQ7Uz4TWSTZQHEB4a5uLDOy1Tx6HS
         1VOyZxN+NniarwOWBQ43Yddsq/GG99gnxi8b9R6w6sWGK5qKuoIs5mpmE+MyNvr5ipWS
         EXsrbdgxB0E0lnk6rY31XFggELbTGBwHV2FjM6Ck0jQq1RHLXWpKfgZDhw3cp1JHLyyv
         68ROErICVlJRJNZlWXvKr7ekyusEIFvO5LvON1JGtqf5iazqc+aLkeCh4K3l7wWauoeK
         pDfe+niumpg+cKNYppm+LQv099tGrH6JkIm+f5BVxrr/4LKhc/Xat3/+8Ha8EPozG7cJ
         n1XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527508; x=1798132308;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pkPamppEdi3X8khJaTNnLy6mlGXm8gkJYhk+1xytw20=;
        b=iS5e1n56YVXUBJMArQFXHKvu2KBozKY21npmlX4za84cyBzHvWvyrBF2qh/WekrX0p
         OiAQNlLksaUKURanf+0NAZQPgkDhRFU5WozIsc5ZGbfm/CIgEQs100YPyxyIWtz+Qy2r
         gMANfz+Opv+xM7AsYdmiWeWa+NCAqLyCCLiYM/FTyqljfGdD+VamIlFswNnLO5ObBJsh
         XM9WO/tJpYmkwI1H0Sa/pWzGF67wAdSBX3Kb2OYITPuG0+FKrx04wMoHMzNyqi+RKgPI
         UlZoleS328jQGdVMlYsEZXPJ3Y7aI2YUGYU1+ZTcdhxubbVbbVK4N7ujqs1UERt/4zco
         F11A==
X-Gm-Message-State: AB4q+uFS+ZJWT2aORxrIY/4sXtbor+Kmys5N+zZmb3a8WnM+qXLbhfJV
	BiGA3I/5GGmg/nVnhiVWgyk0X7F77ZTXGmMTWF4BvAeCMrJsfOxlO3rpodakyg==
X-Gm-Gg: AZFdTZfQxSu38M+SSw/gN9HIfti4N8kjLYNOViOOvvKp8xHKVuJHbnMW2QGyxVTf6y7
	XE2NH+7d+CmDiwwypU7ZdzNlQqPDGQEw6mTSNAE4+JBwnHwvYgTHYm5YUpQ6Xn9ojSqGdCf9AWa
	QLoF2VzQlhrE5t8taUdl31v+XgNJgOj7Ay+Kj9mUxaEMxqjIWLSBchCIQnJX0J0B4s0i75WN+op
	7jVay7nl2ieuX4HKGknRzfcOCHuLXdb/hzbZ5EN5nm9z08M+3I0yF9lMAI1dwQSnaYB71Z28t2O
	0dR+gnZPrhgAkyB9w8t8aRuf0HSdOdEiw7DcQYVcEouZPlSSUajK/MxR52pXW40GY9nD4gUN0M8
	qmfgkEKFxlWNo2HgrgKla/ecyc+CaW6XbYZy2kzGuIcKgDQRLdlFmlwGy637b54FvWru1F6Ozbs
	mkyovbENGfg2YEfX2QGHLA/5M8vHJzdE0X/XCOa0M1u7+VRdYdTlr7vvmuZW0cDu23p7cnkyd5K
	5CSUPz3Q/8U8D+TYGdMqlz7dK/pOQgE5fhpLsGBjkMUf5krNPf3dT9ThMDbLbYOG7WrPzeOfdoa
	oid1Mgmi/+VbemduyBfzI5x162iqq/cbEGkp4Hsw0iXiI0Y9AY/lv0NRDiZNqmH1N1quOfInN/6
	VSL8w7tP+NQmQxX0dNvWK
X-Received: by 2002:a05:6000:26ce:b0:49d:7e8c:e89c with SMTP id ffacd0b85a97d-4ec1d5ae8b5mr4497911f8f.42.1797527508508;
        Thu, 17 Dec 2026 09:11:48 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283edsm13044785f8f.42.2026.12.17.09.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:48 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:04 +0100
Subject: [PATCH v3 14/27] selftests/landlock: Make audit_message large
 enough for any exe filter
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
Message-Id: <20261217-selftests-refactor-v3-14-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

audit_filter_exe() copies the filtered executable path after the
audit_rule_data header in struct audit_message.  The message buffer was
sized as PATH_MAX + 200 bytes with received records in mind, but
struct audit_rule_data alone takes 1040 bytes.  That leaves only 3256
bytes for the path, while the kernel accepts up to PATH_MAX bytes, so a
long path overflows the message.

Size the buffer for an audit_rule_data followed by a PATH_MAX string.
This only makes the buffer larger, so received records still fit.

Also check that the request fits in the message and return -E2BIG
otherwise, in case exe_len does not match the filter's buffer.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/audit.h | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/landlock/audit.h b/tools/testing/selftests/landlock/audit.h
index 1e533b4e26db..173dcd1088db 100644
--- a/tools/testing/selftests/landlock/audit.h
+++ b/tools/testing/selftests/landlock/audit.h
@@ -41,7 +41,11 @@ struct audit_message {
 		struct audit_features features;
 		struct audit_rule_data rule;
 		struct nlmsgerr err;
-		char data[PATH_MAX + 200];
+		/*
+		 * Large enough for an audit_rule_data followed by a PATH_MAX
+		 * string (see audit_filter_exe()), and for received records.
+		 */
+		char data[sizeof(struct audit_rule_data) + PATH_MAX];
 	};
 };
 
@@ -171,6 +175,9 @@ static int audit_filter_exe(const int audit_fd,
 	if (filter->record_type != AUDIT_EXE)
 		return -EINVAL;
 
+	if (msg.header.nlmsg_len > sizeof(msg))
+		return -E2BIG;
+
 	memcpy(msg.rule.buf, filter->exe, filter->exe_len);
 	return audit_request(audit_fd, &msg, NULL);
 }

-- 
2.56.1

