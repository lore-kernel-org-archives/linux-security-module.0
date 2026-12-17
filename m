Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527522;
	b=CLdObHyntKaTpv2Rh+Ml6IYyNDYFfJsk4VuzZS+8lPv5IIqx/YekFFXIC526UWpp389b
	 8o8LHGyCgmPvuvvlUMR4hbORwNTE2//AFTNXQBGKddSBH/x7LmDxrjEIJ+le6NuCWF8Py
	 /ctiJTwUxqEnmxTQxudIcKEi0sDxT2a4zsA6tMQ3egwfEPfaWMcg3scKoRIOBf4xixtg+
	 CYoFE+z616vxkfC0G86TorDCT1sj7FVxzX0J3ETMcTjrD6VHPJUdT+hrGYjZQt7dWu0wY
	 Tu8MeI9FDe9cyIeRcj1BQpxNEle+gRWByzI+DlOVmAJ0utYKVrR6JpJ+SHNKQLhJyrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=QGkzb1dXCppOEz1N5iYboRlJIOmc5VQPc+mEDGnqNM0=;
	b=OtNWGN53z9INKljjDyod7Enj76RXExDzjJ7g6qkFjYMmU5LcgYagtwRwdZlrLiK2d5U+
	 bdbZoxWdSRAHryz1y58zJk7sMk1OMQiL6jVd1EJshCAQweXPe+55W6h8oeX+xVzdIj4Gt
	 y0dSSc82fntm11yH0KsMWlZ0+G9NZLSeCEtyGfg3Y7v/Vko5T9ouAbZYFcCcR+LSz1O+S
	 yuPgW5iiousAuCvKIeWWgiiqdr+9ZraLKfUYDqtPSdx2IzaK3nfzA2jD0GmKvaBkzS2DH
	 /e8cVKfsHyJLHEYz1j6ZN/vm0I8xx11jC9xcH7S4lonnFIPB2mu+hZ67+i6UXf2PTEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oz+b3v2Q;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D33606B4FF
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:12:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31D33606B4FF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oz+b3v2Q
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso719803f8f.0
        for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 09:12:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527521; x=1798132321; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QGkzb1dXCppOEz1N5iYboRlJIOmc5VQPc+mEDGnqNM0=;
        b=oz+b3v2QGTcvA6/vdIbCIgd6SW/QWX18889A92NhUjNCPS/mLIJECWJB6dgFXT1x9W
         EBVV4NwTHpcv+jQNWoMjxUtWkWn1ii+bPaxfGEWiH7/3tnkWR5wxC3mB3Wlsz47FawJU
         D2OM+JDgjOHtmMPXz0ZXRWxXrhQMOms4lEh1Ma5Y4u9zxhhV4V2D/EPRJi3xCryNfxWA
         DiHUf03y372a/4IgLfw3s3CFg/guz9cmtOC5Yebga8+jCpLW1zxh1gxff7stnbzPyAaz
         VphPfhktTYM5HbCSKoU1xIJvfLBZgAOWXiOv0Oc5klYF2u6c3TvXtvoq4byi3E+BaL6i
         Livw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527521; x=1798132321;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QGkzb1dXCppOEz1N5iYboRlJIOmc5VQPc+mEDGnqNM0=;
        b=p4ZeQ/thVBjlMvR69TthG3KPOqVLcCAvgpz8vnOvqS0mp9GNyBQP9HoYLT+3bL+KmC
         BgWOO2F5TO8+0aRUYVCc4ZLjOtSAT02aEB3Vdvqpl+CMpPBRx44K7ajrHCkRTqWpgEXC
         x+cTPc7gJ6gBaQUpv5ju/rrL3Btb/iDpMAc3WzMxT5R2MEr0CuL3c8qjCp0hGXrPU2yb
         VUAOMtFPkrgpLeZR7EbSZ+gXAuFNcTZm4xzZCKemjQMaf5XVykIPP0xED2bAzzPfcBRe
         2/y+KBCeifV1X4nFXxXUIQGbQWMvzUjS+gZvZZBWCLolV+F95TJuDTcnoN4TTs96kQtS
         tQKA==
X-Gm-Message-State: AB4q+uEHSowgGtzF/G6V0HRsNT2ztwZdB6z1lPlwoJn5qhREpuXIQQ3f
	ipS+pmPH0NDF4LAs7pJpPL1VPJUT5sfVZtrGN76jRF5L9++oSH14JYLl
X-Gm-Gg: AZFdTZca8yQ4QwXtBfuI5iX4xIVg+0zun7Ue9tb4c3kTr7+jc6X9b+jU5Evocqm5qn8
	arK4l5Vtj/FB4NeRwPPwTFhGDD39u0sO1f/YGeJun0fGnRxrbV4x6aNcKCubg4voG987pFMmVvS
	syFgZmoYZeJAJxOWX1bdPH33qIjK+BrLk/Db9BlsVRepDsFfTWwSJn8eAG5fjYM+EFBwb0rpy27
	aiA35xCu7nXGBucBnxOAQByXTxSwlqHFE0WAAltWNMsFix1oabhN03z4hA/AODp9RcSVxzzIXfj
	sr01zXFuOF/glxnQsIV02jfAKcC5faV00NspITuj3YEj8FtB0T22C+QcwYHYQxhaWKeeOEQRWHo
	n40m0/9K4/oWmtM4xF3lYxC7cg73BA2HqxdGoAtR/yQMsujRh5RQ/zCS+9rwP9Ahf93sePfObeN
	00ESpAaOVtVR9mk8+jdNQSK1ey2J567bPm9YXx42z0VEKtpToJEo+cxP6hp+hWTne1eHURRLwj5
	7HsAyr4oWsIVoNbRUTs5iixLVHWV3JPHkBhQWFqUilSPoj85t4PcYI5nXIxuo0afx8+uNzRU+h1
	xBP0R1aBWqqZVTx1OIL4KtubYpj+stuH5xnOF1wQMCp3T9p8CtjVE/x6KQiZPi0WQQRkLdopfkw
	dc5yNVt2F0dz1ssjpa0Fa
X-Received: by 2002:a05:600c:3b8f:b0:4bd:93ee:fd9e with SMTP id 5b1f17b1804b1-4bd9e0ce0e6mr40679645e9.21.1797527520508;
        Thu, 17 Dec 2026 09:12:00 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3704aaasm4040435e9.1.2026.12.17.09.12.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:12:00 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:11 +0100
Subject: [PATCH v3 21/27] selftests/landlock: Use _exit() in the
 named_pipe_ioctl child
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
Message-Id: <20261217-selftests-refactor-v3-21-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

In the named_pipe_ioctl test, use _exit(2) like in other places.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/fs_test.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/selftests/landlock/fs_test.c
index a982db01a87f..dee91d942061 100644
--- a/tools/testing/selftests/landlock/fs_test.c
+++ b/tools/testing/selftests/landlock/fs_test.c
@@ -4327,7 +4327,7 @@ TEST_F_FORK(layout1, named_pipe_ioctl)
 	if (child_pid == 0) {
 		fd = open(path, O_WRONLY);
 		close(fd);
-		exit(0);
+		_exit(0);
 	}
 
 	fd = open(path, O_RDONLY);

-- 
2.56.1

