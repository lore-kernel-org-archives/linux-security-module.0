Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527520;
	b=deaZt0OfPI/qvuPUcpj/z5HvgF06VrTaTixRSPdugQ7lH8EbDtihMr3cCmbGth6tBpV0
	 b9r1df3L1SGB0dnz3O6Ug47vdJwgJZQR+3wAmCrxYKOU5PdaCcQaPbv1g/twdPkfsfeQ5
	 AYQ/DhVkeuMlRgFdeJH14nEREGUcKT2waB9usz6DnzUPTN69m9WFqK6xxkvMoQeduYjKU
	 kmp49o/6ajKDcDGujHtUiSLBpq13h+q5bbDAd8BT1bOC2AkflAnTT/lX8F5/g2dK00pkZ
	 yYxLaX7SixXrYxUIUiZOejF00lVF1DOok5A7ILx9V1a7nZle44TNHxl/URvcqgbTPrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=h6GPL6nI07Sn60ia7W9Gupm81HETbkDyOuofRdY4NXM=;
	b=WWqqcrOVkjLtTbR3Ss13h8u28R4tfN440qY30tnlW+BwKXbiTzltgsnPewiaT35A0cZb
	 kwzRmf8fCe3bylAWQiwGFztOhQEwHc5yyw75Ce8s+UvtlOF6rGf/kCiXv7wUZaEkcpVYU
	 lVuOl/QiWY1qZSjiTIX15HjADYc88sqTDL4jjXG6a8SAz4NtsrsiTpJ40MBNAtpxefN1U
	 haWntc2bh3G31fP9mZnUGYpzuJKaurHfGKVhyrDEFWQYWdhyrnuYQS3TFYfgbMBiQ6Fld
	 wr8DhMWxnennbVLcIKPLeoVNVXiS6njwi3biVCmRWWO8CSRLW7QTU8Dp2PoDRiOzCQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JKbBU1Q5;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81715606B4F1
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:12:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81715606B4F1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JKbBU1Q5
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso9737735e9.3
        for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 09:12:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527519; x=1798132319; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h6GPL6nI07Sn60ia7W9Gupm81HETbkDyOuofRdY4NXM=;
        b=JKbBU1Q5qHbEQXddd/fbWlac1g71KtdGQpx5o8cVA4rO3ssRDYY3+KvXZpeMQO3+lJ
         NEVXgEKcoQphS4WPdGsTtFxBfBsfrtrZS6EKVMBb3Vguiyvl/hbKyQ2Z/u1MBSY0CBCQ
         PKpHY1PDmz+RjHxQd1nynelTdm+luAe/cG9Ev7r1/BSyaMnk9DTcFf0jxdIltBFlQTBr
         +3ioDP8WdkQm5cmO75nv13mVna+K2b2Kzup6h/5QB54wkC6+aeEyZbz9n+b//C8eQUd3
         gI8Uc1huAMehG2bh1knaAeiIBXuiwPgNJxgIyiQy5u+bXgxGL+1ze6rXZW6aY4POTLlh
         Zofw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527519; x=1798132319;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h6GPL6nI07Sn60ia7W9Gupm81HETbkDyOuofRdY4NXM=;
        b=sg9sAOAR6Pgkr7w3DXyK88wWK4A45t4H20g0xps3DF/4hfZubzDZGdurihl3SsQ7lx
         ZT2sDW4HZlzIH0/5COL+eeVum/s/lwJKNfNcrkHtpk+FngM8kRZRZvyG/mJBCJFa7N6p
         1TIXIFTLe/nnFDjy5BO5FtvCL3rQsV9kOw2xXLygUglmAxrBKGk0OejZzKv+c4cOClC0
         xv4hVAny7G9R/VWbpy+iA0/yHdpWFtJdTUCAi6aRWKP2YuZvoyq1WqWoTTTU7623aXsI
         FJ571tKluCCh33osOLZhapdFiP6D5r2nubvBGF7HhU9AHktrofqs33VW+/zRVSop7XEM
         7AEA==
X-Gm-Message-State: AB4q+uE9QVxZsdvmQTFruSg5JzsJA5wKTGWsxX2WtC/9PhlH9Iw5ICLU
	03TfyX9ouPsL9K3RhFUX4G4fe4dEvvKPoWS0KlFRmF7nXqp3gkYNALSh
X-Gm-Gg: AZFdTZf1f+qYc/dY+HZk6B1+o+RSSVsSBJVIqdbJ40KLPXWf++ULRX+oFQIfrC8paoX
	HKkBSRB7EeM4cprrEluJun4VbHlPG5YDcJp1bZYKB+MyL0/jK3vvUsYG/RQDf/A9c5u1EMa4PIm
	dSolk5QL7ZCHPMLrKJNexyUa3CJYw0p/7zyNwte+vjiFKzRpzsxX0rmttFkdGU9oskrE2+gRlux
	S+ucLJIVbiQTIbzfM8fjQQv4frPybMrzO+L7TwPjxUkdCbbkV/22QULArYEXKWjHEUewFapucIw
	bSRCvxbivdS7b2oZRqSzJdgxfWLe3i4vA/i9U+C73IPVe7uT6FjkrGnC/yw1sNNHxYay/aRoo8Y
	T3sUuQuPNkVx0n4qALjbAnnR+/UoaQhmBuL2Mu+dblR5/LpbRXXnRqoR5VAPq0Ah9yFWjUVwtb9
	WbwLEv6iYcKeZOQ9uztWde3RCrPPi+4waZvxRwMkkm5vQKQyy6V252ha5eSi3WxZaIx067QZpw0
	ZQVpOII6T9kM3Cgc8VIdCWJWxn6zk84SXp3sfGfC5HXq3CBe04kKxn3iJ+BHg+EVULls7R5wL93
	wokrOJsuTeZ8SUhkg8ll7ALX4iXkyJIWSIaz8SctNjs2z8taXFu76ye5e8Et6wx+yyIi+Zsy7YA
	=
X-Received: by 2002:a05:600c:4e03:b0:4bd:8f32:ac1a with SMTP id 5b1f17b1804b1-4bd9e0ba925mr46521555e9.13.1797527518695;
        Thu, 17 Dec 2026 09:11:58 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm13671699f8f.31.2026.12.17.09.11.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:58 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:10 +0100
Subject: [PATCH v3 20/27] selftests/landlock: Fix the snprintf() error
 check in matches_log_fs_extra()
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
Message-Id: <20261217-selftests-refactor-v3-20-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

By storing the snprintf result in a size_t, the chunk_len < 0 check
could never be true.  Store it in an int instead, matching the return
type of snprintf().

Fixes: 316d06b01130 ("selftests/landlock: Add audit tests for filesystem")
Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/fs_test.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/selftests/landlock/fs_test.c
index e78e1483e7cb..a982db01a87f 100644
--- a/tools/testing/selftests/landlock/fs_test.c
+++ b/tools/testing/selftests/landlock/fs_test.c
@@ -7504,7 +7504,7 @@ static int matches_log_fs_extra(struct __test_metadata *const _metadata,
 				     (extra ? strlen(extra) : 0) + 1;
 	char log_match[log_match_remaining];
 	char *log_match_cursor = log_match;
-	size_t chunk_len;
+	int chunk_len;
 	ssize_t escaped_len;
 
 	chunk_len = snprintf(log_match_cursor, log_match_remaining,

-- 
2.56.1

